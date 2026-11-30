# MI03 FM Pocket Radio + 18650 case (adapted from the OpenALD single-board case)

For the stock MI03 board (silk "MLA-M3(2291) V4.1 20240627"), with its 300 mAh LiPo swapped for an 18650 in an
MPD BH-18650-PC holder (the same holder OpenALD uses). **CAD only: nothing has been printed, assembled or tested.**
This folder is separate from the OpenALD v1.0 design: none of the OpenALD files were changed.

**t116u (2026-11-24): the OpenALD single-board and Feather radios moved their USB-C to the bottom end** (31.9 × 33.86 end footprint, centred USB-C) and no longer share this case's envelope; the MI03 keeps its side USB-C and is **not dock-compatible**. Earlier on 2026-11-24 this case was the reference envelope for the OpenALD single-board and Feather radios (same
89.75 × 34.83 length and thickness, widths 30.5 single board / 32.9 Feather vs 27.5 here, same USB-C position: 30.3 mm from the top outer end, 7.55 mm behind the front face,
mouth 1.0 mm inside the left face, 13.0 × 7.6 r 3 recess). The MI03 files themselves were not changed. **The MI03 is not dock-compatible** (Victor, 2026-11-24: "The mi03 version doesn't need to work with the dock."): the
charging dock is designed and checked only for the OpenALD single-board and Feather radios. Charge the MI03 with a
USB-C cable.

## Part colours (t124u)
Victor: "make all 3 cases and their parts different colors so it is easy to tell the parts apart". Each case family has
its own hue (single board **blues**, Feather **greens**, MI03 **oranges / reds**, dock **purples**); this one uses
**oranges / reds**. The same colours are used in every preview and in the coloured 3MF plate **`stl/mi03_case_colored.3mf`** (all printed parts laid
out on one plate, the battery frame and two plungers, each a separate named object with its colour; source `../tools/palette.py`, rebuilt by
`../tools/make_3mf.py`). Colours are only for telling the parts apart; print in any filament.

| Part (STL) | What | Colour | Hex |
|---|---|---|---|
| `stl/mi03_front_shell.stl` | front shell | orange | `#E8731A` |
| `stl/mi03_back_shell.stl` | back shell | peach | `#F7C08A` |
| `stl/mi03_battery_frame.stl` | battery frame (sandwiched by the 4 corner screws; t142u, was `mi03_battery_frame_back_mount.stl`) | brown | `#8C3B0C` |
| `stl/mi03_button_plunger.stl` | button plunger | red | `#D62828` |
| `stl/mi03_switch_carrier.stl` | switch carrier | mustard | `#E5B80B` |
| `stl/mi03_switch_knob.stl` | switch knob | maroon | `#7A0F2E` |

## Files
* `mi03_case.scad`: the parametric source. Every measurement Victor gave is a named parameter at the top, and
  every guess is marked `ASSUMED`. `frame_mount` is `"back"` (the only option since t132u).
* `stl/mi03_front_shell.stl`: front face with the LCD window, plungers/pin holes, **and (since 2026-11-22) the
  USB-C opening, the power-switch slot and the headphone-jack opening**, which since t132u are open-ended slots
  closed from below (since t142u by tongues on the battery frame). The board screws straight into it, and (t142u) it has the four
  corner-screw bosses.
* `stl/mi03_back_shell.stl` (t142u): plain tub with four counterbored corner columns. No lip, snaps, ledges or tongues.
* `stl/mi03_battery_frame.stl` (t142u): full-outline plate clamped between the shells (holder glued to its underside), with
  the alignment lip, the slot-closing tongues and the four screw clearance holes.
* `stl/mi03_button_plunger.stl`: print 2.
* `stl/mi03_switch_carrier.stl` + `stl/mi03_switch_knob.stl`: the switch cap, now two pieces (print 1 of each).
* `scripts/build.sh` rebuilds the STLs, runs the fit check and renders the previews. `scripts/check_fit.py` runs the
  watertight and single-body checks, the interference checks, the drop-in sweeps and the
  glue-area measurement. `scripts/sections.py` draws the cross-sections.
* `fit_report.txt` is the latest check output. `previews/*.png` are the pictures.

## What changed in t152u (2026-11-29): 1.0 mm pin holes
Victor (t152u, 2026-11-29): "update all case models that have pin holes: make the pin holes 1mm in size so a small paperclip can fit through." The S2 / S4 / S5 pin holes in the
front shell are 1.0 mm through (were 1.2 mm modelled); the 2.4 mm lead-in cones stay (45°, now 0.7 deep) and the 3.0 mm
guide tubes are unchanged. Only `stl/mi03_front_shell.stl` (and the 3MF) changed. Not printed.

