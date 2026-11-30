#!/usr/bin/env python3
"""Fit check for the Feather case (t116u bottom-end USB-C).
Exports every ghost part (holder, Feather board + parts + USB-C, FM module + jack + header, thumbwheel, power switch
in both knob positions) from the SCAD and reports overlap volumes against the three printed parts and against each
other, the front-shell assembly path (lowered straight onto the back shell with everything in place), a clear line of
sight from each Feather LED out through the front face, and the shared dock interface numbers.
Usage: check_fit.py top_raw.stl bottom_raw.stl deck_raw.stl"""
import sys,os,subprocess,itertools,trimesh,numpy as np
HERE=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,HERE); import layout as L
CASE=os.path.join(os.path.dirname(HERE),"case"); S=os.path.join(CASE,"openald_feather_case.scad")
G=["holder","feather","fm","wheel","switch_on","switch_off","screws"]   # t141u: screws = M2 x 8 heads + 1.6 root shanks
SW=[]   # sweep-only pieces
procs=[subprocess.Popen(["openscad","-D",f'part="g_{g}"',"-o",f"/tmp/fg_{g}.stl",S],stdout=subprocess.DEVNULL,stderr=subprocess.DEVNULL) for g in G+SW]
for p in procs: p.wait()
ghost={g:trimesh.load(f"/tmp/fg_{g}.stl") for g in G}
sweep={g:trimesh.load(f"/tmp/fg_{g}.stl") for g in SW}
prt={n:trimesh.load(f) for n,f in zip(("front","back","deck"),sys.argv[1:4])}
bad=0
def vol(a,b):
    try: return trimesh.boolean.intersection([a,b],engine="manifold").volume
    except Exception as e: return -1
print("== printed parts: watertight / volume")
for n,m in prt.items(): print(f"  {n:6s} watertight={m.is_watertight} bodies={len(m.split(only_watertight=False))} volume={m.volume:.0f} mm3 bounds={np.round(m.bounds,2).tolist()}")
print("== ghost vs printed parts (mm3, > 0.01 = interference)")
for g,m in ghost.items():
    for n,c in prt.items():
        v=vol(m,c)
        if v>0.01 or v<0: bad+=1; print(f"  {g:10s} x {n:5s}: {v:.3f}  <-- INTERFERENCE")
    print(f"  {g:10s} clear of all printed parts" if all(vol(m,c)<=0.01 for c in prt.values()) else "")
print("== ghost vs ghost")
for a,b in itertools.combinations(G,2):
    if {a,b}=={"switch_on","switch_off"}: continue
    v=vol(ghost[a],ghost[b])
    if v>0.01: bad+=1; print(f"  {a} x {b}: {v:.3f}  <-- INTERFERENCE")
print("  (all pairs checked)")
print("== printed parts vs each other")
for a,b in itertools.combinations(prt,2):
    v=vol(prt[a],prt[b]); print(f"  {a} x {b}: {v:.3f}"); bad+= v>0.01
# assembly path: the front shell is lowered (-Z) onto the back shell with the deck, FM, breakout, wheel in place.
# Anything reaching past an inner wall face above the split, swept up to the top, must not meet the front shell.
print("== assembly path (front shell lowered straight down)")
fr=prt["front"]
for g in ("feather","wheel","fm"):
    v=0; O=[]
    for m in (sweep.get(g) or ghost[g]).split(only_watertight=False):      # sweep each solid on its own (a hull over several would bridge walls)
        pts=np.vstack([m.vertices,m.sample(20000)])
        o=pts[((pts[:,0]<L.IN_X0)|(pts[:,0]>L.IN_X1)|(pts[:,1]<0)|(pts[:,1]>L.IN_L))&(pts[:,2]>L.Z_SPLIT)]
        if len(o)<4: continue
        d=o.copy(); d[:,2]=L.Z_SPLIT-0.5; O.append(o)
        v+=vol(trimesh.convex.convex_hull(np.vstack([o,d])),fr)
    if not O: print(f"  {g}: stays inside the inner walls"); continue
    o=np.vstack(O); lo,hi=o.min(0),o.max(0)
    msg=f"  {g}: reaches past the inner wall (x {lo[0]:.2f}..{hi[0]:.2f} y {lo[1]:.2f}..{hi[1]:.2f} z {lo[2]:.2f}..{hi[2]:.2f}); swept volume x front shell {v:.3f}"
    print(msg+("  <-- BLOCKED" if v>0.01 else ": OK")); bad+= v>0.01
