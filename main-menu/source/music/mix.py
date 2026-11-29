"""Build the optional main menu music: low cello bed + a chain of whispered lines.

Usage: python mix.py [seed=7] [work folder]   (needs numpy, scipy and ffmpeg with rubberband)
Then: xwmaencode -b 192000 work/mus_maintheme.wav mus_maintheme.xwm  (Creation Kit, Tools\\Audio)
"""
import numpy as np, wave, sys, json, os, subprocess
from scipy.signal import fftconvolve, stft, istft, butter, sosfilt
from scipy.ndimage import uniform_filter1d
SR = 44100
HERE = os.path.dirname(os.path.abspath(__file__))
TAKES = os.path.join(HERE, 'takes')
WORK = sys.argv[2] if len(sys.argv) > 2 else os.path.join(HERE, 'work')
os.makedirs(WORK, exist_ok=True)

def prep():
    """decode the takes to WAV; lower the cello one octave (ffmpeg with rubberband)"""
    def ff(*a): subprocess.run(['ffmpeg', '-v', 'error', '-y', *a], check=True)
    ff('-i', os.path.join(TAKES, 'cello.mp3'), '-ac', '2', '-ar', '44100', os.path.join(WORK, 'cello.wav'))
    ff('-i', os.path.join(WORK, 'cello.wav'), '-af',
       'rubberband=pitch=0.5:pitchq=quality:window=long:transients=smooth:smoothing=on', os.path.join(WORK, 'cello-low.wav'))
    for v in ('1-hushed', '2-secrets', '3-allison', '4-samara'):
        ff('-i', os.path.join(TAKES, f'lines-a-{v}.mp3'), '-ac', '1', '-ar', '44100', os.path.join(WORK, f'L{v}.wav'))
        ff('-i', os.path.join(TAKES, f'lines-b-{v}.mp3'), '-ac', '1', '-ar', '44100', os.path.join(WORK, f'M{v}.wav'))
prep()
rng = np.random.default_rng(int(sys.argv[1]) if len(sys.argv) > 1 else 7)
def load(p, ch):
    w = wave.open(p); x = np.frombuffer(w.readframes(w.getnframes()), np.int16).astype(float) / 32768
    return x.reshape(-1, ch)
def db(x): return 10 ** (x / 20)

# ---- low cello bed: seamless loop x4 ----------------------------------------
st = load(os.path.join(WORK, 'cello-low.wav'), 2)
a, b, xf = int(2.0 * SR), int(49.5 * SR), int(4.0 * SR)
body = st[a:b].copy(); t = np.linspace(0, np.pi / 2, xf)[:, None]
body[:xf] = body[:xf] * np.sin(t) + st[b:b + xf] * np.cos(t)
REPS = 4
bed = np.tile(body, (REPS, 1)) * db(-7.0)
N = len(bed)

# ---- whispered lines --------------------------------------------------------
OLD = {'1-hushed': [[3.78, 5.56, 'The Last Dusk'], [5.94, 7.54, 'I am Velenne']],
       '2-secrets': [[2.56, 3.7, 'I am Velenne'], [7.92, 9.68, 'The Last Dusk']],
       '3-allison': [[0.12, 1.56, 'The Last Dusk'], [10.2, 11.8, 'I am Velenne']],
       '4-samara': [[0.16, 1.76, 'I am Velenne'], [8.8, 10.2, 'The Last Dusk']]}
NEW = {'1-hushed': [[0.02, 2.3, 'The Moth does not fear the flame'], [2.98, 4.66, 'The eye in the dark']],
       '2-secrets': [[0.1, 1.55, 'The eye in the dark'], [4.15, 6.0, 'The Moth does not fear the flame']],
       '3-allison': [[0.1, 2.4, 'The Moth does not fear the flame'], [3.7, 4.75, 'The eye in the dark']],
       '4-samara': [[0.1, 1.8, 'The eye in the dark'], [2.95, 5.75, 'The Moth does not fear the flame']]}
