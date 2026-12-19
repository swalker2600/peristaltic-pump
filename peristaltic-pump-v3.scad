// =====================================================================
//  N-Channel Peristaltic Pump  -  RADIAL CAM OCCLUSION  (rev 14)
//  10 mm OD tubing, 8 mm shaft in two 608s
//  Flanges clamp the shaft with split two-part hubs (as in gearboxMaker)
//  Both ends: identical flush pillow blocks, 2x M6 down into body
//  Shaft extends past one end to couple to an external gearbox
//  Remove 4 screws -> rotor + bearings lift straight up
//  Units: mm
// =====================================================================

// Self-contained: no external libraries needed.

/* [Render selection] */
part = "assembly"; // [assembly, body, pillow, cam_l, cam_r, flange, cap, collar, wrench, print_plate]
lift_preview   = 0;     // assembly: raise lift-out unit (e.g. 80)
cam_preview    = -1;     // assembly: -1 = show the occlusion setting; else cam angle, 0 (rollers in) to cam_sweep (fully out)

/* [Tubing] */
tube_od        = 10;
tube_id        = 7;
tube_wall      = (tube_od-tube_id)/2;
occlusion      = 1.2;   // 0 = tube loose (gap = tube OD), 1 = just closed (gap = 2 walls), 1.2 = walls squeezed 20%

/* [Channels] */
n_ch           = 4;
fl_t           = 2;
washer_t       = 1.4;
roller_play    = 0.4;

/* [Rotor] */
n_rollers      = 3;
brg608_od      = 22;
brg608_w       = 7;
axle_d         = 8;
axle_clr       = 0.244; // 8 mm rod fits an 8.244 hole (test print)
flange_extra_d = 8;
shaft_d        = 8;
bore_clr       = 0.244; // added to shaft_d for the bore (8.244 fits, test print)
shaft_flat     = 0;     // 0 = round bore; else D shaft, flat to opposite side (e.g. 7)

/* [Split clamp hub] */
// Hub on each flange is split lengthwise: one half is part of the flange,
// the other is a loose cap pulled onto the shaft by 2x M3x8 socket head
// screws + nuts (one each side of the shaft), as in gearboxMaker.
hub_r          = 11.4;  // hub outer radius
hub_split      = 0.6;   // gap between fixed half and cap (clamping travel)
screw_x        = 7.0;   // screw axis distance from shaft axis
screw_hole_d   = 3.4;   // M3 clearance
head_d         = 5.5;   // M3 socket head
head_h         = 3.0;
cbore_d        = 5.9;   // head counterbore
nut_af         = 5.5;   // M3 nut across flats
nut_clr        = 0.2;   // extra width on nut pockets
seat_y         = 2.8;   // split plane to head / nut seats
hub_min_wall   = 0.7;   // min wall around the counterbore along the hub

/* [Radial occlusion cam] */
pcd_min        = 25;    // rollers retracted: tube loose, rollers just touch it (loading)
pcd_max        = 33;    // rollers fully extended: sets the most occlusion the cams can reach
cam_t          = 5;
cam_sweep      = 60;    // degrees of cam rotation for full travel
cam_margin     = 4;
lock_r         = 22;    // radius of the M3 cam lock screws (heads must clear the pillow block boss)
lock_ang       = -1;    // lock screw angle from a roller, deg; -1 = auto (best clearance from the axle slots)

/* [Cam grip + wrench] */
cam_teeth      = 40;    // notches round the cam rim, for the wrench
notch_d        = 4;     // notch diameter (centred on the rim)
wrench_arc     = 70;    // how much of the rim the wrench grips, deg
wrench_t       = 8;     // wrench thickness (pegs are cam_t - 0.5 tall)
wrench_len     = 90;    // handle length past the rim

/* [Axle collars] */
// Printed collars hold the plain 8 mm rod axles in place, one outside each cam.
// Each has two radial 2.8 mm holes, 90 deg apart, for M3 x 6 socket head screws.
collar_d       = 18;    // collar OD
collar_w       = 9;     // collar width
collar_bore    = axle_d + axle_clr;   // bore for the 8 mm rod
collar_scr_d   = 2.8;   // M3 screw hole (screw taps its own thread)
collar_head_d  = 5.5;   // M3 socket head diameter
collar_head_h  = 3;     // M3 socket head height (sticks out past the collar)
collar_gap     = 1;     // running gap between collar and end wall