## What changed in t150u / t151u (2026-11-29): deeper back shell, negative-pin hole in the frame
Victor: "MI03 back case needs to be 1.5mm deeper for the battery to fit properly with the battery holder I am using. The
battery holder is also a through board design so the negative pin sits over the headphone jack. I cut the pin off and
made a hole in the frame about 4 mm to the left of the bottom right screw hole. Can you add the hole in the frame? Don't
change anything else." Then (t151u): the hole must be exactly 2 mm.
* **Back shell 1.5 mm deeper** (`back_extra_depth = 1.5`): floor top z −27.15 → −28.65, back face −28.75 → −30.25.
  Back shell 21.6 → 23.1 mm tall; case **32.0 × 86.25 × 36.33 mm** (was 34.83 thick). Floor 1.6, walls, the four corner
  columns, the 2.2 mm webs and the frame face are unchanged; the columns and the Ø4.2 counterbores are simply 1.5 mm
  longer (heads now 20.9 mm below the back face). **Screws unchanged: 4 × M2 × 10** (the head still seats on the same
  web, same 6.2 mm of thread); you only need a driver that reaches 20.9 mm deep.
* **Ø2.0 mm through hole in the battery frame** (`neg_pin_hole`) at **X −9.2, Y 2.05**: 4.0 mm (centre to centre) from the
  screw hole at X −13.2, Y 2.05, at the same Y. "Bottom right" read as: viewed from the **back** (back shell off, holder
  side toward you), jack end at the bottom, so right = −X = the USB-C side. If you meant viewed from the front (or the
  board side), it belongs at X +9.2 instead (mirror; change `neg_pin_hole`). 1.8 mm of plate between it and the Ø2.4
  screw hole, 5.8 mm to the outer edge, 1.55 mm to the inner wall line.
* The front shell, switch carrier, knob and plungers are unchanged (identical geometry). **CAD only: not printed.**

## What changed in t142u (2026-11-28): wider sandwich case, four corner screws
Victor: "can you also simplify the mi03 case as well. Make everything mount into the front part of the case and have a
similar sandwich design? The board should still be screwed into the front part of the case to ensure the LCD zebra strip
has a good connection." Four corner screws didn't fit the 27.5 mm width, so Victor chose: "Widen the MI03 to about 31-33
mm so it gets four corner screws."

* **Width 27.5 → 32.0 mm** (`wall_x = 4.25`: only the side walls get thicker; the cavity, the board position, the Z
  stack, the 86.25 mm length and the t132u 3.5 mm shorter jack end are unchanged). **Outside: 32.0 W × 86.25 L × 34.83 T
  mm** (knob +2.45 on the switch side). **Why 32.0:** this is the smallest width where a counterbored back-shell column
  fits beside the 18650 holder with printable walls. Per side: holder half-width 10.45 + 0.3 clearance + 0.35 column skin
  + Ø4.2 counterbore + 0.7 outer skin = 16.0. 31.5 mm would leave only 0.45 mm for both skins together.
* **Sandwich, like the Feather (t141u):**
  * **Front shell** (z −5.55 .. +6.08) takes everything: the board, still screwed into its three front-shell bosses with
    3 × M2 × 4 (top hole, bottom holes X ±7.6929 Y 6.7071) so the LCD press ribs keep the zebra strip compressed; the
    switch carrier and knob; the plungers.
  * **Battery frame** (z −7.15 .. −5.55, 1.6 mm) now has the full outside outline and shows as a thin stripe on the
    outside. The holder is glued base-up under it as before. It carries the 1.8 mm alignment lip into the front-shell
    rebate (lip gaps around the screws and across the jack end), the **switch / USB-C / jack tongues** (moved from the back shell), the
    PCB edge ribs, the pin slots, the wire groove, the holder holes and four Ø2.4 screw holes.
  * **Back shell** (z −28.75 .. −7.15): plain tub. Snaps, ledges, lip, tongues, the old 2 frame-screw columns and the pry
    notch are gone. Four corner columns inside the side walls (faces 0.3 mm from the holder) have **Ø4.2 counterbores
    from the back face** down to a **2.2 mm web** with a Ø2.4 clearance hole.
* **Screws: 4 × M2 × 10 pan-head self-tapping** (head ≤ Ø3.8 × 1.3) at **X ±13.2, Y 2.05 and 78.3** (level with the outer
  corner-arc centres). They go from the back face through the column web and the frame into **front-shell bosses r 1.7
  with Ø1.7 pilots** (lead-in cone; pilot 1.0 deeper than the tip). Head seat z −9.35 (19.4 mm below the back face: use a slim
  driver), tip z +0.65, **6.2 mm of thread** in the front shell. The old 2 × M2 × 8 countersunk frame screws are gone.
