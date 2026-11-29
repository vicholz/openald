// OpenALD Feather RP2040 enclosure, t116u (2026-11-24) bottom-end USB-C (still v1.0).
// Outside 31.9 W x 98.71 L x 33.86 T, plan corner r 5, edge r 2. The Feather lies flat at the bottom end and its own
// USB-C is the dock / charging port: centred across the bottom end face, 6.62 mm below the front face, mouth 1.0 mm
// inside the face -- the same spot, width and thickness as the single-board radio, so both stand upright in the same
// charging-dock pocket. The Feather's CHG LED, red LED and NeoPixel show through the front face (light tunnels).
// t141u (2026-11-28) SANDWICH: every component sets into the FRONT shell (Feather on peg posts, FM module on peg
// standoffs, switch heat-staked in the wall, wheel in its wall slot); the deck = battery frame (holder glued base-up
// to its underside) lies on top of them and is clamped between the shells by 4 x M2 x 8 pan-head self-tapping screws,
// one per corner, from the back face through counterbored back-shell columns and the frame into front-shell bosses.
// Parts:  top    = front shell (front face, LED tunnels, RESET pin hole, jack / wheel / switch / USB-C openings, posts, corner bosses)
//         bottom = back shell (floor with the holder clearance pocket, 4 counterbored corner screw columns)
//         deck   = battery frame, full outside outline between the shells: holder glued under it; Feather standoffs,
//                  FM posts, wheel cradle, switch backing ribs, alignment lip and the USB-C / wheel / jack tabs on top
// All dimensions come from case_params.scad (scripts/gen_case_params.py <- scripts/layout.py).
// Frame: X across (0 = centre, +X = right / wheel side), Y = 0 at the inner face of the bottom (USB-C) end wall,
// Z = 0 at the back face.
// t124u part colours (Feather = greens; same hex in tools/palette.py and the coloured 3MF)
C_TOP    = "#2FA84F";   // front shell (case_top)       green
C_BOTTOM = "#A8E0A0";   // back shell (case_bottom)     light green
C_DECK   = "#0F5A2A";   // deck                         dark green
C_G_FEATHER = "#283C50"; // ghost: the Feather board (not printed)
include <case_params.scad>

part = "assembly";   // top | bottom | deck | print | assembly | closed | top_raw | bottom_raw | deck_raw | section | g_<ghost>
sec_y = 2.0;         // section plane for part="section"
sec_x = 0.0;         // section plane for part="xsection"

lip_h = 1.4;  lip_t = 0.9;  fit = 0.15;   // t141u: the alignment lip is on the frame (snaps removed: screws)
ledge_w = 1.0;          // (only used to place the wire slots now; the frame rests on the back-shell rim)
// t141u corner screws: M2 x 8 pan head (head <= 3.8 x 1.3) self-tapping, same family as the MI03 board screws
scr_len = 8;  scr_pilot = 1.7;  scr_clr = 2.4;  scr_cb_d = 4.4;  scr_web = 2.2;   // web under the head (back shell)
scr_xy = [[-14.2, 1.9], [14.2, 1.9], [-14.4, 92.8], [14.4, 92.8]];   // bottom corners, top corners
boss_r = [1.7, 1.7, 1.7, 1.7];       // front-shell bosses (merged into both walls); >= 0.27 to the Feather board edge
col_r = 3.2;                          // back-shell columns (cb 4.4 + 1.0 wall), >= 0.55 to the holder
fm_deck_post_d = 5.0;                 // t141u: was 6.0, clears the top corner bosses
holder_pocket_clr = 0.4;              // floor pocket margin around the hanging holder
post_d = 3.0;
asm_fit = 0.2;
$fn = 40;