/* [Housing] */
end_t          = 10;
side_wall      = 2.4;
base_t         = 6;
groove_clr     = 1.5;
hub_end_gap    = 2;
side_extra     = 7;     // body top (and pillow block top) above shaft centre
lip_round      = 4;     // radius on track top edge (tube side)
brg_fit        = 0.224; // added to brg608_od for the 608 pockets (22.224 fits, test print)
brg_wall       = 4.8;     // wall around 608 in pillow block boss

/* [Pillow blocks (x2, both ends)] */
pb_below       = 16;    // base bottom below shaft centre (sets shaft height)
pb_scr_y       = 24;    // M6 screws at +/- this
pb_edge        = 7;     // block margin past screws
pb_clr         = 0.2;   // pocket clearance each side (Y)
m6_clear       = 6.6;   // M6 clearance in pillow blocks
m6_head_d      = 11;
m6_body_d      = 5.0;   // M6 holes through body: 5.0 = tap drill, 6.6 = clearance for nuts below


/* [Mounting holes] */
tap_d          = 4.2;   // M5 tap drill
tap_depth      = 23;    // 20 mm full thread + tap lead
hole_inset     = 8;     // hole centre from outer edges

/* [Drive shaft] */
shaft_ext      = 30;    // shaft past the drive end, for the gearbox coupling


$fn = 96;

// ------------------------- derived values ---------------------------
stack_w    = 2*brg608_w;
ch_w       = stack_w + 2*washer_t + roller_play;
roller_d   = brg608_od;
roll_out_r = pcd_max + roller_d/2;
fl_r       = roll_out_r + flange_extra_d/2;
track_r    = pcd_min + roller_d/2 + tube_od;     // full tube OD of gap at pcd_min
groove_r   = fl_r + groove_clr;
pitch      = fl_t + ch_w;
rotor_len  = (n_ch+1)*fl_t + n_ch*ch_w;
nut_room   = collar_w + collar_gap;          // axle end room outside each cam
left_clear = cam_t + nut_room;
right_clear= max(ch_w, cam_t + nut_room) + hub_end_gap;
inner_len  = left_clear + rotor_len + right_clear;
L          = inner_len + 2*end_t;
rot_x0     = -inner_len/2 + left_clear;
H          = base_t + groove_r;
body_w     = 2*(groove_r + side_wall);
wall_top   = H + side_extra;
tube_rc    = track_r - tube_od/2;

cam_r_min  = pcd_max + (axle_d + axle_clr)/2 + cam_margin;   // smallest cam that covers the slots
cam_r      = fl_r;     // cams match the flanges so their rims stand above the body
// Lock slots: the clearance from a lock slot (top end at angle a0, sweeping
// back cam_sweep deg) to the axle slots, sampled every 2 deg.
slot_rad   = (axle_d + axle_clr)/2;
function lock_clear(a0) = min([for (j=[0:n_rollers-1], p=[0:2:cam_sweep], q=[0:2:cam_sweep])
    let(t1 = a0 - p + j*360/n_rollers, r2 = pcd_min + (pcd_max - pcd_min)/cam_sweep*q)
    norm([lock_r*cos(t1) - r2*cos(-q), lock_r*sin(t1) - r2*sin(-q)])]);
// distance from a lock screw at angle a to the nearest axle, rollers in or out
function lock_axle_at(a) = min([for (j=[0,1], r=[pcd_min, pcd_max])
    norm([lock_r*cos(a) - r*cos(j*360/n_rollers), lock_r*sin(a) - r*sin(j*360/n_rollers)])]);
// auto angle: best of the worst margin, to the axle slots and to the collars
// (collar screw heads included)
lock_need_slot   = slot_rad + 1.7 + 1;
lock_need_collar = collar_d/2 + collar_head_h + 5.5/2 + 0.5;
lock_cands = [for (a=[0:1:360/n_rollers])
    [min(lock_clear(a) - lock_need_slot, lock_axle_at(a) - lock_need_collar), a]];
lock_best  = max([for (c=lock_cands) c[0]]);
lock_a0    = lock_ang >= 0 ? lock_ang
           : [for (c=lock_cands) if (c[0] == lock_best) c[1]][0];