hp = butter(2, 280, 'hp', fs=SR, output='sos')
def whisperize(x):
    f, tt, Z = stft(x, SR, nperseg=1024, noverlap=768)
    mag = uniform_filter1d(np.abs(Z), size=9, axis=0)
    _, y = istft(mag * np.exp(1j * rng.uniform(0, 2 * np.pi, Z.shape)), SR, nperseg=1024, noverlap=768)
    return y[:len(x)]
lines = []   # (voice, text, audio)
for prefix, table in (('L', OLD), ('M', NEW)):
    for v, segs in table.items():
        x = load(os.path.join(WORK, f'{prefix}{v}.wav'), 1)[:, 0]
        for s0, e0, txt in segs:
            w = x[max(0, int((s0 - 0.08) * SR)):int((e0 + 0.2) * SR)].copy()
            if v != '2-secrets': w = whisperize(w)
            w = sosfilt(hp, w)
            fl = int(0.06 * SR); w[:fl] *= np.linspace(0, 1, fl); w[-fl:] *= np.linspace(1, 0, fl)
            w /= np.sqrt((w ** 2).mean()) + 1e-9
            lines.append((v, txt, w))

# chain: each line starts just before the previous one ends, always a new voice and a new line
ir_len = int(2.4 * SR); tt = np.arange(ir_len) / SR
ir = rng.normal(0, 1, (ir_len, 2)) * np.exp(-tt / 0.7)[:, None]; ir[:int(0.03 * SR)] = 0; ir /= np.sqrt((ir ** 2).sum(0))
bus = np.zeros((N + ir_len, 2))
pos, last_v, last_t, pan, log = 2.5, None, None, 0.0, []
while True:
    cands = [l for l in lines if l[0] != last_v and l[1] != last_t]
    v, txt, w = cands[rng.integers(len(cands))]
    w = np.interp(np.arange(0, len(w) - 1, rng.uniform(0.93, 1.05)), np.arange(len(w)), w)
    st0 = int(pos * SR)
    if st0 + len(w) > N - int(3 * SR): break
    pan = float(np.clip(-np.sign(pan) * rng.uniform(0.3, 0.85), -0.9, 0.9))   # alternate sides
    g = db(rng.uniform(-3, 0))
    bus[st0:st0 + len(w)] += np.stack([w * np.sqrt((1 - pan) / 2), w * np.sqrt((1 + pan) / 2)], 1) * g
    log.append(f'{pos:6.1f}s  {v:10s} {txt}')
    pos += len(w) / SR - rng.uniform(0.3, 0.7)                                  # next voice takes over before this one ends
    last_v, last_t = v, txt
wet = np.stack([fftconvolve(bus[:, c], ir[:, c])[:len(bus)] for c in range(2)], 1)
bus = (0.5 * bus + 0.85 * wet)[:N]
tN = np.arange(N) / SR
bus *= (0.7 + 0.3 * np.sin(2 * np.pi * tN / 23.0 + 1.3) ** 2)[:, None]             # coming and going
bus *= np.sqrt((bed ** 2).mean()) / np.sqrt((bus[bus.any(1)] ** 2).mean()) * db(-1.5)
mix = bed + bus
fi = int(3 * SR); mix[:fi] *= np.linspace(0, 1, fi)[:, None]
mix *= db(-1.0) / np.abs(mix).max()
w = wave.open(os.path.join(WORK, 'mus_maintheme.wav'), 'wb'); w.setnchannels(2); w.setsampwidth(2); w.setframerate(SR)
w.writeframes((mix * 32767).astype(np.int16).tobytes()); w.close()
open(os.path.join(WORK, 'whisper-log.txt'), 'w').write('\n'.join(log))
print(f'{N / SR:.1f}s, {len(log)} lines'); print('\n'.join(log[:10]))