IN_Y0 = 0;  IN_Y1 = IN_L;
module rrect(x0,y0,x1,y1,r,h) { hull() for (x=[x0+r,x1-r]) for (y=[y0+r,y1-r]) translate([x,y,0]) cylinder(r=r,h=h); }
module rr2d(w,h,r) { r2=min(r,w/2,h/2); hull() for (sx=[-1,1]) for (sy=[-1,1]) translate([sx*(w/2-r2),sy*(h/2-r2)]) circle(r=r2); }
module rounded_shell(z0,z1) {
  hull() for (x=[IN_X0-WALL+OUT_R, IN_X1+WALL-OUT_R]) for (y=[IN_Y0-WALL+OUT_R, IN_Y1+WALL-OUT_R])
    for (z=[z0+EDGE_R, z1-EDGE_R]) translate([x,y,z]) rotate_extrude($fn=48) translate([OUT_R-EDGE_R,0]) circle(r=EDGE_R,$fn=24);
}
module cavity(z0,z1) { translate([0,0,z0]) rrect(IN_X0,IN_Y0,IN_X1,IN_Y1,IN_R,z1-z0); }
module lip_outline(o,h) { rrect(IN_X0-o,IN_Y0-o,IN_X1+o,IN_Y1+o,IN_R+o,h); }
module bx(b) { translate([b[0],b[2],b[4]]) cube([b[1]-b[0],b[3]-b[2],b[5]-b[4]]); }

echo(str("Feather case outer: ", W_OUT, " W x ", IN_L+2*WALL, " L x ", T, " T; front shell Z ", Z_SPLIT, "..", T, ", battery frame (deck) Z ", DECK_Z0, "..", DECK_Z1, ", back shell Z 0..", DECK_Z0));
echo(str("Dock USB-C centre X ", DOCK_USB_X, " (centred), ", T-DOCK_USB_Z, " below the front face, mouth ", DOCK_USB_MOUTH_Y-(IN_Y0-WALL), " inside the bottom end face"));

// ---------------- derived positions ----------------
fm_b   = fm_box;
// t122u: the FM module is FLIPPED (flat side toward the front face, jack hanging below the board)
jack_b = [FM_CX-FM_JACK_D/2, FM_CX+FM_JACK_D/2, fm_b[3]+FM_JACK_OUT-FM_JACK_L, fm_b[3]+FM_JACK_OUT, fm_b[4]-FM_JACK_D, fm_b[4]];
hdr_b  = [FM_CX-fm_hdr[0]/2, FM_CX+fm_hdr[0]/2, fm_hdr[3]-fm_hdr[1]/2, fm_hdr[3]+fm_hdr[1]/2, fm_b[5], fm_b[5]+fm_hdr[2]];   // header stubs (cut back)
wx = wheel_xy[0]; wy = wheel_xy[1];
wbody_b = [wx-wheel_body[2], wx+wheel_body[1], wy-wheel_body[0]/2, wy+wheel_body[0]/2, WHEEL_SEAT_Z, WHEEL_SEAT_Z+wheel_z0];
// power switch: built for the RIGHT wall at SW_Y, then mirrored onto the left wall (sw_side)
sw_plate_x1 = IN_X1 + WALL - SW_SKIN;          // plate outer face (against the skin)
sw_plate_b = [sw_plate_x1-sw_plate[2], sw_plate_x1, SW_Y-sw_plate[0]/2, SW_Y+sw_plate[0]/2, SW_Z-sw_plate[1]/2, SW_Z+sw_plate[1]/2];
sw_body_b  = [sw_plate_b[0]-sw_body[2], sw_plate_b[0], SW_Y-sw_body[0]/2, SW_Y+sw_body[0]/2, SW_Z-sw_body[1]/2, SW_Z+sw_body[1]/2];
sw_lug_b   = [sw_body_b[0]-SW_LUG_L, sw_body_b[0], SW_Y-SW_LUG_P-0.5, SW_Y+SW_LUG_P+0.5, SW_Z-0.4, SW_Z+0.4];
sw_knob_b  = [sw_plate_x1, sw_plate_x1+SW_L, SW_Y-sw_act[0]/2, SW_Y+sw_act[0]/2, SW_Z-sw_act[1]/2, SW_Z+sw_act[1]/2];  // centre position
module sw_side() { mirror([1,0,0]) children(); }
fb = feather_board;
fu = feather_usb;     // [x, mouth y, z]
scr_head_z = DECK_Z0 - scr_web;            // screw head seat (top of the counterbore)
scr_tip_z  = scr_head_z + scr_len;         // screw tip
boss_z1 = [Z_CEIL, Z_CEIL, fm_b[4]-0.26, fm_b[4]-0.26];   // top bosses stop 0.26 under the FM board
echo(str("t141u screws: M2 x ", scr_len, " pan head from the back; head seat z ", scr_head_z, ", tip z ", scr_tip_z,
         ", thread engagement in the front-shell bosses ", scr_tip_z-Z_SPLIT, " mm; top bosses end z ", boss_z1[2], " (tip ", boss_z1[2]-scr_tip_z, " below)"));