* **Clearances:** back-shell column → holder 0.3 mm; front boss → board edge ≥ 0.95 (board 21 wide at the ends);
  counterbore → outer skin 0.7, → column inner face 0.35; screw shank → holder 0.85, → PCB 1.70 (fit report). The counterbore rims cut
  the back-face edge rounding (r 2) about 0.5 mm deep at the four corners (cosmetic). The holder's top corners sit 0.14
  from the cavity's r 3 corners (unchanged from before).
* **Side openings through the thicker walls:** the switch stem is 2.25 mm longer (knob position unchanged relative to
  the outer face); the USB-C plug recess outside is now 2.45 mm deep (13 × 7.6, stops 0.55 outside the receptacle face as before);
  slot notches from the split: stem 2.25, flange pocket 1.65, USB-C 4.08, jack 2.93 mm.
* **Assembly:** front shell face down → carrier, plungers, board (3 screws), knob → frame + holder (tongues up) onto
  it → back shell over the holder → 4 screws from the back. The fit check sweeps each step (all clear).
* The frame STL was renamed `stl/mi03_battery_frame.stl`. New sections: `previews/section_corner_screws_x13.2.png`,
  `section_corner_screws_y2.05.png`, `section_corner_screws_y78.3.png`, `section_plan_z-12.png`. The old
  `section_frame_back_mount*.png` and `section_snap_y62.png` were removed. **CAD only: not printed.**

## What changed in t132u (2026-11-28): 3.5 mm shorter, bottom holes moved, open-ended side slots
Victor: "the MI03 case need to be 3.5mm shorter at the bottom, the bottom 2 board mounting holes need to be moved in
towards each other and up 1mm diagonally. The top/front case needs to be shorter so the switch cap can slide into the
slot where it goes (same with usb-c connector) and the bottom part or frame of the case can cover them from the other
side." **Modelled and fit-checked in CAD only; not printed or tested.**

* **3.5 mm shorter at the bottom (jack) end** (`bot_shorten = 3.5`): outside **27.5 W × 86.25 L × 34.83 T mm**
  (was 89.75 long). The inner jack-end wall moved from Y −4.45 to **Y −0.95** (Y = 0 is the board's bottom edge).
  The jack barrel (assumed Ø5.0, axis z −2.625) now passes **through** the 2 mm end wall and ends **0.30 mm proud**
  of the outer face. The old 6.8 mm plug hole + 7.8 mm counterbore is replaced by a **Ø5.6 mm hole** (0.3 mm/side,
  `jack_hole_clr`) with a 0.6 mm edge break outside, and a 6.4 mm wide, 0.3 mm deep relief inside the wall for the jack
  body.
* **Bottom two board holes moved 1 mm diagonally** (read as 1 mm along the 45° diagonal = 0.7071 mm inward in X and
  0.7071 mm up toward the top end in Y; `hole_bot_move = 1.0`):
  old centres **X ±8.400, Y 6.000** (74.000 mm from the board top, 2.100 mm in from the 21 mm wide edge) →
  new centres **X ±7.6929, Y 6.7071** (`hole_bot_d` = 73.2929 from the top, `hole_bot_in` = 2.8071).
  The front-shell bosses and the board screws follow. The MI03 board is the stock board (no PCB in this repo), so
  only the case changed: **check that the real board's holes are where you want them** before printing.
* **Front shell "shorter" at the switch, USB-C and jack** (done locally, not by moving the whole split): the front
  shell's side/end walls are cut away from the split (z −8.15) up to each opening, so each opening becomes an
  open-ended slot that the part slides into along Z. The **back shell grows matching tongues** that fill each notch
  from the other side when the case is closed (0.15 mm clearance per side and on top, `fit`).

  | Slot (front shell) | Width | Open from the split (z −8.15) up to | Notch depth | Tongue (back shell) |
  |---|---|---|---|---|
  | Switch stem slot | 5.4 mm (Y) | z −3.3 (bottom of the 2.8 mm stem slot) | 4.85 mm | 5.1 wide, top z −3.45 |
  | Switch flange pocket | 8.4 mm (Y) | z −3.9 (pocket floor) | 4.25 mm | 8.1 wide, top z −4.05 |
  | USB-C | 9.44 mm (Y) | z −1.47 (centre line of the stadium opening) | 6.68 mm | lower half of the stadium cut into it |
  | Jack | 5.6 mm (X) | z −2.625 (jack axis) | 5.525 mm | lower half of the Ø5.6 hole cut into it |

  Checked clearances: tongue → switch carrier 0.35 mm, → jack / USB-C / switch stand-ins 0.25 mm, → front shell 0.15 mm.
  The tongues slide into the notches from 14 mm out without touching anything; the switch carrier slides into its
  open slot along Z from 12 mm out without touching the front shell; the board drops in from 14 mm out clear.
* **Switch cap still two pieces** (carrier + knob): the carrier slides into its slot before the board, the board's
  switch head drops into the carrier socket, the back shell's tongue closes the slot under the stem, and the knob is
  pressed on from outside.
* **Battery frame: only the "back" mount remains.** With the case 3.5 mm shorter, the option-"front" frame bosses would
  sit under the board's bottom end and block the board dropping in (there is only 0.95 mm between the board end and
  the end wall). So `frame_mount = "front"` is **retired** (the scad asserts on it) and
  `stl/mi03_battery_frame_front_mount.stl` was removed. The back-mount screws moved to **X ±9.0, Y 1.05**
  (were Y 0.3) and the back-shell columns are now r 1.6 (were r 1.9) so they clear the holder (Y 2.9) by 0.25 mm.
  Risk: the plate's Ø4.0 countersink at Y 1.05 breaks out of the plate's jack end (Y −0.75) by about 0.2 mm, and the
  screw head clears the end wall by 0.1 mm.