cam_k      = (pcd_max - pcd_min)/cam_sweep;
function roller_gap(pcd) = track_r - roller_d/2 - pcd;   // roller to track
// occlusion -> roller gap: 0..1 closes the tube from loose to just shut,
// above 1 squeezes the two walls (1.2 = 20%)
function gap_for(occ)     = occ <= 1 ? tube_od - occ*(tube_od - 2*tube_wall)
                                     : 2*tube_wall*(2 - occ);
function pcd_for(occ)     = track_r - roller_d/2 - gap_for(occ);
occ_max    = 2 - roller_gap(pcd_max)/(2*tube_wall);   // most occlusion the cams reach (> 1)
pcd_set    = pcd_for(occlusion);
cam_angle  = (pcd_set - pcd_min)/cam_k;
view_ang   = cam_preview < 0 ? cam_angle : min(cam_preview, cam_sweep);  // assembly view
view_pcd   = pcd_min + cam_k*view_ang;

end_r_pb   = brg608_od/2 + brg_wall;

pb_hw      = pb_scr_y + pb_edge;
pb_h       = pb_below + side_extra;        // cube top flush with body top
ledge_z    = H - pb_below;

hole_x0    = L/2 - hole_inset;
hole_y0    = body_w/2 - hole_inset;


bore_d     = shaft_d + bore_clr;
hub_h      = ch_w;                          // hub runs across the channel to the next flange
// one screw row, centred on the part of the hub that cam_r does not cover
screw_z    = cam_t + (hub_h - cam_t)/2;     // from flange top face
hardware_r = norm([screw_x + head_d/2, seat_y + head_h]);
// screw heads face the gap between two rollers so a hex key can reach them
hub_ang    = 90 + 180/n_rollers;

function fl_x(i) = rot_x0 + i*pitch;
function ch_x(j) = fl_x(j) + fl_t + ch_w/2;

// ------------------------- checks -----------------------------------
assert(2*pcd_min*sin(180/n_rollers) > roller_d + 1, "Rollers collide");
assert(hub_r < pcd_min - roller_d/2 - 1, "Hub hits rollers");
assert(hardware_r <= hub_r, "Hub screw heads stick out past hub_r");
assert(hub_split > 0 && hub_split < 2*seat_y, "Invalid hub_split");
assert(screw_z - cbore_d/2 >= cam_t + hub_min_wall, "Hub screw hidden under cam_r");
assert(screw_z + cbore_d/2 <= hub_h - hub_min_wall, "Hub screw too close to next flange");
// Hex key path to the hub screws, with the cams turned fully out (pcd_max) so
// the rollers are as far from the shaft as they go. 2.5 mm key for M3.
assert(pcd_max*sin(180/n_rollers) - screw_x - 2.5/2 > roller_d/2 + 0.5,
       "Rollers block hex key access to hub screws, even with the cams fully out");
assert(shaft_flat == 0 || (shaft_flat > shaft_d/2 && shaft_flat < shaft_d),
       "shaft_flat must be between half the shaft diameter and the diameter");
assert(occlusion >= 0, "occlusion must be 0 or more");
assert(pcd_set >= pcd_min && pcd_set <= pcd_max, "Occlusion setting outside cam range");
assert(occ_max >= 1, "pcd_max too small: rollers cannot close the tube");
assert(roller_gap(pcd_max) > 0.5, "pcd_max too big: rollers nearly touch the track");
assert(lock_clear(lock_a0) > lock_need_slot,
       "Lock slots hit the axle slots or sit too near the collars: try another lock_r, or a bigger pcd_min");
assert(lock_r - 5.5/2 > end_r_pb + 0.5,
       "Cam lock screw heads hide behind the pillow block boss: raise lock_r");
assert(lock_r - 1.7 > hub_r + 0.5, "Lock slot inside hub");
// axle collars (outside each cam)
assert(2*pcd_min*sin(180/n_rollers) > collar_d + 1, "Axle collars hit each other");
assert(pcd_min - collar_d/2 > hub_r + 0.5, "Axle collars hit the last flange hub");
lock_axle  = lock_axle_at(lock_a0);
assert(lock_axle > collar_d/2 + 5.5/2 + 0.5, "Axle collars hit cam lock screw heads");
assert(pcd_max + collar_d/2 < track_r - 1, "Axle collars rub U-track");
assert(collar_scr_d + 2 < collar_w, "Collar too narrow for its screw holes");
assert((collar_d - collar_bore)/2 >= 3, "Collar wall too thin to hold M3 screws");
// collar screw heads can point any way as the axle turns: check the worst case
collar_reach = collar_d/2 + collar_head_h;          // head top from axle centre
assert(norm([pcd_max + collar_reach, collar_head_d/2]) < track_r - 0.5,
       "Collar screw heads hit the U-track: lower pcd_max or use grub screws");
