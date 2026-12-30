"""Checks on tabulated Johnson optima. These tests assume the input table."""
from collections import Counter
import csv, json
from pathlib import Path
from math import comb, isqrt

if not __debug__:
    raise SystemExit("Enable assertions.")

folder=Path(__file__).resolve().parents[1]/"evidence"


def quasi(m):
    i=(1+isqrt(8*m+1))//2
    x=m-comb(i,2)
    return (i-2)*comb(i,2)+(i-1)*x+comb(x,2)


def table():
    data={}
    rows=0
    with (folder/"sparse.csv").open(encoding="ascii") as f:
        for row in list(csv.reader(f))[1:]:
            n,r,m,u=map(int,row)
            a=data.setdefault((n,r),[])
            assert len(a)==m and (u==0 if m==0 else 0<=u-a[-1]<=r*(n-r))
            a.append(u)
            rows+=1
    for (n,r),x in data.items():
        V=comb(n,r)
        assert len(x)==V//2+1
        for y in range(len(x),V+1):
            x.append(x[V-y]+r*(n-r)*(2*y-V)//2)
    for n in range(2,23):
        a=[comb(m,2) for m in range(n+1)]
        assert data.setdefault((n,1),a)==a
        if n>=4:
            V=comb(n,2)
            a=[max(quasi(m), quasi(V-m)+(n-2)*(2*m-V)) for m in range(V+1)]
            assert data.setdefault((n,2),a)==a
    return data,rows


def scan():
    data,rows=table()
    counts=Counter()
    failures=[]
    corners=[]
    for (n,r),x in data.items():
        V=len(x)-1
        for t in range(1,V//2+1):
            for s in range(t,V-t+1):
                assert x[s+t]>=x[s]+x[t]+t,(n,r,s,t)
                counts["merges"]+=1
        if r>=3 and (n-1,r-1) in data:
            u=data[n-1,r-1]
            for m in range(1,len(u)):
                assert x[m]>=u[m]
                counts["descent"]+=1
                if x[m]!=u[m]:
                    failures.append([n,r,m,x[m],u[m]])
        if r>=2 and n>=2*r+2:
            B=comb(n-2,r-2)
            S=comb(n-1,r-1)
            for p in (1,2,3):
                w=n-p+1
                if (w,r) not in data:
                    continue
                q=data[w,r]
                for a in (1,2,3):
                    s0=V-comb(n-p,r)
                    t0=len(q)-1-comb(w-a,r)
                    for h in sorted({0,1,B//3,B//2,B}):
                        for v in sorted({0,-1,1,B//2,-(B//2),-B,B}):
                            s,t=s0-h,t0+v
                            if not(0<s and 0<t<len(q) and s+t<=V):
                                continue
                            gap=x[s+t]-x[s]-q[t]-(r*p-(r-1))*t
                            counts["boundary"]+=1
                            if gap<0:
                                corners.append([n,r,p,a,h,v,gap])
    return dict(rows=rows,tests=dict(counts),exceptions=failures,
                boundary_misses=len(corners),first_boundary_miss=corners[:1])


if __name__=="__main__":
    report=scan()
    out=folder/"sparse.json"
    if out.exists():
        assert report==json.loads(out.read_bytes())
    else:
        out.write_text(json.dumps(report,indent=2)+"\n",encoding="ascii")
    print(report["tests"],report["rows"])
    print("exceptions",len(report["exceptions"]),report["exceptions"][:4])
    print("corner exceptions",report["boundary_misses"],report["first_boundary_miss"])
