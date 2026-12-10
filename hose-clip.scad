// =====================================================================
//  Hose clip for the N-channel peristaltic pump
//  A flat plate that holds the inlet hoses on one side and the outlet
//  hoses on the other, at the same spacing as the pump, so the hoses
//  don't wander while the pump runs.
//  Each hose snaps sideways into a C-shaped hole on the plate edge.
//  Print flat, no supports.  Units: mm
// =====================================================================

/* [Hoses] */
tube_od      = 10;     // hose outside diameter
n_tubes      = 8;      // hoses per side (= pump n_ch)
grip_d       = 10;     // C-hole diameter. Printed holes come out ~0.24 small
                       // (8.244 hole fits an 8 mm rod), so 10 gives a light
                       // squeeze on a 10 mm hose. 10.25 = slip fit, 9.6 = tight.
mouth_w      = 7.5;    // C opening width: the hose squeezes through this
lead_in      = 1.5;    // chamfer on each side of the opening

/* [Plate] */
plate_t      = 6;      // plate thickness (= grip length along the hose)
ring_wall    = 2.4;    // wall around each hole (thinner = easier snap)
end_margin   = 3;      // plate past the outer rings at each end
window       = true;   // cut a window in the middle to save plastic
window_frame = 8;      // plate left around the window
corner_r     = 3;      // outside corner radius
fillet_r     = 1;      // inside corner radius

/* [Preview] */
show_hoses   = false;  // ghost hoses in the preview (not rendered)

/* [Pump geometry -- keep in sync with peristaltic-pump-v3.scad] */
// Hose spacing along the pump (channel pitch) = fl_t + ch_w
fl_t         = 4;
brg608_w     = 7;
washer_t     = 1.4;
roller_play  = 0.4;
// Inlet/outlet hoses run up both sides of the track at +/- tube_rc
pcd_min      = 25;
roller_d     = 22;

$fn = 96;

// ------------------------- derived values ---------------------------
ch_w     = 2*brg608_w + 2*washer_t + roller_play;
pitch    = fl_t + ch_w;                      // hose spacing along a row
track_r  = pcd_min + roller_d/2 + tube_od;
tube_rc  = track_r - tube_od/2;              // row distance from pump centre
row_y    = tube_rc;                          // rows at +/- row_y
ring_r   = grip_d/2 + ring_wall;
span     = (n_tubes - 1)*pitch;
plate_x  = span/2 + ring_r + end_margin;     // half length of the plate

function hole_x(i) = -span/2 + i*pitch;

assert(mouth_w < grip_d, "mouth_w must be smaller than grip_d or the hose falls out");
assert(pitch > 2*ring_r + 1, "Rings overlap: reduce ring_wall or grip_d");
assert(2*row_y - 2*ring_r > 2*window_frame || !window, "Plate too narrow for a window");

echo(str("Hose clip: ", 2*plate_x, " x ", 2*(row_y + ring_r), " x ", plate_t,
         " mm, hoses every ", pitch, " mm, rows ", 2*row_y, " mm apart"));

// --------------------------- 2D outline -----------------------------
module mouth(s) {
    // opening from the hole centre out through the ring, with a lead-in
    translate([-mouth_w/2, 0]) square([mouth_w, ring_r + 1]);
    hull() {
        translate([-mouth_w/2, ring_r - lead_in]) square([mouth_w, 0.01]);
        translate([-mouth_w/2 - lead_in, ring_r + 0.01]) square([mouth_w + 2*lead_in, 1]);
    }
}

module outline() {
    difference() {
        // round the outside corners, then fillet the inside ones
        offset(r=-fillet_r) offset(delta=fillet_r)
        offset(r=corner_r) offset(delta=-corner_r)
        union() {
            translate([-plate_x, -row_y]) square([2*plate_x, 2*row_y]);
            for (s=[-1,1], i=[0:n_tubes-1])
                translate([hole_x(i), s*row_y]) circle(r=ring_r);
        }
        for (s=[-1,1], i=[0:n_tubes-1])
            translate([hole_x(i), s*row_y]) {
                circle(d=grip_d);
                rotate(s > 0 ? 0 : 180) mouth();
            }
        if (window) {
            wy = row_y - ring_r - window_frame;
            wx = plate_x - window_frame;
            offset(r=corner_r) offset(delta=-corner_r)
                translate([-wx, -wy]) square([2*wx, 2*wy]);
        }
    }
}

// ----------------------------- part ---------------------------------
module hose_clip() {
    linear_extrude(plate_t) outline();
}

hose_clip();

if (show_hoses)
    for (s=[-1,1], i=[0:n_tubes-1])
        %translate([hole_x(i), s*row_y, -30]) cylinder(d=tube_od, h=plate_t + 60);
