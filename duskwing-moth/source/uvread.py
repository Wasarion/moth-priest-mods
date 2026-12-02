import struct, nifio
def vdata(desc, buf, stride):
    full = True; out=[]   # SSE vertices are always full precision
    for q in range(0, len(buf), stride):
        if full: pos=struct.unpack_from('<3f',buf,q); o=16
        else: pos=struct.unpack_from('<3e',buf,q); o=8
        uv=struct.unpack_from('<2e',buf,q+o) if nifio.has(desc,'uv') else None
        out.append((pos,uv))
    return out
def shapes(path):
    n=nifio.read(open(path,'rb').read()); res=[]
    types=[n.types[k] for k in n.index]
    for i,(t,b) in enumerate(zip(types,n.blocks)):
        if t=='BSTriShape':
            p=nifio.avobject_len(b); p+=16; skin,shader,alpha=struct.unpack_from('<3i',b,p); p+=12
            desc=struct.unpack_from('<Q',b,p)[0]; p+=8; nt,nv=struct.unpack_from('<HH',b,p); p+=4; ds=struct.unpack_from('<I',b,p)[0]; p+=4
            stride=(desc&0xF)*4
            if ds:
                verts=vdata(desc,b[p:p+nv*stride],stride); q=p+nv*stride
                tris=[struct.unpack_from('<3H',b,q+6*j) for j in range(nt)]
            else:
                # skinned: geometry in NiSkinPartition (via NiSkinInstance -> partition)
                si=n.blocks[skin]; data_ref,part_ref,skel_ref=struct.unpack_from('<3i',si,0)
                sp=n.blocks[part_ref]; q=0
                npart,dsz,vsz=struct.unpack_from('<3I',sp,q); q+=12; vd=struct.unpack_from('<Q',sp,q)[0]; q+=8
                verts=vdata(vd,sp[q:q+dsz],vsz); q+=dsz; tris=[]
                for _ in range(npart):
                    nV,nT,nB,nS,nW=struct.unpack_from('<5H',sp,q); q+=10; q+=2*nB
                    hm=sp[q]; q+=1; vmap=list(struct.unpack_from(f'<{nV}H',sp,q)) if hm else list(range(nV)); q+=2*nV if hm else 0
                    hw=sp[q]; q+=1; q+=4*nV*nW if hw else 0
                    sl=struct.unpack_from(f'<{nS}H',sp,q); q+=2*nS
                    hf=sp[q]; q+=1
                    if hf and nS==0:
                        for j in range(nT):
                            a=struct.unpack_from('<3H',sp,q+6*j); tris.append(tuple(vmap[x] for x in a))
                        q+=6*nT
                    elif hf:
                        q+=2*sum(sl)
                    hb=sp[q]; q+=1; q+=nV*nW if hb else 0
                    q+=2; q+=8; q+=6*nT   # LOD level, vertex desc, triangle copy (SSE)
            res.append((n.strings[struct.unpack_from('<i',b,0)[0]].decode(), verts, tris))
    return res

def wing_parts(path):
    """The right-hand wing parts of the critter mesh, in texture space: fore, hind, tails
    (triangles, outline edges and the vertex where the wing meets the body)."""
    import collections
    name, verts, tris = shapes(path)[0]
    par = list(range(len(verts)))
    def f(a):
        while par[a] != a:
            par[a] = par[par[a]]; a = par[a]
        return a
    for t in tris:
        for i in t[1:]: par[f(i)] = f(t[0])
    comps = collections.defaultdict(list)
    for i in range(len(verts)): comps[f(i)].append(i)
    out = {'tails': {'tris': [], 'border': []}}
    for c, ids in comps.items():
        if min(verts[i][0][0] for i in ids) <= 0.9: continue     # right side wings only
        ct = [t for t in tris if f(t[0]) == c]
        ec = collections.Counter()
        for t in ct:
            for a, b in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])): ec[tuple(sorted((a, b)))] += 1
        part = {'tris': [[list(verts[i][1]) for i in t] for t in ct],
                'border': [[list(verts[i][1]) for i in e] for e, n in ec.items() if n == 1],
                'root': list(verts[min(ids, key=lambda i: abs(verts[i][0][0]))][1])}
        if len(ids) == 14: out['fore'] = part
        elif len(ids) == 10: out['hind'] = part
        else:
            out['tails']['tris'] += part['tris']; out['tails']['border'] += part['border']
    return out