* Previews: `previews/exploded.png`, `previews/closeup_switch_cap.png`, `previews/closeup_usb_c.png`,
  `previews/closeup_usb_c_opening.png`, `previews/closeup_jack_end.png`, `previews/section_switch_usb_zoom.png`,
  `previews/section_switch_wall_x13.png`, `previews/section_jack_end.png`, `previews/section_jack_end_wall.png`,
  `previews/section_usb_opening_x-13.1.png`, `previews/print_layout.png`.

## What changed on 2026-11-22 (front shell + board = one unit)
* **Split moved down.** The front/back split is now at **z = −8.15**, 1 mm below the battery frame (it was at the
  PCB back face, z = 0). The front shell is 14.23 mm deep, the back shell 20.6 mm. USB-C, switch and jack are
  therefore entirely inside the front shell's walls.
* **Board screws into the front shell.** All three used holes (top centre and both bottom corners) now take an
  M2 × 4 self-tapping screw from the back of the board into a front-shell boss (1.7 mm pilots). The old front-face
  countersinks, the heat-set inserts and the M2 × 10 screws are gone. Front shell + board is one rigid unit.
* **Straight drop-in.** The board goes into the front shell straight along its axis:
  * the USB-C receptacle sticks 1 mm into the wall, so the wall has a 9.4 mm wide drop-in channel from the split up
    to it (1.1 mm of wall left outside; the plug recess stops 0.55 mm outside the receptacle to keep a 0.4 mm skin);
  * the switch head goes down a 4.1 mm wide channel into the cap carrier;
  * the jack barrel now ends **inside** the case (1.2 mm from the inner end wall) instead of poking through it.
    The end wall has a 6.8 mm plug hole with a 7.8 mm × 1.0 mm counterbore and 45° chamfer outside, so a plug
    reaches 2.2 mm in to the barrel face.
* **Case is 3.15 mm longer**: 89.75 mm (was 86.6; **t132u: now 86.25**). 2.25 mm is the jack barrel moving inside; the other 0.9 mm
  (barrel-to-wall gap 1.2 mm instead of the old 0.3) makes room for the option-"front" frame screws between the
  board's bottom end and the plate edge. Width (27.5 mm) and thickness (34.83 mm) are unchanged.
* **Back shell is a snap-on cover.** A 1.8 mm tall, 0.9 mm lip goes into a rebate in the front shell, with 4 snap
  bumps (0.3 mm, 8 mm long, 45° flanks) on the long sides at 18 and 62 mm from the top, and a pry notch at the top
  end. There is no lip along the straight part of the jack end so that wall stays a full 2 mm under the plug hole.
  The old snap tabs and the switch keeper zone are gone.
* **PCB edge supports** (between S1/S3, 33–62 mm from the top) are now tapered ribs on the battery frame, reaching
  0.05 mm under the board edge, instead of ledges in the back shell.
* **Switch cap is two pieces** (see below), because the wall slot is now closed all round.

## Size and Z stack
Z = 0 at the PCB back face.

| Z (mm) | What |
|---|---|
| +6.08 | Front face (front wall 1.6 mm, as in OpenALD) |
| +4.48 | Inside of the front face (0.3 mm above the LCD glass) |
| +4.18 | LCD glass top: board top + 1.4 mm backlight + 1.78 mm glass, **assumed stacked** |
| +2.50 | Button cap tops (1 mm body + 0.5 mm cap) |
| 0 to +1.0 | PCB |
| −5.25 | Bottom of the jack, the deepest part on the back (switch −3.8, USB-C −3.1) |
| −5.55 | Top of the battery frame (0.3 mm air gap under the jack) = front shell / frame split (t142u) |
| −7.15 | Underside of the frame = glue face = holder base (holder mounted **base up**) |
| −7.15 | (t142u) frame / back shell split. The front shell / frame split is at −5.55, frame lip up to −3.75 |
| −26.75 | Lowest point of the cell (holder plus cell assumed 19.6 mm) |
| −28.65 | Top of the floor (t150u: 1.5 mm deeper, 1.9 mm below the modelled cell; was −27.15) |
| −30.25 | Back face (1.6 mm floor, as in OpenALD; t150u, was −28.75) |