// ---------------- ghosts (fit check + previews) ----------------
module g_holder() { bx(holder_box); }
module g_feather() {
  difference() { bx(fb); for (h=f_holes) translate([h[0],h[1],fb[4]-1]) cylinder(d=2.5, h=fb[5]-fb[4]+2); }
  for (i=[0:len(feather_parts)-2]) let(q=feather_parts[i]) bx([q[0],q[1],max(q[2],0),q[3],q[4],q[5]]);   // inside the cavity (the receptacle's own outline -> stadium below)
  u=feather_parts[len(feather_parts)-1]; r=(u[5]-u[4])/2;    // USB-C receptacle: stadium (rounded ends), like the real shell
  hull() for (x=[u[0]+r, u[1]-r]) translate([x, u[2], u[4]+r]) rotate([-90,0,0]) cylinder(r=r, h=u[3]-u[2]);
}
module g_fm() { difference() { bx(fm_b); for (h=fm_holes) translate([h[0],h[1],fm_b[4]-1]) cylinder(d=FM_HOLE_D, h=FM_T+2); }
               translate([FM_CX, jack_b[2], FM_JACK_AXIS_Z]) rotate([-90,0,0]) cylinder(d=FM_JACK_D, h=FM_JACK_L); bx(hdr_b); }
module g_wheel() { bx(wbody_b); translate([wx,wy,WHEEL_SEAT_Z+wheel_z0]) cylinder(r=WHEEL_R, h=wheel_z1-wheel_z0); }
module g_switch(shift=0) { sw_side() { difference() { bx(sw_plate_b); for (s=[-1,1]) translate([sw_plate_b[0]-1, SW_Y+s*SW_HOLE_P/2, SW_Z]) rotate([0,90,0]) cylinder(d=1.57, h=3, $fn=20); }
  bx(sw_body_b); bx(sw_lug_b); translate([0,shift,0]) bx(sw_knob_b); } }
module g_screws(core=true) { for (p=scr_xy) translate([p[0],p[1],0]) {   // core: 1.6 root dia (thread cuts the 1.7 pilot)
  translate([0,0,scr_head_z-1.3]) cylinder(d=3.8, h=1.3, $fn=24); translate([0,0,scr_head_z-0.01]) cylinder(d=core?1.6:2.0, h=scr_len+0.01, $fn=16); } }
module ghosts() { color("#222222") g_screws(false); color("black") g_holder(); color(C_G_FEATHER) g_feather(); color("royalblue") g_fm(); color("dimgray") g_wheel(); color("silver") g_switch(); }

// ---------------- openings ----------------
module jack_cuts() {   // top end wall: barrel + 0.3 per side (t122u), 0.3 mm edge break
  translate([FM_CX, IN_Y1-0.01, FM_JACK_AXIS_Z]) rotate([-90,0,0]) { cylinder(d=FM_JACK_HOLE_D, h=WALL+1); translate([0,0,WALL-0.3]) cylinder(d1=FM_JACK_HOLE_D, d2=FM_JACK_HOLE_D+0.6, h=0.31); }
}
// front shell: the jack axis is below... the barrel sits in the end wall, so the wall under its axis is open down to
// the split (the back shell's jack_tab fills it), and the board edge (0.5 into the wall) gets a relief open to the split
module jack_notch() {
  translate([FM_CX-FM_JACK_HOLE_D/2, IN_Y1-0.01, Z_SPLIT-1]) cube([FM_JACK_HOLE_D, WALL+1, FM_JACK_AXIS_Z-(Z_SPLIT-1)]);
  translate([fm_b[0]-0.4, IN_Y1-0.01, Z_SPLIT-1]) cube([fm_b[1]-fm_b[0]+0.8, fm_b[3]-IN_Y1+0.3+0.01, fm_b[5]+0.3-(Z_SPLIT-1)]);
}
module jack_tab() { intersection() { rounded_shell(0,T);
  translate([FM_CX-FM_JACK_HOLE_D/2+asm_fit, IN_Y1, Z_SPLIT-0.01]) cube([FM_JACK_HOLE_D-2*asm_fit, WALL+1, FM_JACK_AXIS_Z-Z_SPLIT+0.01]); } }
