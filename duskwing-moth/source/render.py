import uvread, numpy as np, sys
from PIL import Image
def render(nif, tex, out, scale=40, size=1000, outline=False):
    T=np.asarray(Image.open(tex).convert('RGB')).astype(float); th,tw=T.shape[:2]
    img=np.full((size,size,3),40.0); zb=np.full((size,size),-1e9)
    for name,verts,tris in uvread.shapes(nif):
        P=np.array([v[0] for v in verts]); U=np.array([v[1] for v in verts],float)
        for t in tris:
            a,b,c=t; pts=np.array([[P[i][0]*scale+size/2, -P[i][1]*scale+size/2] for i in t])
            x0,y0=np.floor(pts.min(0)).astype(int); x1,y1=np.ceil(pts.max(0)).astype(int)
            xs,ys=np.meshgrid(np.arange(max(x0,0),min(x1,size)),np.arange(max(y0,0),min(y1,size)))
            if xs.size==0: continue
            (ax,ay),(bx,by),(cx,cy)=pts; d=(by-cy)*(ax-cx)+(cx-bx)*(ay-cy)
            if abs(d)<1e-9: continue
            l1=((by-cy)*(xs-cx)+(cx-bx)*(ys-cy))/d; l2=((cy-ay)*(xs-cx)+(ax-cx)*(ys-cy))/d; l3=1-l1-l2
            m=(l1>=-1e-6)&(l2>=-1e-6)&(l3>=-1e-6)
            z=l1*P[a][2]+l2*P[b][2]+l3*P[c][2]
            uu=(l1*U[a][0]+l2*U[b][0]+l3*U[c][0])%1.0; vv=(l1*U[a][1]+l2*U[b][1]+l3*U[c][1])%1.0
            m&=z>zb[ys,xs]
            px=(uu*tw).astype(int).clip(0,tw-1); py=(vv*th).astype(int).clip(0,th-1)
            img[ys[m],xs[m]]=T[py[m],px[m]]; zb[ys[m],xs[m]]=z[m]
    Image.fromarray(img.clip(0,255).astype(np.uint8)).save(out)
if __name__=='__main__': render(sys.argv[1],sys.argv[2],sys.argv[3])