assert(pcd_min - collar_reach > hub_r + 0.5, "Collar screw heads hit the last flange hub");
assert(lock_axle > collar_reach + 5.5/2 + 0.5, "Collar screw heads hit cam lock screw heads");
assert(cam_r >= cam_r_min, "Cams too small to cover the axle slots");
assert(cam_r < groove_r - 1, "Cams rub their body grooves");
assert(notch_d/2 < cam_r - (pcd_max + slot_rad) - 2, "Cam notches cut into the axle slots");
assert(lip_round <= side_extra, "Edge round bigger than straight wall above H");
assert(tap_depth < wall_top - 3, "Tapped hole breaks through top");
// pillow blocks
assert(pb_scr_y - m6_head_d/2 > end_r_pb + 0.5, "M6 heads hit bearing boss");
assert(pb_below > brg608_od/2 + 3, "Pillow base too close to bearing");
assert(end_r_pb > side_extra, "Pillow boss doesn't rise above body");
assert(pb_hw + pb_clr < body_w/2 - 4, "Pillow pocket too wide for body");
assert(pb_scr_y + m6_body_d/2 + 3 < hole_y0 - tap_d/2, "Pillow M6 holes hit corner M5 holes");

echo(str("Shaft height ", H, ", body ", L, " x ", body_w, " x ", wall_top));
echo(str("Roller gap to track: ", roller_gap(pcd_min), " mm retracted (tube OD ", tube_od,
         "), ", roller_gap(pcd_max), " mm fully out = ", round(occ_max*100), "% occlusion max"));
echo(str("Occlusion ", occlusion*100, "%: roller PCD ", pcd_set, ", gap ", roller_gap(pcd_set),
         ", turn cams ", cam_angle, " deg (", cam_k*10, " mm per 10 deg tick)"));
echo(str("Pillow blocks (x2): base ", end_t, " x ", 2*pb_hw, " x ", pb_h,
         ", boss d=", 2*end_r_pb, ", ledge z=", ledge_z,
         ", M6 at y=+/-", pb_scr_y,
         ", through-bolt length ", ceil(pb_h + ledge_z), " + nut"));
echo(str("Drive shaft (approx): ", ceil(L + 10 + shaft_ext),
         ",  axles 8 mm rod x ", ceil(rotor_len + 2*cam_t + 2*collar_w),
         " + ", 2*n_rollers, " printed collars ", collar_d, " x ", collar_w,
         " with ", 4*n_rollers, "x M3 x 6 socket head screws"));
echo(str("Cam lock screws at r=", lock_r, ", ", lock_a0, " deg from a roller, ",
         lock_clear(lock_a0) - slot_rad - 1.7, " mm clear of the axle slots, heads ",
         lock_r - 5.5/2 - end_r_pb, " mm clear of the pillow boss"));
echo(str("Split hubs: ", n_ch + 1, " caps, ", 2*(n_ch + 1), "x M3x8 socket head + nut",
         ", screws ", screw_z, " mm above flange face"));



