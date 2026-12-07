import sys, json, concurrent.futures as cf
sys.path.insert(0,'.'); import postlayout as pl
jobs=[(c,t,v,r) for (c,t,v) in [("ss",125,3.0),("ff",-40,3.6),("sf",125,3.0),("fs",-40,3.6),("typical",27,3.0),("typical",27,3.6)] for r in [0.2,0.3,0.4,0.5,0.7,1.0,1.5,2.0,2.3,2.5,2.6,2.7,2.8,2.9,3.1,3.3]]
jobs=[j for j in jobs if j[3] < j[2]-0.05]
with cf.ThreadPoolExecutor(10) as ex: r=list(ex.map(lambda j: pl.dc("pex", vdd=j[2], vref=j[3], corner=j[0], temp=j[1]), jobs))
json.dump(r, open("post_cm_corners.json","w"), indent=1, default=str); print("cm corners done")