**Outside size: 32.0 mm wide × 86.25 mm long × 36.33 mm thick** (t150u: back shell 1.5 mm deeper, was 34.83; t142u: was 27.5 wide; t132u: was 89.75 long). The switch knob sticks out another 2.45 mm on one
side.

## Battery-frame mounting (t142u: sandwich)
The frame is clamped between the front and back shells by the **4 × M2 × 10 pan-head self-tapping corner screws**
(see the t142u section). Its lip locates it in the front-shell rebate, and the front shell's top-end post (0.05 mm above
the plate) backs up its top end. Cell swap: undo the 4 screws, lift off the back shell, take the cell out of the holder
(the frame and holder stay on the front unit), reverse. (Before t142u: 2 × M2 × 8 countersunk into back-shell columns + snaps.)

## How it goes together
1. **Battery frame and holder.** Trim the holder's two PC pins to **1.4 mm or less** and solder 26–28 AWG silicone
   wires to them. Glue the holder **base up** to the flat underside of the battery frame, with its − (spring) end
   toward the jack end.
   * The pins sit in the frame's 3.0 × 3.6 mm slots, and the holder's two 3.2 mm holes line up with matching holes
     in the frame. A 3 mm drill bit or pin through each pair keeps the holder aligned while the glue sets.
   * Optionally, add 2-56 or M2.5 screws through those holes with nuts on the frame top.
   * The jack-end wire runs in a 1.4 × 0.9 mm groove on the frame top, sideways out from under the jack. Both wires
     then run over the frame to the stock VBAT pads.
   * Check the polarity at the VBAT pads with a meter before you put a cell in.
2. **Switch carrier into the front shell.** Lay the front shell face down and slide the **carrier** into its
   open-ended slot from the open (split) side (t132u): stem outward in the stem slot, flange in the pocket, resting on
   the pocket floor. Slide it to the
   same position as the board's switch. (The knob goes on later.)
3. **Plungers.** Drop the two plungers into their holes, flange side in.
4. **Board.** Lower the board (LCD, buttons, everything soldered, battery wires attached) straight down into the
   front shell. The USB-C slides into its open-ended wall slot and the jack barrel into the end-wall notch (t132u); the switch head drops into the
   carrier's socket, which is open toward the board. Fix it with **3 × M2 × 4 self-tapping pan-head screws** from
   the back of the board into the front-shell bosses (top hole and both bottom corners).
5. **Knob.** Press the switch knob onto the stem from outside (tight fit, add a drop of CA glue).
6. **Battery frame (t142u).** Insert the cell in the holder. Lower the frame (holder underneath, lip and tongues
   toward the front shell) onto the front unit: the lip enters the rebate and the tongues slide into the switch,
   USB-C and jack notches and close them.
7. **Close (t142u).** Put the back shell over the holder onto the frame and drive the **4 × M2 × 10 pan-head
   self-tapping screws** from the back face through the counterbores, the frame and into the front-shell bosses.
   Snug only: the pilots are in plastic.

## Controls and openings
* **S1 and S3** (37.25 and 45 mm from the top) use through-case plungers. The 3.1 mm stem passes through a 3.5 mm
  hole and stands 0.8 mm proud. The 5.6 mm flange inside keeps the plunger from falling out. At rest the plunger
  sits 0.15 mm above the button cap and has 0.3 mm of play below the ceiling.
* **S2, S4 and S5** (54, 62 and 70.75 mm) use pin holes, **1.0 mm through since t152u** (was modelled 1.2 mm;
  `pinhole_clr` now 0; printed holes tend to come out a little small, so open them with a 1 mm drill if a paperclip binds). Each has a 2.4 mm lead-in cone on the outside and a 3.0 mm guide tube that ends 0.35 mm
  above the button cap.
* **Power switch (two-piece cap).** (t132u: the slot and pocket are again open toward the split and closed by a
  battery-frame tongue since t142u; the cap stays two pieces so the knob can be pressed on from outside after the board is in.)
  * **Carrier:** 6 × 3.6 × 1.7 mm flange in a wall pocket (z −3.9..+0.1), and a 3 × 2.4 mm stem through a
    5.4 × 2.8 mm slot (both open below since t132u, see above). Its socket fits the 1.5 × 1.5 head with 0.1 mm per side and is open toward the board
    (and toward the inside), so the head drops in when the board goes in.
  * **Knob:** the same ribbed 7 × 5 mm knob as before, sticking out 2.45 mm, with a 1.5 mm deep socket that is
    0.05 mm per side over the stem: press fit plus a drop of CA glue.
  * Travel ±1.0 mm (`sw_travel` = 2.0); the check confirms carrier and knob move freely at −1, 0 and +1 mm.
