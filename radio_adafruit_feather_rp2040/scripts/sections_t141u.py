#!/usr/bin/env python3
"""t141u cross-sections of the sandwich (front shell / battery frame / back shell, corner screws), drawn with trimesh
from the assembly-pose meshes build_case.sh leaves in /tmp (f_*.stl printed parts, fg_*.stl ghosts)."""
import os, trimesh, matplotlib, numpy as np
import shapely.geometry as sg
matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.patches import PathPatch
from matplotlib.path import Path
OUT=os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),'previews')
PARTS=[('/tmp/f_top.stl','#2FA84F','front shell'),('/tmp/f_deck.stl','#0F5A2A','battery frame (deck)'),('/tmp/f_bottom.stl','#A8E0A0','back shell'),
       ('/tmp/fg_feather.stl','#283C50','Feather + parts'),('/tmp/fg_fm.stl','royalblue','FM module + jack'),('/tmp/fg_wheel.stl','dimgray','wheel'),
       ('/tmp/fg_switch_on.stl','silver','switch'),('/tmp/fg_holder.stl','black','18650 holder + cell'),('/tmp/fg_screws_full.stl','#C0392B','M2 x 8 screws')]
_c={}
def draw(ax, origin, normal, to2d):
    for f,c,lab in PARTS:
        if f not in _c: _c[f]=trimesh.load(f)
        s=_c[f].section(plane_origin=origin, plane_normal=normal)
        if s is None: continue
        geo=None
        for poly in s.discrete:
            g=sg.Polygon(to2d(poly)).buffer(0); geo=g if geo is None else geo.symmetric_difference(g)
        first=True
        for pg in getattr(geo,'geoms',[geo]):
            if pg.is_empty or pg.geom_type!='Polygon': continue
            verts=[]; codes=[]
            for ring in [pg.exterior]+list(pg.interiors):
                xy=np.asarray(ring.coords); verts+=list(xy); codes+=[Path.MOVETO]+[Path.LINETO]*(len(xy)-2)+[Path.CLOSEPOLY]
            ax.add_patch(PathPatch(Path(verts,codes), fc=c, ec='k', lw=0.3, alpha=0.9, label=lab if first else None)); first=False
    ax.set_aspect('equal'); ax.autoscale_view(); ax.grid(alpha=0.3)
def save(fig,ax,name,title):
    h,l=ax.get_legend_handles_labels(); ax.legend(h,l,fontsize=7,loc='upper left',bbox_to_anchor=(1.0,1.0))
    ax.set_title(title,fontsize=9); fig.tight_layout(); fig.savefig(os.path.join(OUT,name),dpi=160); plt.close(fig)
XZ=lambda p:p[:,[0,2]]; YZ=lambda p:p[:,[1,2]]
for y,n,t in [(1.9,'section_corner_screws_bottom_y1.9.png','Section Y=1.9: bottom corner screws (M2 x 8 from the back, counterbored back-shell columns, frame, front-shell bosses)'),
              (92.8,'section_corner_screws_top_y92.8.png','Section Y=92.8: top corner screws; bosses stop 0.26 under the FM board'),
              (2.75,'section_feather_pegs_y2.75.png','Section Y=2.75: Feather on the front-shell peg posts, frame standoffs with peg-tip holes')]:
    fig,ax=plt.subplots(figsize=(9,8)); draw(ax,[0,y,0],[0,1,0],XZ); ax.set_xlabel('X (mm)'); ax.set_ylabel('Z (mm, back face = 0)'); save(fig,ax,n,t)
fig,ax=plt.subplots(figsize=(15,6)); draw(ax,[14.2,0,0],[1,0,0],YZ); ax.set_xlabel('Y (mm)'); ax.set_ylabel('Z (mm)')
save(fig,ax,'section_corner_screws_x14.2.png','Section X=14.2 (right screw line): back shell / frame / front shell sandwich, both right-hand corner screws')
fig,ax=plt.subplots(figsize=(15,6)); draw(ax,[0,0,0],[1,0,0],YZ); ax.set_xlabel('Y (mm)'); ax.set_ylabel('Z (mm)')
save(fig,ax,'section_lengthwise_x0.png','Section X=0: holder glued under the frame (0.4 above the floor pocket), Feather and FM module set into the front shell')