usb_open = [USB_W+0.5, USB_H+0.5];
module dock_usb_cuts() {   // bottom end wall: same geometry as the single-board case
  translate([DOCK_USB_X, IN_Y0-WALL-1, DOCK_USB_Z]) rotate([-90,0,0]) linear_extrude(1+(DOCK_USB_MOUTH_Y-USB_RECESS_GAP)-(IN_Y0-WALL)) rr2d(USB_RECESS[0], USB_RECESS[1], USB_RECESS[2]);
  translate([DOCK_USB_X, IN_Y0-WALL-1, DOCK_USB_Z]) rotate([-90,0,0]) linear_extrude(WALL+1.5) rr2d(usb_open[0], usb_open[1], 1.4);
}
// front shell: the receptacle reaches 1.0 into the end wall, so the wall below it is open down to the split ...
module usb_notch() { translate([DOCK_USB_X-usb_open[0]/2, DOCK_USB_MOUTH_Y-0.15, Z_SPLIT-1]) cube([usb_open[0], IN_Y0+0.01-(DOCK_USB_MOUTH_Y-0.15), DOCK_USB_Z-(Z_SPLIT-1)]); }
// ... and the back shell fills it back up to just under the receptacle
module usb_tab() { translate([DOCK_USB_X-usb_open[0]/2+asm_fit, DOCK_USB_MOUTH_Y-0.15+asm_fit, Z_SPLIT-0.01]) cube([usb_open[0]-2*asm_fit, IN_Y0-(DOCK_USB_MOUTH_Y-0.15+asm_fit), F_Z1-0.1-Z_SPLIT+0.01]); }
module lip_gaps() {   // no lip beside the switch plate (left wall) or under the FM jack (top end wall)
  sw_side() translate([IN_X1-0.01, SW_Y-sw_plate[0]/2-0.5, Z_SPLIT-1]) cube([lip_t+1, sw_plate[0]+1.0, lip_h+2]);
  translate([FM_CX-FM_JACK_HOLE_D/2-0.6, IN_Y1-0.01, Z_SPLIT-1]) cube([FM_JACK_HOLE_D+1.2, lip_t+1, lip_h+2]);
}
function wheel_ch() = sqrt(pow(WHEEL_R,2)-pow(IN_X1-wx,2));
module wheel_cuts() {
  ch = wheel_ch(); wz = WHEEL_SEAT_Z+(wheel_z0+wheel_z1)/2;
  translate([IN_X1+WALL-1.0, wy-ch-2.5, wz-3.0]) cube([2, 2*ch+5, 6.0]);           // pocket: wall thinned to 1.0
  translate([IN_X1-1, wy-ch-0.6, wz-(wheel_z1-wheel_z0+1.0)/2]) cube([WALL+2, 2*ch+1.2, wheel_z1-wheel_z0+1.0]);
}
module wheel_notch() { ch = wheel_ch(); wz = WHEEL_SEAT_Z+(wheel_z0+wheel_z1)/2; translate([IN_X1-0.5, wy-ch-0.6, Z_SPLIT-1]) cube([WALL+2, 2*ch+1.2, wz-Z_SPLIT+1]); }
module wheel_tab() { ch = wheel_ch(); intersection() { rounded_shell(0,T); translate([IN_X1, wy-ch-0.6+asm_fit, Z_SPLIT-0.01]) cube([WALL+1, 2*ch+1.2-2*asm_fit, WHEEL_SEAT_Z+wheel_z0-0.5-Z_SPLIT+0.01]); } }
sw_slot = [sw_act[0]+SW_TRAVEL+0.4, sw_act[1]+0.4];
// t122u: plate in a 0.8 mm pocket in the inner wall face (put in from inside), held by two heat-stake studs through its
// M2 holes; nothing slides along a groove any more
sw_pocket = [sw_plate[0]+0.4, sw_plate[1]+0.4];
module switch_cuts() { sw_side() {
  translate([IN_X1-1, SW_Y-sw_slot[0]/2, SW_Z-sw_slot[1]/2]) cube([WALL+2, sw_slot[0], sw_slot[1]]);                 // knob slot
  translate([IN_X1-1, SW_Y-sw_pocket[0]/2, SW_Z-sw_pocket[1]/2]) cube([sw_plate_x1-IN_X1+1, sw_pocket[0], sw_pocket[1]]);   // plate pocket
} }
module switch_studs() { sw_side() for (s=[-1,1])
  translate([sw_plate_x1+0.01, SW_Y+s*SW_HOLE_P/2, SW_Z]) rotate([0,-90,0]) cylinder(d=SW_STUD_D, h=sw_plate[2]+SW_STUD_OUT+0.01, $fn=20);
}
// deck: backing ribs behind both plate ends (outside the body), stopping 0.1 short of the wall face; a slot open to the
// top clears each melted stud head (<= 1.0 tall, <= 3.6 across) as the front shell comes down
module switch_backing() { sw_side() difference() {
  for (s=[-1,1]) translate([IN_X1-0.1-SW_BACK_RIB, s>0 ? SW_Y+sw_body[0]/2+0.4 : SW_Y-sw_plate[0]/2-0.2, DECK_Z1-0.01])
    cube([SW_BACK_RIB, sw_plate[0]/2+0.2-sw_body[0]/2-0.4, sw_plate_b[5]-DECK_Z1+0.01]);
  for (s=[-1,1]) translate([IN_X1-0.1-1.2, SW_Y+s*SW_HOLE_P/2-1.8, SW_Z-1.8]) cube([1.3, 3.6, 10]);
} }
module switch_labels() {   // engraved on the LEFT face; ON toward the top end
  for (L=[["ON",1],["OFF",-1]]) translate([IN_X0-WALL+0.4, SW_Y+L[1]*(sw_slot[0]/2+0.8), SW_Z])
    rotate([90,0,-90]) linear_extrude(1) text(L[0], size=1.8, font="DejaVu Sans:style=Bold", halign=L[1]>0?"right":"left", valign="center");
}
// Feather LEDs: one light tunnel per LED from the ceiling down to just above the part, open through the front face
module led_tubes() {
  for (l=f_leds) translate([l[0],l[1],F_Z1+l[4]]) cylinder(d=l[2]+2*l[3], h=Z_CEIL-(F_Z1+l[4])+0.01);
  translate([f_reset[0],f_reset[1],F_Z1+f_reset[4]]) cylinder(d=f_reset[2]+2*f_reset[3], h=Z_CEIL-(F_Z1+f_reset[4])+0.01);
}
module led_cuts() {
  for (l=f_leds) translate([l[0],l[1],F_Z1+l[4]-1]) { cylinder(d=l[2], h=T); translate([0,0,T-0.4-(F_Z1+l[4]-1)]) cylinder(d1=l[2], d2=l[2]+1.0, h=0.41); }
  translate([f_reset[0],f_reset[1],F_Z1+f_reset[4]-1]) cylinder(d=f_reset[2], h=T);    // RESET pin hole (paper clip)
}
// clamp posts from the ceiling: FM standoffs (short, with centring pegs), Feather holes (socket for the deck peg tip), deck
fm_post_h = Z_CEIL - fm_b[5];   // = FM_GAP_FRONT
deck_posts = [[2.0, 54.5], [2.0, 62.5]];   // t122u: x -3 -> +2, clear of the switch lugs while the switch is put in sideways
module posts() {
  for (h=fm_holes) translate([h[0],h[1],fm_b[5]]) { cylinder(d=5.5, h=fm_post_h+0.01);
    translate([0,0,-FM_PEG_IN]) { cylinder(d=FM_PEG_D, h=FM_PEG_IN+0.01); translate([0,0,-0.01]) cylinder(d1=FM_PEG_D-0.6, d2=FM_PEG_D, h=0.3); } }
  // t141u: Feather hold-down posts carry the centring pegs (down through its holes, 1.0 past its back face) so the
  // Feather sets into the front shell; the frame standoffs below have holes for the peg tips
  for (h=f_holes) translate([h[0],h[1],F_Z1+0.05]) { cylinder(d=F_POST_D, h=Z_CEIL-F_Z1-0.05+0.01);
    translate([0,0,-(F_T+0.05+F_PEG_OUT)]) { translate([0,0,0.3]) cylinder(d=F_PEG_D, h=F_T+0.05+F_PEG_OUT-0.3+0.01); cylinder(d1=F_PEG_D-0.6, d2=F_PEG_D, h=0.31); } }
  front_bosses();
  for (p=deck_posts) translate([p[0],p[1],DECK_Z1]) cylinder(d=post_d, h=Z_CEIL-DECK_Z1+0.01);
}