* **USB-C.** The opening is now **stadium-shaped like the USB-C receptacle** (2026-11-25): **9.44 × 3.76 mm with
  fully rounded ends, radius 1.88 mm** (half the opening height). It keeps the same 0.25 mm clearance per side
  around the 8.94 × 3.26 mm shell (`usb_open_clr`) and the same position (centre 27 mm from the top, 1.47 mm below
  the board's back face). Before, it was a rectangle with 0.4 mm corners. (t132u: the old drop-in channel is gone; the wall
  is notched from the split up to the opening's centre line and the battery-frame tongue (t142u; was the back shell) forms the lower half.) The stand-in receptacle in the fit check is stadium-shaped too.
  Close-up: `previews/closeup_usb_c_opening.png`; shape section: `previews/section_usb_opening_x-13.1.png`.
  The 13 × 7.6 mm OpenALD-style plug recess outside is unchanged. The recess stops 0.55 mm outside the receptacle face.
* **Headphone jack (t132u).** The 5 mm barrel passes through the end wall and ends 0.30 mm proud, in a Ø5.6 mm
  hole (0.6 mm edge break) split at the jack axis: upper half in the front shell, lower half in the battery-frame tongue (t142u).
  Any plug fits as on the bare board.
* **LCD window.** It is 18.4 × 12.2 mm (2026-11-21), with a 0.8 mm 45° bezel.
  * The top edge now covers **2.0 mm** of the glass (`lcd_top_cover`), so the window starts 8.75 mm from the board
    top. That hides the zebra strip.
  * The other three edges cover 0.8 mm (`lcd_border`), so the window ends 20.95 mm from the top and is 18.4 mm wide.

## LCD retaining frame (added 2026-11-20, top cover and zebra-edge ribs 2026-11-21)
The display is a bare LCD glass connected to the board only by a rubber (zebra) strip, so the front shell now holds
it in place:
* **Frame walls** (`lcd_frame_t` = 0.8 mm) hang from the inside of the front face around the glass and the backlight
  plate, with `lcd_frame_clr` = **0.2 mm** clearance per side. They stop `lcd_frame_gap` = 0.3 mm above the board.
  * Side walls run the full length of the glass and backlight; there is also a wall above the glass top edge.
  * At the glass's lower edge, a short wall locates the glass but stops 0.2 mm above the backlight plate, which
    continues under it.
  * Past the backlight's lower end there are only 3 mm corner stubs (`lcd_bl_stub`). The middle is left open for the
    LED pads and wires.
* **Light pressure.** By default (`lcd_press = "ribs"`) there are **12 short crush ribs** on the glass border outside
  the viewing window. None of them touch the backlight extension.
  * **5 ribs, each 3.0 mm long, along the top (zebra-strip) edge** (2026-11-21). They are centred 7.75 mm from the
    board top, in the middle of the 2 mm covered strip, at X = −8, −4, 0, 4 and 8 mm (`lcd_ribs_x_top`,
    `lcd_rib_len_top`). Together they press 15 mm of the 20 mm wide strip edge evenly.
  * 3 ribs, each 3.5 mm long, along the bottom edge.
  * 2 ribs, each 3.5 mm long, on each side.
  * Each rib tapers from 0.6 mm wide at the face (`lcd_rib_w`) to a 0.25 mm tip (`lcd_rib_tip`).
  * The tips reach **`lcd_preload` = 0.15 mm below the nominal glass top**. The narrow tips crush or flex slightly
    the first time the case closes, and the 1.6 mm front face bows a little. Together they give a light, even
    pressure instead of a hard stop.
  * `lcd_press = "lip"` uses one continuous thin lip around the border instead (more even pressure, but stiffer).
    `"none"` leaves only the frame.
* All of these are parameters, and the ribs follow the LCD height (`lcd_glass_t`, `lcd_bl_t`, `lcd_stacked`)
  automatically.
* **Z stack recheck.** The zebra strip agrees with `lcd_stacked = true`: the strip spans the gap between the glass and
  the board along one edge, beside the 1.4 mm backlight, and the glass rests on the backlight. Glass top is then
  1.0 + 1.4 + 1.78 = **4.18 mm** above the board's back face (3.18 mm above its front), unchanged. The LCD frame doesn't change
  the case thickness.
* **Tuning on the first print:**
  * **Missing or faint segments, or segments that come and go when you squeeze the case**, mean the zebra strip isn't
    pressed enough. Raise `lcd_preload` to 0.25–0.3, or put a 0.2–0.5 mm foam or tape shim on the ribs over the strip
    edge.
  * **Rainbow or dark blotches on the glass, or a case that won't close flat**, mean too much pressure. Lower
    `lcd_preload` to 0.05–0.1, or shave the rib tips.
  * **Never force it closed.** The glass is thin.
  * If the glass slides around, reduce `lcd_frame_clr` to 0.1. If it binds, increase it to 0.3.

## Hardware
* Board: **3 × M2 × 4 self-tapping pan-head screws** (top hole and both bottom corners, from the board back into the
  front shell; 1.7 mm pilots).
* Case (t142u): **4 × M2 × 10 pan-head self-tapping** (head ≤ Ø3.8 × 1.3), from the back face through the back
  shell and the battery frame into the front shell (1.7 mm pilots, 6.2 mm thread). Replaces the 2 × M2 × 8 countersunk
  frame screws and the snaps.
* No heat-set inserts any more.
* MPD BH-18650-PC holder and an 18650 cell (see the battery notes below).
* About 2 × 120 mm of 26–28 AWG silicone wire.
* Glue for the holder on the frame: medium CA or a thin layer of 2-part epoxy. Lightly sand both faces first. Hot
  glue also works, but it is softer. PETG is harder to glue than PLA.
* A drop of CA for the switch knob.
* Optional: 2 × 2-56 or M2.5 screws and nuts through the holder's 3.2 mm holes.

## Printing
* **Front shell:** front face down. Bosses (including the t142u corner bosses), tubes and the top-end post grow upward. Since t132u the switch, USB-C and jack openings are open toward
  the split, so they print as notches without bridges.
* **Back shell (t142u):** floor (back face) down. The corner counterbores open on the bed; the 2.2 mm webs on top
  of them are short bridges (Ø4.2) with the Ø2.4 holes in them.
* **Battery frame:** flat glue face down, ribs, lip and tongues up (t142u: the tongues' top edges carry the lower half
  of the USB-C / jack openings, short overhangs). Use 4 or more perimeters and 30% or more infill so the plate is stiff.
* **Plungers:** flange down. **Switch carrier:** flange inner face down (stem up). **Switch knob:** knob face down.
* PETG or PLA with 0.2 mm layers. No supports are expected.

## Fit check (`fit_report.txt`)
All six STLs are watertight and each is a single body. Everything was checked in the assembled position: front shell, back shell, battery frame, plungers, switch carrier and knob, the PCB outline,
LCD and buttons, jack, USB-C, switch, the inverted 18650 holder with its cell, board screws and the corner screws.
**Result: PASS, no unexpected interferences.**
* **Drop-in sweep:** the board with LCD, buttons, jack, USB-C and switch was moved straight along Z from 14 mm out
  to 0.3 mm from home in 0.25 mm steps: it touches neither the front shell nor the switch carrier anywhere.
* **Sweeps (t142u assembly order):** the switch carrier moved along Z into its open slot from 12 mm out; the
  battery frame (with lip and tongues) and the glued holder moved onto the front unit (front shell, board unit,
  carrier, knob, plungers) from 14 mm out; the back shell moved over the holder onto the frame from 30 mm out. All
  clear at every 0.25 mm step. Minimum gaps: tongue → carrier 0.35, → jack/USB-C/switch 0.25, → front shell 0.15 mm.
* **Corner screws (t142u)** touch only the front shell (thread in the 1.7 pilots); Ø1.6 screw cores miss the front
  shell entirely (pilots coaxial and deep enough). They clear the frame, the back shell, the holder (0.85) and the PCB (1.70).
* With the press ribs turned off, the LCD frame clears the LCD, the backlight and the PCB completely. With them on,
  the 12 ribs touch the glass 0.150 mm deep, all within the glass border.
* **Glue area:** 1586 mm² of flat contact between the frame and the holder base, out of 1624 mm².

Expected overlaps: the LCD rib preload, the USB-C shell's top 0.16 mm in the board-edge notch (the stand-in PCB has
no notch), and the self-tapping screws cutting into their pilots. These are checks against stand-in models built
from the measurements, not against the real parts.

