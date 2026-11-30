# OpenALD Feather RP2040 v1.0

This is a variant of the OpenALD pocket FM radio built around an **Adafruit Feather RP2040**. It has:
* an FM module (Victor's module: **27.25 × 27.25 mm, 1.6 mm board, Ø3.8 mm holes in the corners on a 20 mm square,
  a 4-pin 90° through-board header and a standard 6.35 × 14 mm headphone jack, both centred on the bottom edge, the
  jack 1 mm past the board**),
* an 18650 cell in an MPD BH-18650-PC holder (the same holder as the single-board radio),
* a **Mitsumi SIQ-02FVS3 thumbwheel** (volume/tune + push) glued into a printed cradle on the deck,
* an **SS-12F16 slide switch** (SPDT, "G4" 4 mm knob by default) dropped onto two heat-stake studs in the case wall
  (t122u; melt the stud tips with a soldering iron), no screws,
* hand-soldered wires to the Feather's header pads. **There is no custom PCB** in this variant.

**t116u (2026-11-24, still v1.0): bottom-end USB-C, dock-compatible with the single-board radio.** The Feather lies
flat at the bottom end and **its own USB-C is the charge / dock / programming port**, in the bottom end face,
**centred across the width, 6.62 mm behind the front face, mouth 1.0 mm inside the face** — the same spot as the
single-board radio, so both stand in the same charging-dock pocket (35.9 × 33.86 end footprint since t122u, see
`../charging_dock/DOCK_INTERFACE.md`). The USB-C breakout, the Schottky diode and the optional 3 mm charge LEDs are
gone; the Feather's own **CHG LED, red LED and NeoPixel shine through holes in the front face**. The MI03 radio keeps
its side USB-C and does not dock.

> **Status: design only. Nothing here has been printed, built or tested.**
> - FM module: outline, holes, jack and header from Victor's description; the header pin length/side, the jack
>   barrel diameter at the end wall and the module pin order are **assumed** (see "Measure and edit").
> - Feather part heights are datasheet estimates; board outline, holes, LEDs, buttons, pads and connectors come from
>   Adafruit's own Eagle file. Wheel and switch geometry come from their datasheets, not from measured parts.

**t122u (2026-11-24, still v1.0): Victor's fit fixes.**
* **Wider:** 35.9 mm outside (was 31.9), 4.5 mm from each Feather edge to the inner wall, so there is room for the
  battery plug on the JST side, with the same gap on the other side. The Feather stays centred. The dock pockets are now
  35.9 wide too. The single-board case keeps its 31.9 body and gets a 35.9-wide dock collar on its bottom 27 mm.
* **Feather centring pins:** the deck pegs are Ø2.2 (in the 2.5 mm holes) and stick **1.0 mm out of the Feather's top
  face**. The front-shell hold-down posts (Ø4.0) have a 2.7 × 1.3 socket for the peg tips.
* **Switch: heat-stake studs.** The switch plate drops from inside into a 0.8 mm pocket in the left wall. Two **Ø1.4
  studs** (15 mm apart, 1.5 mm longer than the plate is thick) go through the plate's two M2 holes. Melt the stud tips
  into heads (≤ 1.0 mm tall, ≤ 3.4 mm across). The plate goes in sideways from the cavity, so nothing has to slide past
  a wall lip. **Backing ribs** on the deck stop 0.4 mm behind the plate at both ends, so the switch can't be pushed
  into the case. The knob slot, the knob (2.8 mm proud) and the ON/OFF labels are unchanged.
* **FM module flipped**, with the flat side (where the header and jack pins come through) toward the front face. It
  sits **1.5 mm further toward the top end** (Y 67.96 – 95.21). The front-shell standoffs are 1.5 mm, Ø5.5, with
  **Ø3.4 pegs** that go 0.6 mm into the Ø3.8 holes. The deck has Ø6 support posts under the module's corners with the
  same pegs from below. The jack now hangs below the board and dips through a notch in the deck. **Cut the 4-pin header
  pins and the jack's solder tails to ≤ 1.2 mm on the flat side.** The wires are soldered there before you close the
  case. Seen from the flat side the header pin order is mirrored, so wire by the pin labels, not by position (the connections in the wiring diagram are unchanged).
* **Headphone hole Ø6.95** (the 6.35 barrel + 0.3 mm per side; was 6.8 with a Ø8.6 outer chamfer, now a 0.3 mm edge
  break). The jack axis is 25.99 above the back face. The hole straddles the shell split: a U-notch in the front shell
  plus a tab on the back shell.