module front_bosses() { for (i=[0:3]) let(p=scr_xy[i], sx=sign(p[0]), sy=p[1]<IN_L/2?-1:1)
  hull() { translate([p[0],p[1],Z_SPLIT]) cylinder(r=boss_r[i], h=boss_z1[i]-Z_SPLIT);
           translate([sx>0?p[0]:IN_X0-0.5, sy>0?p[1]:IN_Y0-0.5, Z_SPLIT]) cube([sx>0?IN_X1+0.5-p[0]:p[0]-IN_X0+0.5, sy>0?IN_Y1+0.5-p[1]:p[1]-IN_Y0+0.5, boss_z1[i]-Z_SPLIT]); } }
module boss_pilots() { for (i=[0:3]) let(p=scr_xy[i]) translate([p[0],p[1],Z_SPLIT-1]) {
  cylinder(d=scr_pilot, h=(i<2 ? scr_tip_z+1.0 : boss_z1[i]+0.01)-(Z_SPLIT-1), $fn=20); cylinder(d1=scr_pilot+0.8, d2=scr_pilot, h=1.4, $fn=20); } }
// ---------------- FRONT SHELL ----------------
module top_half() { union() { switch_studs();   // studs added after the plate pocket is cut
  difference() {
    union() {
      difference() { intersection() { rounded_shell(0,T); translate([-50,-50,Z_SPLIT]) cube([100,200,T]); } cavity(Z_SPLIT-1, Z_CEIL); }
      posts(); led_tubes();
    }
    translate([0,0,Z_SPLIT-0.01]) difference() { lip_outline(lip_t+fit, lip_h+0.3); translate([0,0,-1]) lip_outline(-0.01, lip_h+3); }
    boss_pilots(); jack_cuts(); jack_notch(); dock_usb_cuts(); usb_notch(); wheel_cuts(); wheel_notch(); switch_cuts(); switch_labels(); led_cuts();
  }
} }
// ---------------- BACK SHELL ----------------
// t141u: a plain tub. The frame rests on its rim; four counterbored corner columns take the screws from the back face.
module back_columns() { for (p=scr_xy) let(sx=sign(p[0]), sy=p[1]<IN_L/2?-1:1)
  hull() { translate([p[0],p[1],0]) cylinder(r=col_r, h=DECK_Z0);
           translate([sx>0?p[0]:IN_X0-0.5, sy>0?p[1]:IN_Y0-0.5, 0]) cube([sx>0?IN_X1+0.5-p[0]:p[0]-IN_X0+0.5, sy>0?IN_Y1+0.5-p[1]:p[1]-IN_Y0+0.5, DECK_Z0]); } }