## Assumptions: please measure these
1. **LCD height.** I assumed the glass sits on top of the backlight (total 3.18 mm above the board), which agrees with
   the zebra-strip construction. Measure the glass top above the board with the strip compressed as it normally
   sits; if it isn't 3.18 mm, adjust `lcd_glass_t`/`lcd_bl_t`.
   * Victor confirmed the zebra strip is on the glass's **top** edge, which is now covered by 2 mm.
   * The other three borders are assumed to be at least 0.8 mm wide outside the viewing area (`lcd_border`).
2. **Switch head.** I assumed it sits halfway down the 3.8 mm body (1.9 mm below the board), sticks out 1.5 mm past
   the board edge, and travels about 2 mm in total. Please check the head height, how far it sticks out, and the
   travel.
3. **Jack (t132u).** The barrel is assumed to end 0.30 mm outside the end wall; if the real barrel is shorter or
   the jack body sits further in, the plug may not seat. Hole clearance: `jack_hole_clr`. **Jack barrel.** I used **5.0 mm** across, not 6 mm: the jack body is only 5.25 mm tall, so a 6 mm barrel
   couldn't be centred on it. The barrel axis is at the middle of the body (2.6 mm below the board). Please measure
   the barrel diameter.
4. **USB-C.** I assumed a standard 8.94 × 3.26 mm shell, 7.35 mm deep, with its underside 3.1 mm below the board, so
   it is a mid-mount part sitting in a notch in the board edge. Please check the shell size and the height of its
   centre.