// ------------------------- helpers ----------------------------------
// Chamfered cylinder (from the author's ebox-ears-lid library).
// tc / bc = top / bottom chamfer; r1/r2 or d1/d2 give a taper.
module ccyl(
    h,
    r      = undef,
    r1     = undef,
    r2     = undef,
    d      = undef,
    d1     = undef,
    d2     = undef,
    tc     = 0,
    bc     = 0,
    center = true
) {
    has_r = !is_undef(r);
    has_d = !is_undef(d);

    has_r1 = !is_undef(r1);
    has_r2 = !is_undef(r2);
    has_d1 = !is_undef(d1);
    has_d2 = !is_undef(d2);

    assert(
        !(has_r && has_d),
        "Provide r or d, but not both."
    );

    assert(
        !(has_r1 && has_d1),
        "Provide r1 or d1, but not both."
    );

    assert(
        !(has_r2 && has_d2),
        "Provide r2 or d2, but not both."
    );

    assert(h > 0, "h must be greater than zero.");
    //assert(tc >= 0 && bc >= 0, "tc and bc must be nonnegative.");
    assert(tc <= h && bc <= h, "tc and bc must not exceed h.");

    let (
        base_r = has_d ? d / 2 : r,

        end_r1 = has_d1
            ? d1 / 2
            : has_r1
                ? r1
                : base_r,

        end_r2 = has_d2
            ? d2 / 2
            : has_r2
                ? r2
                : base_r,

        // A primary radius is needed only when an end radius is omitted.
        needs_base_r = (!has_r1 && !has_d1) ||
                       (!has_r2 && !has_d2)
    ) {
        assert(
            !needs_base_r || (!is_undef(base_r) && base_r > 0),
            "Provide r or d when r1/d1 or r2/d2 is omitted."
        );

        assert(
            end_r1 > 0 && end_r2 > 0,
            "All resulting radii must be greater than zero."
        );

        assert(
            bc <= end_r1,
            "bc must not be greater than r1."
        );

        assert(
            tc <= end_r2,
            "tc must not be greater than r2."
        );

        points = [
            [end_r1 - bc, 0],
            [end_r1,       bc],
            [end_r2,       h - tc],
            [end_r2 - tc,  h],
            [0,            h],
            [0,            0]
        ];

        translate(center ? [0, 0, -h / 2] : [0, 0, 0])
            rotate_extrude()
                polygon(points);
    }
}

module hole_x(d, h) { rotate([0,90,0]) cylinder(d=d, h=h, center=true); }
module u_cut(r, len) {
    rotate([0,90,0]) cylinder(r=r, h=len, center=true);
    translate([-len/2, -r, 0]) cube([len, 2*r, 3*H]);
}
module edge_round(r, len) {
    difference() {
        translate([-len/2, -0.01, -r]) cube([len, r + 0.01, r + 0.01]);
        translate([0, r, -r]) hole_x(2*r, len + 2);
    }
}
module axle_positions(r=pcd_min) {
    for (a=[0:360/n_rollers:359]) rotate(a) translate([r,0,0]) children();
}

// creates a chamfered cube
module bar(dims, taper=1, center=false) {
    w = dims[0]; d = dims[1]; h = dims[2];
    translate([0,0,(!center) ? h/2 : 0])
        hull() {
            cube([w-taper, d-taper, h], center=true);
            cube([w, d-taper, h-taper], center=true);
            cube([w-taper, d, h-taper], center=true);
        }
}
module radial_slot(h) {
    for (a=[0:360/n_rollers:359]) rotate(a) hull()
        for (r=[pcd_min, pcd_max]) translate([r,0,0])
            cylinder(d=axle_d+axle_clr, h=h, $fn=32);
}
module spiral_slot(h) {
    st = 5;
    for (a=[0:360/n_rollers:359], p=[0:st:cam_sweep-st]) hull()
        for (q=[p, p+st]) rotate(a - q) translate([pcd_min + cam_k*q, 0, 0])
            cylinder(d=axle_d+axle_clr, h=h, $fn=32);
}
module lock_arc_slot(h) {
    st = 5;
    for (a=[lock_a0:360/n_rollers:359+lock_a0], p=[0:st:cam_sweep-st]) hull()
        for (q=[p, p+st]) rotate(a - q) translate([lock_r,0,0])
            cylinder(d=3.4, h=h, $fn=24);
}

// ------------------------- SPLIT HUB ------------------------------
// Shaft bore from z=0 to h. flat=0: round; else D with the flat facing +Y.
module shaft_bore(h, flat=0) {
    difference() {
        cylinder(d=bore_d, h=h);
        if (flat > 0)
            translate([-bore_d, flat - shaft_d/2 + bore_clr/2, -1]) cube([2*bore_d, bore_d, h + 2]);
    }
}

// Built from z=0 to hub_h, split on the XZ plane.
// side=-1: fixed half (screw heads, part of the flange). side=1: loose cap (nuts).
module hub_half(side) {
    difference() {
        cylinder(r=hub_r, h=hub_h);
        // keep only the requested half, leaving the clamping gap
        translate([-hub_r - 1, side > 0 ? -hub_r - 1 : -hub_split/2, -1])
            cube([2*hub_r + 2, hub_r + 1 + hub_split/2, hub_h + 2]);
        // shaft bore (a D flat faces the cap, so the cap clamps onto it)
        translate([0,0,-1]) shaft_bore(hub_h + 2, shaft_flat);
        for (x=[-screw_x, screw_x]) translate([x, 0, screw_z]) {
            rotate([90,0,0]) cylinder(d=screw_hole_d, h=2*hub_r + 2, center=true, $fn=24);
            if (side > 0)   // hex nut pocket, opens upward when printed split face down
                translate([0, seat_y, 0]) rotate([-90,0,0])
                    cylinder(d=(nut_af + nut_clr)/cos(30), h=hub_r, $fn=6);
            else            // head counterbore
                translate([0, -seat_y, 0]) rotate([90,0,0])
                    cylinder(d=cbore_d, h=hub_r, $fn=32);
        }
    }
}