module column_holes() { for (p=scr_xy) translate([p[0],p[1],0]) {
  translate([0,0,-1]) cylinder(d=scr_cb_d, h=scr_head_z+1, $fn=32);                       // counterbore from the back face
  translate([0,0,-1]) cylinder(d1=scr_cb_d+1.0, d2=scr_cb_d, h=1.5, $fn=32);               // entry chamfer
  translate([0,0,scr_head_z-0.01]) cylinder(d=scr_clr, h=DECK_Z0-scr_head_z+1, $fn=20); } }   // clearance through the web
module bottom_half() {
  difference() {
    union() {
      difference() { intersection() { rounded_shell(0,T); translate([-50,-50,-1]) cube([100,200,DECK_Z0+1]); } cavity(FLOOR_T, DECK_Z0+1); }
      intersection() { rounded_shell(0,T); back_columns(); }
    }
    // floor pocket under the hanging holder (clearance only)
    translate([holder_box[0]-holder_pocket_clr, holder_box[2]-holder_pocket_clr, FLOOR_T-HOLDER_POCKET]) cube([holder_box[1]-holder_box[0]+2*holder_pocket_clr, holder_box[3]-holder_box[2]+2*holder_pocket_clr, 5]);
    column_holes(); jack_cuts();
  }
}
// ---------------- DECK ----------------
wire_slots = [[IN_X0+ledge_w+0.1, -F_W_HALF()-0.2, 12.0, 22.0],     // left: holder + lead -> BAT, switch / divider
              [IN_X0+ledge_w+0.1, -F_W_HALF()-0.2, 39.0, 47.0],     // left: FM SDA / SCL (from under the deck) -> SDA / SCL
              [F_W_HALF()+0.2, IN_X1-ledge_w-0.1, 7.0, 17.0]];      // right: holder - lead, FM 3V3 / GND -> 3V3 / GND
