# peristaltic-pump

A configurable, 3D-printable, multi-channel peristaltic pump in OpenSCAD.
One rotor drives several tubes side by side, and a pair of cam discs sets
how hard the rollers squeeze the tubing.

> **Status:** work in progress. Preview every part in OpenSCAD and check the
> fits on your printer before a full build.

## Files

| File | Description |
|---|---|
| `peristaltic-pump-v3.scad` | Current design. Self-contained, no libraries needed. |
| `hose-clip.scad` | Snap-in clip that holds the inlet and outlet hoses at the pump's spacing so they don't move while it runs. |
| `peristaltic-pump-v1.scad` | Older 4-channel version with an adjustable carrier for occlusion, kept for reference. Also self-contained. |

## Requirements

- [OpenSCAD](https://openscad.org/)

## Usage

Open `peristaltic-pump-v3.scad`, set `part`, render and export.

| `part` | Output |
|---|---|
| `"assembly"` | Preview of the whole pump (`lift_preview` raises the rotor out of the body) |
| `"body"` | Main body with the U-shaped tube tracks |
| `"pillow"` | Pillow block (print two) |
| `"cam_l"`, `"cam_r"` | Left and right occlusion cam discs (not interchangeable) |
| `"flange"` | Rotor flange with the fixed half of its clamp hub |
| `"cap"` | Loose half of a clamp hub |
| `"collar"` | Axle collar (print six) |
| `"wrench"` | Cam wrench (print two) |
| `"print_plate"` | Printable parts laid out together |

Every setting has a comment label in the file and appears in the OpenSCAD
Customizer. The console lists the body size, shaft height, cam angle for the
chosen occlusion, shaft and axle lengths, and hub screw count for your settings.

## Hose clip

`hose-clip.scad` makes a flat plate with a row of C-shaped holes along each
long edge: one row for the inlet hoses, one for the outlet hoses. Hoses snap
in sideways. The hole spacing comes from the same settings as the pump
(`fl_t`, `brg608_w`, `washer_t`, `roller_play`, `pcd_min`), so copy any
changes to those across, and set `n_tubes` to your `n_ch`. `grip_d` sets how
tight the hoses are held. Print flat with no supports.

## Design

- **Channels:** 8 by default (`n_ch`), for 10 mm OD tubing with a 1.5 mm wall.
- **Rotor:** a stack of flanges on an 8 mm shaft, with 3 rollers per channel.
  Each roller is a pair of 608 bearings on a plain 8 mm rod axle, held in
  place by a printed collar outside each cam, locked with two M3
  socket head screws.
- **Radial cam occlusion:** the axles ride in radial slots in the flanges and
  spiral slots in the two cam discs. Turning the cams moves all rollers in or
  out together, from a loose tube for loading to past full occlusion.
  `occlusion = 0` leaves the tube loose, 1 just closes it, and 1.2 (the
  default) squeezes the walls 20%.
  Tick marks on the cams are 10 degrees apart (about 1.3 mm of roller travel
  each with the default settings). M3 screws
  in arc slots lock the cams in place; turn a screw to the top and it sits
  clear above the pillow block for the hex key. The cams are the same size
  as the flanges and stand above the body in their own grooves, with notches
  round the rim. To adjust, loosen the locks, hook a printed wrench over the
  top of each cam and turn both the same number of ticks.
- **Split clamp hubs:** each flange grips the shaft with a two-part hub, split
  lengthwise and pulled together by one M3 x 8 screw and nut on each side of
  the shaft. The screw heads face the gaps between rollers so a hex key can
  reach them; turn the cams fully out first to give the key the most room.
  This hub design comes from [gearboxMaker](https://github.com/swalker2600/gearboxMaker).
- **Pillow blocks:** identical blocks on both ends hold the shaft in 608
  bearings, sit flush with the top of the body and fasten down with two M6
  screws each. Remove those four screws and the rotor and its bearings lift
  straight out.
- **Drive:** the shaft extends 40 mm past one end (`shaft_ext`) to couple to an
  external gearbox.
- **Mounting:** four M5 blind tapped holes in the underside of the body.

## Hardware for the default settings

| Item | Quantity |
|---|---|
| 608 bearings (rollers) | 48 |
| 608 bearings (pillow blocks) | 2 |
| 8 mm drive shaft, about 282 mm | 1 |
| 8 mm rod axles, about 202 mm | 3 |
| M3 x 6 socket head screws (printed axle collars) | 12 |
| M8 washers, 1.4 mm (between roller bearings and flanges) | 48 |
| M3 x 8 socket head screws and nuts (clamp hubs) | 18 each |
| M3 screws (cam locks) | 6 |
| M6 screws (pillow blocks) | 4 |
| M5 screws (mounting) | 4 |
| 10 mm OD silicone tubing | 8 lengths |

Lengths depend on your settings: check the OpenSCAD console.

## License

[GNU General Public License v3.0](LICENSE)