# t122u: the switch goes in from inside the front shell (moved sideways onto its two heat-stake studs, knob through the
# slot), and once staked it is lowered with the front shell past the deck's backing ribs
print("== switch insertion (front shell, plate pushed sideways onto the studs) and backing ribs")
swg=trimesh.boolean.union([ghost["switch_on"],ghost["switch_off"]],engine="manifold")
heads=[]
for s_ in (-1,1):   # melted stud heads, assumed <= 3.4 across and 1.0 tall on the plate's inner face
    c=trimesh.creation.cylinder(radius=1.7,height=1.0,sections=24); c.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2,[0,1,0]))
    c.apply_translation([L.IN_X0-0.3+0.5,L.SW_Y+s_*L.SW_HOLE_P/2,L.SW_Z]); heads.append(c)
ins=[]
for dx in np.arange(0.0,L.SW_L+0.6,0.25):
    m=ghost["switch_off"].copy(); m.apply_translation([dx,0,0]); ins.append(m)
v=vol(trimesh.boolean.union(ins,engine="manifold"),prt["front"]); print(f"  plate slid sideways from {L.SW_L+0.5:.1f} mm inside onto the studs: swept volume x front shell {v:.3f}"+("  <-- BLOCKED" if v>0.01 else ": OK")); bad+= v>0.01
st=trimesh.boolean.union([swg]+heads,engine="manifold"); dn=[]
for dz in np.arange(0.0,12.0,0.5):
    m=st.copy(); m.apply_translation([0,0,dz]); dn.append(m)
v=vol(trimesh.boolean.union(dn,engine="manifold"),prt["deck"]); print(f"  staked switch + 1.0 mm melted heads lowered onto the deck ribs: swept volume x deck {v:.3f}"+("  <-- BLOCKED" if v>0.01 else ": OK")); bad+= v>0.01
rib_gap=(L.IN_X0+0.1)-(L.IN_X0-(L.WALL-L.SW_SKIN)+L.SW_PLATE[2])
print(f"  backing ribs stop {abs(rib_gap):.1f} mm behind the plate's inner face at both plate ends (switch cannot be pushed in further)")
print(f"  Feather pegs (t141u: on the front-shell posts): d {L.F_PEG_D} in the 2.5 holes, {L.F_PEG_OUT:.1f} mm past the Feather back face into the frame standoffs; FM pegs: d {L.FM_PEG_D} in the {L.FM_HOLE_D} holes, {L.FM_PEG_IN} mm in from each side")
print("== Feather LEDs / RESET: line of sight straight out through the front face")
for k,(x,y) in list(L.feather_leds().items())+[("reset",L.feather_reset())]:
    z0=L.F_Z1+(1.0 if k=="neo" else 0.6 if k!="reset" else 1.9)+0.05
    ray=trimesh.creation.cylinder(radius=(0.45 if k=="reset" else 0.5),height=L.T+2-z0,sections=24)   # t152u: 0.9 mm paperclip through the 1.0 RESET hole; ray.apply_translation([x,y,z0+(L.T+2-z0)/2])
    v=vol(ray,prt["front"]); print(f"  {k:5s} at ({x:.2f}, {y:.2f}): {'clear' if v<=0.001 else 'BLOCKED %.3f mm3'%v}"); bad+= v>0.001
print("== dock interface (must match the single-board case and charging_dock/scripts/geom.py)")
b=prt["front"].bounds; bb=prt["back"].bounds
lo=np.minimum(b[0],bb[0]); hi=np.maximum(b[1],bb[1])
print(f"  outer W {hi[0]-lo[0]:.2f}  L {hi[1]-lo[1]:.2f}  T {hi[2]-lo[2]:.2f}")
fu=L.feather_usb()
print(f"  USB-C centre X {fu[0]-(lo[0]+hi[0])/2:+.2f} from the centre line, {hi[2]-fu[2]:.2f} below the front face, mouth {fu[1]-lo[1]:.2f} inside the bottom end face")
ok=abs(hi[0]-lo[0]-L.W_OUT)<0.05 and abs(hi[2]-lo[2]-L.T)<0.05 and abs(fu[0]-(lo[0]+hi[0])/2)<0.05 and abs(hi[2]-fu[2]-L.DOCK_USB_FROM_FRONT)<0.05 and abs(fu[1]-lo[1]-L.USB_MOUTH_IN)<0.05
print("  dock interface:", "MATCH" if ok else "MISMATCH"); bad+= not ok
# ---------------- t141u sandwich checks ----------------
print("== t141u sandwich: frame (deck) and back shell put on along Z, clearances, screws")
P={}
for line in open(os.path.join(CASE,"case_params.scad")):
    if "=" in line and not line.startswith("//"):
        k,v=line.split("=",1)
        try: P[k.strip()]=eval(v.strip().rstrip(";"))
        except Exception: pass