function F_W_HALF() = (fb[1]-fb[0])/2;
// t141u holder pin slots + through-grooves for the battery wires (+ pin -> left wire slot -> BAT; - pin -> right edge,
// down the back-shell side channel beside the holder, up through the right wire slot -> GND)
pin_slot = [3.0, 3.6];
wire_grooves = [[holder_pins[0], [IN_X0+ledge_w+1.7, 15.0]], [holder_pins[1], [12.0, holder_pins[1][1]]]];
module deck() {
  difference() {
    union() {
      intersection() { rounded_shell(0,T); translate([-50,-50,DECK_Z0]) cube([100,200,DECK_T]); }   // full outline
      translate([0,0,Z_SPLIT-0.01]) difference() { lip_outline(lip_t, lip_h+0.01); translate([0,0,-1]) lip_outline(0, lip_h+3); translate([0,0,-Z_SPLIT+0.01]) lip_gaps(); }
      wheel_tab(); usb_tab(); jack_tab();
      // FM support posts up to the (flipped) module's component side, with short centring pegs into its holes
      for (h=fm_holes) translate([h[0],h[1],DECK_Z1-0.01]) { cylinder(d=fm_deck_post_d, h=fm_b[4]-0.05-DECK_Z1+0.01);
        translate([0,0,fm_b[4]-DECK_Z1-0.06]) { cylinder(d=FM_PEG_D, h=FM_PEG_IN+0.06-0.3); translate([0,0,FM_PEG_IN+0.06-0.31]) cylinder(d1=FM_PEG_D, d2=FM_PEG_D-0.6, h=0.3); } }
      // Feather standoffs (the pegs now come from the front-shell posts)
      for (h=f_holes) translate([h[0],h[1],DECK_Z1-0.01]) cylinder(d=4.4, h=F_STANDOFF+0.01);
      switch_backing();
      // wheel cradle: low blocks on the -Y and +Y sides of the body; dial side open to the wall
      for (s=[-1,1]) translate([wbody_b[0]+1.0, s>0 ? wbody_b[3]+0.15 : wbody_b[2]-1.15, DECK_Z1-0.01]) cube([wbody_b[1]-wbody_b[0]-1.0, 1.0, 1.5]);
    }
    for (h=f_holes) translate([h[0],h[1],DECK_Z0-1]) cylinder(d=F_PEG_D+0.5, h=DECK_T+F_STANDOFF+2);                    // peg-tip holes
    translate([jack_b[0]-0.4, jack_b[2]-0.5, DECK_Z0-1]) cube([jack_b[1]-jack_b[0]+0.8, IN_Y1-jack_b[2]+2, DECK_T+2]);   // notch: the jack dips into the deck
    for (s=[-1,1]) translate([wx-4.5, wy+s*3, DECK_Z0-1]) cylinder(d=1.8, h=DECK_T+2);                                    // wheel locating bosses
    for (w=wire_slots) translate([w[0], w[2], DECK_Z0-1]) cube([w[1]-w[0], w[3]-w[2], DECK_T+2]);                         // wire slots
    for (p=scr_xy) translate([p[0],p[1],DECK_Z0-1]) cylinder(d=scr_clr, h=DECK_T+2, $fn=20);                             // screw clearance
    for (p=holder_pins) translate([p[0]-pin_slot[0]/2, p[1]-pin_slot[1]/2, DECK_Z0-1]) cube([pin_slot[0], pin_slot[1], DECK_T+2]);
    for (g=wire_grooves) hull() for (q=g) translate([q[0]-0.7, q[1]-0.7, DECK_Z0-1]) cube([1.4, 1.4, DECK_T+2]);
    jack_cuts();
  }
}