* Close-ups: `previews/closeup_switch_inside.png`, `closeup_fm_module_pegs.png`, `closeup_feather_pins.png`,
  `section_jack_x0.png`.

![exploded](previews/case_exploded.png)

## Part colours (t124u)
Victor: "make all 3 cases and their parts different colors so it is easy to tell the parts apart". Each case family has
its own hue (single board **blues**, Feather **greens**, MI03 **oranges / reds**, dock **purples**); this one uses
**greens**. The same colours are used in every preview and in the coloured 3MF plate **`case/openald_feather_case_colored.3mf`** (all printed parts laid
out on one plate, each a separate named object with its colour; source `../tools/palette.py`, rebuilt by
`../tools/make_3mf.py`). Colours are only for telling the parts apart; print in any filament.

| Part (STL) | What | Colour | Hex |
|---|---|---|---|
| `case/case_top.stl` | front shell | green | `#2FA84F` |
| `case/case_bottom.stl` | back shell | light green | `#A8E0A0` |
| `case/deck.stl` | deck (inner plate) | dark green | `#0F5A2A` |

## Folder contents
| Path | What |
|---|---|
| `case/` | OpenSCAD source (`openald_feather_case.scad`), generated `case_params.scad` / `feather_params.scad`, print-ready **`case_top.stl`** (front shell), **`case_bottom.stl`** (back shell), **`deck.stl`** (inner plate), `case_fit_report.txt`, `build_case.sh` |
| `previews/` | `case_exploded.png`, `case_closed.png`, `case_closed_back.png`, `case_print_layout.png`, `front_face.png`, close-ups (`closeup_dock_usb_c.png`, `closeup_feather_leds.png`, `closeup_jack_end_fm.png`, `closeup_wheel.png`, `closeup_switch.png`, t122u `closeup_switch_inside.png`, `closeup_fm_module_pegs.png`, `closeup_feather_pins.png`) and sections (`section_jack_x0.png`, (`section_feather_y2.png`, `section_wheel_y58.png`, `section_fm_y80.png`) |
| `docs/` | `wiring_diagram.svg/.png`, `wiring_schematic/` (KiCad 9 schematic + PDF), `pin_map.md`, `firmware_notes.md`, `BOM.md/.csv` |
| `firmware/` | **Arduino firmware** `openald_feather/` (arduino-pico core), `build.sh` (arduino-cli), prebuilt `openald_feather_v1.0.uf2`. Compiles; **not tested on hardware** |
| `scripts/` | `layout.py` (single source of truth for the mechanical layout), `feather_data.py`, `gen_case_params.py`, `check_fit.py`, `make_wiring.py`, `make_schematic.py` (+ `sexp.py`, `symlib.py`) |
| `ref/` | Adafruit Feather RP2040 Eagle board (CC BY-SA), the parsed mechanical data, and `models/SIQ-02FVS3.wrl` |
| `archive/controls_board_pcb/` | The **retired** controls PCB from before the direct-mount change. Not used, not maintained |
| `make_all.sh` | Rebuilds everything: Feather data → wiring diagram + schematic (ERC) → case params → STLs → fit check → renders |

The charging-dock check (this radio and the single-board radio in all six pockets) is
`../charging_dock/scripts/check_dock_fit.py`, run by the dock's `build_case.sh`.

## Firmware and wiring (added 2026-11-12)
* **Wiring:** [`docs/wiring_diagram.png`](docs/wiring_diagram.png) (and `.svg`) shows every hand-soldered wire; [`docs/wiring_schematic/openald-feather-wiring.pdf`](docs/wiring_schematic/openald-feather-wiring.pdf) is the same circuit as a KiCad 9 schematic (ERC 0 errors / 0 warnings); the pin table is in [`docs/pin_map.md`](docs/pin_map.md).
* **Firmware:** [`firmware/openald_feather/`](firmware/openald_feather/) is an Arduino sketch for Earle Philhower's arduino-pico core (board "Adafruit Feather RP2040") plus the Adafruit NeoPixel library. `firmware/build.sh` compiles it with arduino-cli; `firmware/openald_feather_v1.0.uf2` is a prebuilt image (double-tap RESET through the pin-hole, copy the .uf2 to the RPI-RP2 drive). **It compiles; it has not been run on hardware.**
* **Wheel:** turn = volume (0 mutes, 1–15), short press = battery level on the NeoPixel for 3 s, hold ≥ 0.5 s without turning = seek up, push and turn = tune (200 kHz per detent by default). The last frequency and volume are saved to flash 5 s after the last change; the first boot after flashing starts at **97.3 MHz** (the settings format was bumped on 2026-11-14 so a station saved by an older build is ignored once). At power-on the battery level is shown for **5 s**, then the NeoPixel turns off.
* **Battery level colours** (NeoPixel, 50 mV hysteresis, same thresholds as the single board's 3-LED bar): green ≥ 3.90 V, yellow 3.60–3.90, orange 3.40–3.60, red slow blink 3.30–3.40, red fast blink < 3.30. Below 3.25 V the radio is powered down (it restarts above 3.45 V). The NeoPixel is **off at all other times** (no seek, error or low-battery blinks) to save battery. Its power can't be cut: on the Feather RP2040 the WS2812B's VDD is wired straight to 3.3 V and there is no NeoPixel power pin (GPIO 20 is MISO on this board), so a dark pixel still draws its idle current (~1 mA typ., datasheet value, not measured) while the switch is ON. Seek and "FM module not found" are reported only on the USB serial log.
* **Differences from the single board:** no wheel-press battery check with the switch OFF (EN holds the Feather's regulator off, so nothing can run); the level is a NeoPixel colour, not a 3-LED bar (visible through the front face, also in the dock); the firmware cannot see the charge state (only the Feather's CHG LED shows it).

## Size, layout and the dock interface (t116u)
Case frame: X across (0 = centre, +X = right = wheel side), Y along (0 = inside of the bottom / USB-C end wall, top
(jack) end at +Y), Z from the back face (0) to the front face (33.86).

| | Value |
|---|---|
| Outside | **35.90 W × 98.71 L × 33.86 T**, edges r 2 (t122u; was 31.90 wide, and 32.9 × 89.75 × 34.83 with the side USB-C) |
| Walls / floor / front | 2.0 / 1.4 / 1.6 |
| Parts | t141u sandwich: **front shell** (Z 23.61 – 33.86) with every component set into it, **battery frame** (`deck.stl`, Z 22.61 – 23.61, full outside outline, holder glued under it), **back shell** (Z 0 – 22.61) |
| Closing | **4 × M2 × 8 pan-head self-tapping screws** (head ≤ Ø3.8 × 1.3), one per corner, from the back face through counterbored back-shell columns and the frame into front-shell bosses (no snaps) |
| Dock USB-C (the Feather's own) | **centred across the width, 6.62 behind the front face, mouth 1.00 inside the bottom end face** — identical to the single-board radio (fit report: "dock interface: MATCH") |
| Visible LEDs | CHG (charging) at X 6.0, red at X −6.0 (both Y 2.0), NeoPixel at X 5.4 Y 18.0; RESET pin-hole at X 5.0 Y 12.0, **1.0 mm through** (t152u, was 1.6; tube OD 2.8 unchanged) |

**t141u (2026-11-28) sandwich.** Victor: "Update the feather case so all components are set into the front part of the
case then the frame with the battery holder glued to the other side of it can be mounted on top. Have the back of the
case have screw holes that sandwich it all together and screw from the back, through the frame, and into the front of
the case. One screw in each corner." Outside size, dock interface, USB-C, LED tunnels and the Z stack are unchanged.

**Front shell (Z 23.61 – 33.86):** everything sets into it, face down:
* the **Feather** (bottom end, Y 0.2 – 51.0, components toward the front face) on four Ø4 hold-down posts whose
  **Ø2.2 pegs** go down through its 2.5 mm holes and 1.0 mm past its back face (t141u: the pegs moved from the frame to
  these posts, so the Feather locates in the front shell). Its USB-C drops into the bottom-wall notch (mouth 1.0 inside
  the face, centre Z 27.24); a frame tab closes the notch below it.
* the **FM module** (flipped, flat side to the front; X ±13.625, Y 67.96 – 95.21, board Z 29.16 – 30.76) on four
  Ø5.5 × 1.5 standoffs with Ø3.4 pegs; the jack (Ø6.95 hole, axis Z 25.99) drops into the top-wall notch.
* the **SS-12F16 switch**, heat-staked on two studs in the left-wall pocket at Y 56 (G4 knob 2.8 mm proud, engraved
  ON / OFF), and the **thumbwheel**, dial in its right-wall slot (Y 58.7, 0.95 mm proud).
* light tunnels for the CHG, red and NeoPixel LEDs, the RESET pin tube, and the wall rebate for the frame's lip.
* **four corner bosses** (r 1.7, merged into both walls, 1.7 mm pilots): bottom corners at **X ±14.2, Y 1.9**
  (full height to the ceiling, 1.07 mm from the Feather board edge), top corners at **X ±14.4, Y 92.8** (from the frame up
  to Z 28.90, 0.26 mm under the FM board, reaching 0.92 mm under its corner edge).

**Battery frame (`deck.stl`, Z 22.61 – 23.61):** a 1.0 mm plate with the full outside outline (its edge shows as a
stripe between the shells). The **18650 holder is glued base-up to its underside** (+ end toward the USB end) and
hangs into the back shell, 0.4 mm above a floor pocket. On top: 0.4 mm Feather standoffs with holes for the peg tips,
Ø5 FM posts with Ø3.4 pegs (t141u: were Ø6, to clear the top bosses), the wheel cradle, the switch backing ribs, a
0.9 × 1.4 mm alignment lip into the front-shell rebate, and the tabs that close the USB-C, wheel and jack notches.
Through it: 2.4 mm screw clearance holes at the four corners, 3.0 × 3.6 mm slots for the holder's two PC pins (trim
them flush with the frame top: the Feather's back face is only 0.4 mm above), 1.4 mm through-grooves for the battery
wires, the jack notch and the wire slots (left Y 12 – 22 and 39 – 47, right Y 7 – 17). Wiring: + pin (USB end) →
groove → left wire slot → BAT pad; − pin (jack end) → groove to the right edge → down the back-shell side channel
beside the holder → up through the right wire slot → GND.

**Back shell (Z 0 – 22.61):** a plain tub with a 1.4 mm floor and the holder clearance pocket (0.4 mm around and
below the hanging holder). Four corner columns (r 3.2, merged into the walls, ≥ 0.55 mm from the holder) have
**Ø4.4 counterbores from the back face** up to a 2.2 mm web with a 2.4 mm clearance hole; the frame rests on the
rim and the column tops.

**Screws:** 4 × **M2 × 8 pan head, self-tapping for plastics** (the MI03 case uses the same M2 self-tapping / 1.7 mm
pilot approach). Head seat Z 20.41 (≈ 20.4 mm down the counterbore: use a long, slim driver), through the 2.2 mm web
and the 1.0 mm frame, **4.8 mm of thread** in the 1.7 mm boss pilot; tip at Z 28.41 (0.49 below the top bosses' ends).
Do not use longer than M2 × 8 in the top corners.

**Docked:** the radio stands on its bottom end in a 25 mm deep pocket in the flat dock top (35.9 × 33.86 + 0.35 per
side), front face toward you. A 20 mm window in the pocket's front wall shows the CHG LED (≈ 4 mm above the pocket
floor) and the NeoPixel (≈ 20 mm); the switch (≈ 58 mm) and the wheel (from ≈ 53 mm) are above the pocket. Plug insertion
6.0 mm past the receptacle mouth (same as the single-board radio).

## Print and assemble
1. Print `case/case_top.stl` (front face down), `case/deck.stl` (battery frame, as exported: flat glue face down, lip,
   tabs and posts up) and `case/case_bottom.stl` (back face down). PLA or PETG, 0.2 mm layers, ≥ 3 perimeters (thin
   studs and pegs); the USB-C opening bridges ≤ 9 mm. The top corner bosses end in a flat 1.7 mm overhang off the walls
   (they face the bed side when printing face down: small, normally prints without support); the back-shell
   counterbores end in a 2.2 mm web (a bridged hole; clean the 2.4 mm hole if it sags).
2. Battery frame: trim the holder's PC pins flush with the frame top, solder the battery leads (+ red, − black) and lay
   them into the frame grooves, then glue the holder base-up to the frame underside (+ end toward the USB end, pins in
   the slots). Medium CA or 5-min epoxy; sand both faces lightly.
3. Wire the Feather per `docs/pin_map.md` (wheel, switch, divider, FM header, battery leads to the BAT / GND pads, or a
   battery lead into the JST socket; 4.5 mm beside the Feather for the plug). Leave the STEMMA QT socket empty.
4. Front shell face down: slide the switch plate sideways into the left-wall pocket onto the two studs (knob out
   through the slot) and melt each stud tip into a head (≤ 1.0 mm tall). Set the Feather onto the peg posts (USB-C into
   the bottom notch), the FM module (header pins / jack tails cut to ≤ 1.2 mm on the flat side) flat side down onto
   its peg standoffs (jack into the top notch), and the wheel with its dial in the right-wall slot.
5. Lay the battery frame onto the front shell (lip into the rebate; the wheel's locating bosses into the frame holes,
   the cradle around it). Insert the cell into the holder.
6. Put the back shell on and drive the **4 × M2 × 8** screws from the back face. Snug, do not over-tighten (self-tapping
   into plastic).

## Measure and edit (all in `scripts/layout.py`, then `case/build_case.sh`)
* FM module: `FM_S`, `FM_HOLE_PITCH`, `FM_JACK_D/L/OUT`, `FM_JACK_HOLE_D` (= barrel + 0.6), header stubs `FM_HDR`,
  `FM_GAP_FRONT` (front standoff height), `FM_PEG_D`, `FM_SHIFT`.
* Switch: `SW_HOLE_P` (hole pitch), `SW_STUD_D`, `SW_STUD_OUT`, `SW_BACK_RIB`. Feather pegs: `F_PEG_D`, `F_PEG_OUT`.
* Feather: run `python3 scripts/feather_data.py --usb-overhang <mm>` for older boards (the dock USB-C position
  follows the Feather's receptacle; the fit check asserts it still matches the dock).
* LED tunnels: `LED_TUN`, `RESET_TUBE`.

## Checks (`case/build_case.sh` → `case/case_fit_report.txt`)
* t141u: the battery frame + glued holder moved along Z onto the front shell with all components set in, and the back
  shell moved onto the frame, are clear; screws (heads + 1.6 mm root) clear of all three parts; holder 0.40 mm above
  the floor pocket; corner bosses 1.07 mm from the Feather board edge (top bosses 0.26 mm under the FM board).
* All three printed parts watertight, one body each; **0 interferences** between them and the ghost parts (holder,
  Feather + parts, FM module + jack + header, wheel, switch in both positions); assembly path (front shell lowered
  straight down past the Feather's USB-C, the wheel and the FM module) clear. t122u: switch plate slid sideways onto
  the studs clear of the front shell; the staked switch (with 1.0 mm heads) clear of the deck ribs as the shells close.
* **LED / RESET line of sight:** straight rays from the CHG, red, NeoPixel and RESET positions out through the front
  face: all clear.
* Dock interface: 35.90 W × 33.86 T, USB-C centred, 6.62 / 1.00 → **MATCH**. Dock insertion and LED visibility in
  the dock are checked with the real STLs in `../charging_dock/case/dock_fit_report.txt`.

## Known risks and limits
* Nothing has been printed or built. Fit is CAD-only, from datasheet dimensions and Victor's FM-module description.
* **Longer than the single-board radio** (98.71 vs 89.75 mm): the wheel sits between the Feather and the FM module
  because the FM module's component heights are unknown. Same thickness and dock pocket; 4 mm wider body (the
  single-board case has a dock collar to match).
* The light tunnels assume the Feather's LED positions from Adafruit's Eagle file; LED brightness through 1.6 mm
  tunnels is untested.
* FM module (t122u, all **assumed**, please measure): jack barrel Ø6.35 and 1.0 mm past the board edge; components on
  the jack side ≤ 5.5 mm tall; nothing within the Ø6 deck posts / Ø5.5 front standoffs around the holes; header and
  jack pins cut to ≤ 1.2 mm on the flat side. Hole sizes are CAD sizes; check them on a printed part (holes print small).
* Switch (assumed from the SS-12F16 drawing): M2 plate holes 15 mm apart. The Ø1.4 studs are thin; print the front
  shell with ≥ 3 perimeters and melt them gently.
* JST battery plug: 4.5 mm between the Feather edge and the wall on that side; check that your plug and its wires fit.
* Charging is slow: 200 mA (the Feather's charger), about 18 h for 3500 mAh. Off-state drain about 0.4 mA through the
  Feather's EN pull-up.
* Battery wires on the BAT / GND pads instead of the JST plug: get the polarity right, there is no keyed connector.
* The wheel has no RC debounce or ESD diode; the firmware debounces it.
* Battery change (t141u): undo the 4 screws, lift the back shell off; the cell comes out of the holder on the frame
  (the holder opens toward the floor). The frame can stay in place. Needs a long, slim screwdriver (heads ~20 mm deep).
* t141u (assumed, verify): the FM module has no parts within 0.92 mm of its two jack-end corners on the component side
  (the top corner bosses reach under it there); the frame's peg-tip holes and the 2.4 / 1.7 mm screw holes print to
  size; 4.8 mm of M2 self-tapping thread in a printed boss holds the sandwich (do not over-tighten).

Licence: case and scripts are released into the public domain under CC0 1.0, like the rest of OpenALD (see `../LICENSE`). The Adafruit Feather RP2040 Eagle file in `ref/` (and the mechanical data parsed from it) is CC BY-SA (Adafruit).