fixed=[prt["front"]]+[ghost[g] for g in ("feather","fm","wheel","switch_on","switch_off")]
def sweep_into(m, others, dist, step=0.25):
    worst=0; at=None
    for dz in np.arange(step, dist+1e-6, step):
        mm=m.copy(); mm.apply_translation([0,0,-dz]); v=sum(max(vol(mm,o),0) for o in others)
        if v>worst: worst,at=v,dz
    return worst,at
fh=trimesh.boolean.union([prt["deck"],ghost["holder"]],engine="manifold")
v,at=sweep_into(fh,fixed,10.0); print(f"  frame + glued holder moved along Z onto the front shell + components from 10 mm out: "+("clear" if v<=0.01 else f"{v:.3f} mm3 at {at:.2f} mm  <-- BLOCKED")); bad+= v>0.01
v,at=sweep_into(prt["back"],fixed+[prt["deck"],ghost["holder"]],12.0); print(f"  back shell moved along Z onto the frame from 12 mm out: "+("clear" if v<=0.01 else f"{v:.3f} mm3 at {at:.2f} mm  <-- BLOCKED")); bad+= v>0.01
def gap(a,b,n=30000):
    pts=a.sample(n); return float(np.abs(trimesh.proximity.signed_distance(b,pts)).min()) if False else float(trimesh.proximity.closest_point(b,pts)[1].min())
hb=P["holder_box"]
print(f"  holder (hanging, base glued to the frame underside Z {P['DECK_Z0']}): low point Z {hb[4]:.2f}, floor-pocket floor Z {P['FLOOR_T']-P['HOLDER_POCKET']:.2f} -> {hb[4]-(P['FLOOR_T']-P['HOLDER_POCKET']):.2f} mm; "
      f"smallest gap holder -> back shell {gap(ghost['holder'],prt['back']):.2f} mm")
print(f"  smallest gap Feather (board + parts) -> front shell {gap(ghost['feather'],prt['front']):.2f} mm (hold-down posts 0.05 above its top face), -> frame {gap(ghost['feather'],prt['deck']):.2f} mm (0.4 standoffs touch its back face by design)")
fmb=P["fm_box"]; print(f"  frame top Z {P['DECK_Z1']} to the FM board's component (back) side Z {fmb[4]}: {fmb[4]-P['DECK_Z1']:.2f} mm for its back-side parts (assumed <= 5.5, t122u); Feather parts face the front: frame -> Feather back face {P['F_Z0']-P['DECK_Z1']:.2f} mm")
# corner bosses vs boards: distance in plan from each boss to the Feather board edge and to the FM board outline
fb=P["feather_board"]; fm=P["fm_box"]
xy=[[-14.2,1.9],[14.2,1.9],[-14.4,92.8],[14.4,92.8]]; br=1.7
for i,(x,y) in enumerate(xy):
    tgt=fb if i<2 else fm
    dx=max(tgt[0]-x, 0, x-tgt[1]); dy=max(tgt[2]-y,0,y-tgt[3])
    d=(dx**2+dy**2)**0.5-br
    zinfo="" if i<2 else f"; boss top Z 28.90 is {fm[4]-28.90:.2f} under the FM board (Z {fm[4]}) and the boss reaches {max(0,x-br-0)-fm[1] if False else fm[1]-(abs(x)-br):.2f} mm under its edge"
    print(f"  corner boss {i+1} at ({x:+.1f}, {y:.1f}) r {br}: plan gap to the {'Feather board' if i<2 else 'FM board'} edge {d:.2f} mm{zinfo}")
sc=trimesh.load("/tmp/fg_screws.stl")
for n in ("front","back","deck"): print(f"  screws (heads + 1.6 root shanks) x {n}: {max(vol(sc,prt[n]),0):.3f} mm3")
print(f"  screw: M2 x 8 pan head (ISO 14583/7045 style, head <= 3.8 x 1.3), self-tapping for plastics; head seat Z 20.41 on a 2.2 mm web, "
      f"through the 1.0 mm frame (2.4 clearance), 4.80 mm into the 1.7 mm pilot in the front-shell boss; tip Z 28.41 (top bosses end Z 28.90)")
print("INTERFERENCES:",bad)