// ------------------------- FLANGE (x n_ch+1) -----------------------
module flange() {
    difference() {
        cylinder(r=fl_r, h=fl_t);
        translate([0,0,-1]) rotate(hub_ang) shaft_bore(fl_t + 2, shaft_flat);
        translate([0,0,-1]) radial_slot(fl_t + 2);
        for (a=[lock_a0:360/n_rollers:359+lock_a0]) rotate(a)
            translate([lock_r,0,-1]) cylinder(d=2.6, h=fl_t+2, $fn=24);
        translate([0,0,-0.01]) cylinder(d1=shaft_d+1, d2=bore_d, h=0.5);
    }
    translate([0,0,fl_t]) rotate(hub_ang) hub_half(-1);
}

// Loose hub cap in place on a flange (assembly view)
module flange_cap() { translate([0,0,fl_t]) rotate(hub_ang) hub_half(1); }

// Loose hub cap, split face on the bed
module cap_print() { translate([0,0,-hub_split/2]) rotate([90,0,0]) hub_half(1); }

// ------------------------- CAM DISCS (L + R, not interchangeable) ---
// Tick marks go on the face that points away from the rotor when
// assembled: +Z for cam_r, -Z for cam_l.
module cam_disc(bore, ticks_top=true) {
    difference() {
        ccyl(d=2*cam_r, h=cam_t, tc=1, bc=1, center=false);
        translate([0,0,-1]) cylinder(d=bore, h=cam_t+2);
        translate([0,0,-1]) spiral_slot(cam_t+2);
        translate([0,0,-1]) lock_arc_slot(cam_t+2);
        for (q=[0:10:cam_sweep]) rotate(-q)
            translate([cam_r-notch_d/2-6, -0.4, ticks_top ? cam_t-0.6 : -0.4]) cube([5, 0.8, 1]);
        // grip notches round the rim, for the wrench
        for (i=[0:cam_teeth-1]) rotate(i*360/cam_teeth)
            translate([cam_r,0,-1]) cylinder(d=notch_d, h=cam_t+2, $fn=24);
    }
}
module cam_l() { cam_disc(shaft_d + bore_clr, ticks_top=false); }  // sits on shaft
module cam_l_print() { translate([0,0,cam_t]) rotate([180,0,0]) cam_l(); }  // ticks up
module cam_r() { cam_disc(2*hub_r + 0.4); }        // over last flange hub + cap

// ------------------------- CAM WRENCH (print two) -----------------
// Hooks over the top of a cam rim from above; pegs drop into the rim
// notches. Push the handle sideways to turn the cam. Printed flat, pegs up.
module wrench() {
    tooth = 360/cam_teeth;
    n_peg = floor(wrench_arc/tooth);
    peg_h = cam_t - 0.5;
    ro    = cam_r + 7;           // band outer radius
    translate([0, -cam_r, 0]) {
        // band hugging the rim
        intersection() {
            difference() {
                cylinder(r=ro, h=wrench_t, $fn=192);
                translate([0,0,-1]) cylinder(r=cam_r + 0.4, h=wrench_t + 2, $fn=192);
            }
            rotate(90 - n_peg*tooth/2 - tooth/2)
                rotate_extrude(angle=(n_peg + 1)*tooth, $fn=192) square([ro + 1, wrench_t]);
        }
        // pegs that sit in the notches
        for (k=[0:n_peg-1]) rotate(90 - (n_peg - 1)*tooth/2 + k*tooth)
            translate([cam_r, 0, 0]) cylinder(d=notch_d - 0.4, h=wrench_t + peg_h, $fn=24);
        // handle, straight out from the rim
        hull() {
            translate([-8, ro - 3, 0]) cube([16, 1, wrench_t]);
            translate([0, cam_r + wrench_len, 0]) cylinder(d=14, h=wrench_t);
        }
    }
}