module sl() { if (part=="xsection") translate([sec_x-100, -10, -10]) cube([100, 120, 60]);   // half: everything at x < sec_x
 else translate([-50, sec_y, -10]) cube([100, 0.6, 60]); }
module bxs() { translate([IN_X0-WALL-1, SW_Y-14, Z_SPLIT-1]) cube([12, 28, 20]); }
if (part=="top") translate([0,0,T]) rotate([180,0,0]) top_half();
else if (part=="bottom") bottom_half();
else if (part=="deck") translate([0,0,-DECK_Z0]) deck();
else if (part=="top_raw") top_half();
else if (part=="bottom_raw") bottom_half();
else if (part=="deck_raw") deck();
else if (part=="g_holder") g_holder();
else if (part=="g_feather") g_feather();
else if (part=="g_fm") g_fm();
else if (part=="g_wheel") g_wheel();
else if (part=="g_switch") g_switch();
else if (part=="g_switch_on") g_switch(SW_TRAVEL/2);
else if (part=="g_switch_off") g_switch(-SW_TRAVEL/2);
else if (part=="g_screws") g_screws(true);
else if (part=="g_screws_full") g_screws(false);
else if (part=="print") { color(C_BOTTOM) bottom_half(); color(C_TOP) translate([W_OUT+10,IN_L,T]) rotate([180,0,0]) top_half(); color(C_DECK) translate([2*W_OUT+20,0,-DECK_Z0]) deck(); }
else if (part=="closed") { color(C_BOTTOM) bottom_half(); color(C_TOP) top_half(); color(C_DECK) deck(); ghosts(); }
else if (part=="section") { 
  color(C_BOTTOM) intersection() { bottom_half(); sl(); } color(C_TOP) intersection() { top_half(); sl(); }
  color(C_DECK) intersection() { deck(); sl(); } color("black") intersection() { g_holder(); sl(); } color(C_G_FEATHER) intersection() { g_feather(); sl(); }
  color("royalblue") intersection() { g_fm(); sl(); } color("dimgray") intersection() { g_wheel(); sl(); } color("silver") intersection() { g_switch(); sl(); } }
else if (part=="switch_detail") {   // front shell around the switch (staked) + the deck's backing ribs, seen from inside
  color(C_TOP) intersection() { top_half(); bxs(); } color(C_DECK) intersection() { deck(); bxs(); translate([-50,-10,DECK_Z1+0.02]) cube([100,120,30]); }
  color("silver") g_switch(); }
else if (part=="xsection") { 
  color(C_BOTTOM) intersection() { bottom_half(); sl(); } color(C_TOP) intersection() { top_half(); sl(); }
  color(C_DECK) intersection() { deck(); sl(); } color("black") intersection() { g_holder(); sl(); } color(C_G_FEATHER) intersection() { g_feather(); sl(); }
  color("royalblue") intersection() { g_fm(); sl(); } color("dimgray") intersection() { g_wheel(); sl(); } color("silver") intersection() { g_switch(); sl(); } }
else {   // t141u exploded: back shell + screws | frame with the holder glued under it | front shell with the components set in
  color(C_BOTTOM) translate([0,0,-24]) bottom_half(); color("#222222") translate([0,0,-34]) g_screws(false);
  translate([0,0,-10]) { color(C_DECK) deck(); color("black") g_holder(); }
  color(C_TOP,0.75) translate([0,0,6]) top_half();
  translate([0,0,6]) { color(C_G_FEATHER) g_feather(); color("royalblue") g_fm(); color("dimgray") g_wheel(); color("silver") g_switch(); } }