5. **Mounting holes.**
   * **t132u:** the bottom-corner holes moved 1 mm diagonally (0.7071 in, 0.7071 up): now **X ±7.6929, Y 6.7071**
     (`hole_bot_d` = 73.2929 from the top, 2.8071 in from the side edge). Before: X ±8.4, Y 6.0 (2026-11-21: 6 mm up
     from the bottom end, `hole_bot_d` = 74; "1 mm from the left and right" read as the hole edge, centres 2.1 mm in,
     2.2 mm hole). Please confirm this matches the real board.
   * The front bosses and board screws follow `hole_bot_d`.
   * The 2.25 mm hole at 28 mm is assumed centred and is **not used**, because the LED pads and wires sit near it.
     `holes[1] = "pin"` turns on a locating pin there.
6. **Back side.** Apart from the switch, USB-C and jack, I assumed nothing on the back is taller than 1.8 mm. The
   PCB edge support ribs on the battery frame (33–62 mm from the top, X 10.1–10.9 at the tip, widening to 9.3 at the
   plate) must land on bare board, and the three board-screw heads (about 3.8 mm across, 1.3 mm tall) now sit on the
   **back** of the board at the top hole and both bottom-corner holes. Please check those areas, including where the
   crystal sits. Since t132u the case end wall is 0.95 mm past the board's bottom end.
7. **Front side.** The front bosses at the top hole and the bottom corners, and the plunger flanges, must miss the
   crystal and the LED wires.
8. **Board outline.** The ends are modelled as rounded (6 mm radius at the top, 4 mm at the bottom). The case is
   rectangular, so the outline mostly matters for the 0.95 mm gap between the board's bottom edge and the end wall
   (t132u) and for the jack, which must sit at the board's bottom edge as modelled.
9. **Battery holder.** The BH-18650-PC size comes from its KiCad model (77.7 × 20.9 mm).
   * I assumed the cell reaches 19.6 mm from the holder base, and that the holes are 10.68 mm from the − end and
     55.61 mm apart (MPD drawing).
   * **New:** I assumed the holder base is flat enough to glue to. If it has ribs or a recess, the glue area is
     smaller; a thicker epoxy layer or the optional screws make up for it.
   * The pins must be trimmed to 1.4 mm or less, or they will poke above the frame into the 0.3 mm gap under the
     jack.
   **Check that your cell fits:** protected 18650s are often 69–70 mm long and may not fit this holder.
10. **t142u sandwich (CAD only).** 6.2 mm of M2 self-tapping thread in a printed Ø1.7 pilot holds (snug, don't
    strip); the Ø4.2 counterbore webs (2.2 mm) bridge cleanly; the 0.35 mm column skin beside the holder and the 0.7 mm
    outer skin print solid; a slim driver reaches the heads 19.4 mm deep; the 0.5 mm notches where the counterbores
    cut the back-face edge rounding are acceptable; the USB-C plug reaches through the 2.45 mm deep recess in the
    thicker wall; the 2.25 mm longer switch stem is stiff enough; the board corner radii (r 6 top, r 4 bottom) are
    still assumed (the corner bosses are ≥ 0.95 from the modelled board edge).

## Battery and charging notes
* An 18650 is the same Li-ion chemistry (3.7 V nominal, 4.2 V full) as the stock 502035 LiPo, so the stock charger's
  voltage is right.
* The stock charger is sized for a 300 mAh pouch, probably about 100–300 mA. A 2500–3500 mAh cell will take roughly
  **10–30 hours** to charge from empty, and the charger IC may run warm for that whole time.
* The stock pouch has its own protection board, which the 18650 does not replace. Use a protected cell if it fits, or
  check whether the MI03 board protects the battery itself.
* Keep the cell's polarity exactly as the stock leads had it. A reversed 18650 can damage the board.