// ------------------------- PILLOW BLOCK (x2) ------------------------
// Frame: x=0 body outer end face, block extends to -x (into end wall),
// shaft on X axis at z=0. Cube base flush with body top + round boss
// around the bearing. Base sits on ledge, M6 screws straight down.
module pillow_block() {
    difference() {
        union() {
            translate([-end_t/2, 0, -pb_below]) bar([end_t, 2*pb_hw, pb_h], taper=1);
            translate([-end_t/2, 0, 0]) hole_x(2*end_r_pb, end_t);
        }
        // 608 pocket from outer face, 1 mm shoulder inside
        translate([-brg608_w/2 + 0.01, 0, 0]) hole_x(brg608_od + brg_fit, brg608_w + 0.02);
        translate([0.5, 0, 0]) hole_x(brg608_od + 1, 1.2);
        hole_x(shaft_d + 2, 3*end_t);
        // M6 clearance, heads sit on top of base
        for (s=[-1,1]) translate([-end_t/2, s*pb_scr_y, -pb_below - 1])
            cylinder(d=m6_clear, h=pb_h + 2, $fn=32);
    }
}


module pillow_print() {   // inner face on bed, bearing pocket facing up
    translate([0,0,end_t]) rotate([0,-90,0]) pillow_block();
}

// ------------------------- BODY -------------------------------------
module body() {
    difference() {
        bar([L, body_w, wall_top], taper=2);
        // U-track + rounded top edges
        translate([0,0,H]) u_cut(track_r, inner_len);
        for (s=[-1,1])
            translate([0, s*track_r, wall_top]) mirror([0, s<0 ? 1 : 0, 0])
                edge_round(lip_round, inner_len + 0.02);
        // flange grooves
        for (i=[0:n_ch])
            translate([fl_x(i) + fl_t/2, 0, H]) u_cut(groove_r, fl_t + 2.5);
        // cam grooves (cams are flange-sized)
        for (x=[fl_x(0) - cam_t/2, fl_x(n_ch) + fl_t + cam_t/2])
            translate([x, 0, H]) u_cut(groove_r, cam_t + 2.5);
        // both ends: pillow block pocket down to ledge
        for (sx=[-1,1]) mirror([sx < 0 ? 1 : 0, 0, 0])
            translate([L/2 - end_t, -(pb_hw + pb_clr), ledge_z])
                cube([end_t + 1, 2*(pb_hw + pb_clr), 3*H]);
        // M6 holes, ledge straight through to bottom, chamfer underneath
        for (sx=[-1,1], s=[-1,1])
            translate([sx*(L/2 - end_t/2), s*pb_scr_y, -0.01]) {
                cylinder(d=m6_body_d, h=ledge_z + 0.02, $fn=32);
                cylinder(d1=m6_body_d + 1, d2=m6_body_d, h=0.5, $fn=32);
            }
        // M5 blind tapped holes from below, 4 corners
        for (sx=[-1,1], sy=[-1,1])
            translate([sx*hole_x0, sy*hole_y0, -0.01]) {
                cylinder(d=tap_d, h=tap_depth, $fn=32);
                cylinder(d1=tap_d+1, d2=tap_d, h=0.5, $fn=32);
            }
    }
}


// ------------------------- ASSEMBLY ---------------------------------
module bearing_608() {
    color("silver") difference() {
        cylinder(d=22, h=7);
        translate([0,0,-1]) cylinder(d=8, h=9);
    }
}
module washer8() {
    color("lightgray") difference() {
        cylinder(d=16, h=washer_t);
        translate([0,0,-1]) cylinder(d=8.4, h=washer_t+2);
    }
}
// ------------------------- AXLE COLLAR (x2 per axle) ---------------
// Printed flat. Two radial M3 screw holes, 90 deg apart, at mid width.
module collar() {
    difference() {
        cylinder(d=collar_d, h=collar_w);
        translate([0,0,-1]) cylinder(d=collar_bore, h=collar_w + 2);
        
        // screw holes
        for (a=[0, 90]) rotate(a) translate([0,0,collar_w/2])
            rotate([0,90,0]) cylinder(d=collar_scr_d, h=collar_d, $fn=24);
    
        // mock socket cap screw heads
     %  for (a=[0, 90]) rotate(a) translate([collar_w,0,collar_w/2])
            rotate([0,90,0]) cylinder(d=5.5, h=3,$fn=24);
            
        for (z=[0, collar_w]) translate([0,0,z])   // bore chamfers
            cylinder(d1=collar_bore + (z ? -0.01 : 1), d2=collar_bore + (z ? 1 : -0.01), h=0.5, center=true);
    }
}
module collar8() { color("darkgray") collar(); }
module rotor_assembly() {
    translate([0,0,H]) rotate([0,90,0]) {
        for (i=[0:n_ch])
            translate([0,0,fl_x(i)]) {
                color(i%2 ? "gold" : "orange") flange();
                color("purple") flange_cap();
            }
        color("lime") {
            translate([0,0,fl_x(0) - cam_t]) rotate(view_ang) cam_l();
            translate([0,0,fl_x(n_ch) + fl_t]) rotate(view_ang) cam_r();
        }
        for (j=[0:n_ch-1]) {
            z0 = fl_x(j) + fl_t + roller_play/2;
            axle_positions(view_pcd) translate([0,0,z0]) {
                washer8();
                for (k=[0:1]) translate([0,0,washer_t + k*brg608_w]) bearing_608();
                translate([0,0,washer_t + stack_w]) washer8();
            }
        }
        axle_positions(view_pcd) color("gray")
            translate([0,0,rot_x0 - cam_t - collar_w])
                cylinder(d=axle_d, h=rotor_len + 2*cam_t + 2*collar_w);
        // shaft collars on the axle ends, outside each cam
        axle_positions(view_pcd)
            for (z=[rot_x0 - cam_t - collar_w, rot_x0 + rotor_len + cam_t])
                translate([0,0,z]) collar8();
    }
}
module tubes() {
    for (j=[0:n_ch-1]) color("deepskyblue", 0.5) translate([ch_x(j),0,H]) {
        rotate([0,90,0]) rotate([0,0,-90])
            rotate_extrude(angle=180) translate([tube_rc,0]) circle(d=tube_od);
        for (s=[-1,1]) translate([0, s*tube_rc, 0]) cylinder(d=tube_od, h=fl_r + 25);
    }
}

// Everything that lifts out as one unit
module lift_out(lift=0) {
    translate([0,0,lift]) {
        rotor_assembly();
        // same pillow block at both ends
        for (sx=[-1,1]) translate([sx*L/2, 0, H]) mirror([sx < 0 ? 1 : 0, 0, 0]) {
            color("tomato") pillow_block();
            translate([-brg608_w/2, 0, 0])
                rotate([0,90,0]) translate([0,0,-brg608_w/2]) bearing_608();
        }
        // drive shaft, extended past the +X end for the gearbox
        color("dimgray") translate([0,0,H]) rotate([0,90,0])
            translate([0,0,-L/2 - 10]) cylinder(d=shaft_d, h=L + 10 + shaft_ext);
    }
}

module assembly() {
    color("steelblue") body();
    tubes();
    lift_out(lift_preview);
}
module print_plate() {
    body();
    sp = 2*fl_r + 6;
    for (i=[0:n_ch]) translate([-L/2 + fl_r + i*sp, -body_w/2 - fl_r - 10, 0]) flange();
    for (i=[0:n_ch]) translate([-L/2 + fl_r + i*sp, -body_w/2 - 2*fl_r - 30, 0]) cap_print();
    translate([L/2 + cam_r + 10, 0, 0]) cam_l_print();
    translate([L/2 + 3*cam_r + 20, 0, 0]) cam_r();
    for (k=[0:1]) translate([L/2 + 20 + k*60, body_w/2 + 60, 0]) pillow_print();
    for (k=[0:2*n_rollers-1]) translate([L/2 + 20 + k*(collar_d + 4), body_w/2 + 110, 0]) collar();
    for (k=[0:1]) translate([L/2 + 20 + k*70, body_w/2 + 150, 0]) wrench();
}

// ------------------------- render -----------------------------------
if      (part=="assembly")    assembly();
else if (part=="body")        body();
else if (part=="pillow")      pillow_print();
else if (part=="cam_l")       cam_l_print();
else if (part=="cam_r")       cam_r();
else if (part=="flange")      flange();
else if (part=="cap")         cap_print();
else if (part=="collar")      collar();
else if (part=="wrench")      wrench();
else if (part=="print_plate") print_plate();
