// =====================================================================
//  4-Channel Peristaltic Pump  -  ADJUSTABLE OCCLUSION  (rev 7)
//  10 mm OD tubing, 8 mm steel shaft in two 608 bearings
//  Units: mm
// =====================================================================

// Self-contained: no external libraries needed.

/* [Render selection] */
part = "clip"; // [assembly, body, carrier, clip, flange, knob, motor_mount, print]

/* [Tubing] */
tube_od        = 10;
tube_wall      = 1.6;
occlusion      = 0.80;

/* [Channels] */
n_ch           = 4;
fl_t           = 4;
washer_t       = 1;
roller_play    = 0.4;

/* [Rotor] */
n_rollers      = 2;
brg608_od      = 22;
brg608_w       = 7;
axle_d         = 8;
axle_clr       = 0.2;   // roller axle hole clearance in flange
roller_pcd_r   = 25;
flange_extra_d = 8;
hub_d          = 24;
shaft_d        = 8;
bore_clr       = 0.3;
set_d          = 2.8;
n_set          = 2;

/* [Adjustment] */
tr_down        = 3;
tr_up          = 3;
car_w          = 30;
car_below      = 20;
car_pl_t       = 6;
cover_margin   = 3;
edge_margin    = 3;
screw_margin   = 4;
plate_rc       = 5;
slide_clr      = 0.3;
adj_len        = 40;
adj_screw_d    = 6.5;
adj_nut_af     = 10.2;
adj_nut_t      = 5.4;
adj_head_af    = 10.2;
adj_head_h     = 4.2;
knob_h         = 10;
lock_d         = 4.4;
lock_head_d    = 7.5;
lock_head_clr  = 1.5;

/* [Tube clip] */
clip_t         = 3;
clip_rib_w     = 3;
clip_rib_h     = 6;     // hangs below plate
clip_rib_gap   = 1;     // gap to end walls
clip_side_gap  = 2;
clip_grip      = 0.9;
clip_inset     = 0.3;

/* [Housing] */
end_t          = 12;
side_wall      = 8;
base_t         = 6;
ear_w          = 10;
groove_clr     = 1.5;
left_clear     = 8;
hub_end_gap    = 2;
clr            = 0.05;

/* [Motor] */
motor_d        = 64;
motor_clr      = 0.6;
mount_wall     = 4.8;
mount_len      = 60;
motor_boss_d   = 24;
motor_bolt_r   = 20;
motor_bolt_n   = 4;
motor_bolt_d   = 5.5;
lip_w          = 6;
lip_t          = 4;
lip_screw_d    = 3.4;
lip_head_d     = 6.5;
rib_w          = 8;
win_end_m      = 3;
screw_ang      = 45;

$fn = 96;

// ------------------------- library helpers ------------------------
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

// ------------------------- derived values ---------------------------
stack_w    = 2*brg608_w;
ch_w       = stack_w + 2*washer_t + roller_play;
roller_d   = brg608_od;
roll_out_r = roller_pcd_r + roller_d/2;
fl_r       = roll_out_r + flange_extra_d/2;
track_r    = roll_out_r + 2*tube_wall;
groove_r   = fl_r + groove_clr + tr_down;
pitch      = fl_t + ch_w;
rotor_len  = (n_ch+1)*fl_t + n_ch*ch_w;
right_clear= ch_w + hub_end_gap;
inner_len  = left_clear + rotor_len + right_clear;
L          = inner_len + 2*end_t;
rot_x0     = -inner_len/2 + left_clear;
H          = base_t + groove_r;
body_w     = 2*(groove_r + side_wall);
base_w     = body_w + 2*ear_w;
zb         = H + fl_r + tr_up + 2;
top_z      = zb + 12;
slot_w     = car_w + 2*slide_clr;
adj_x      = L/2 - end_t/2;
tube_rc    = track_r - tube_od/2;

knob_min_z = top_z + clip_t + 0.5;
head_uz    = knob_min_z + knob_h - adj_head_h;
car_above  = head_uz - adj_len - (H - tr_down);
car_h      = car_below + car_above;
car_off    = (car_above - car_below)/2;
slot_bot   = H - car_below - tr_down - 0.5;
slot_top   = H + car_above + tr_up + 0.5;
nut_z      = slot_top + 4;

mount_id   = motor_d + motor_clr;
mount_od   = mount_id + 2*mount_wall;
lip_screw_r= mount_id/2 - lip_w/2;
ls_xy      = lip_screw_r*sin(45);
lock_y     = mount_od/2 + lock_head_d/2 + lock_head_clr;

plate_hw = max(slot_w/2 + cover_margin,
               lock_y + lock_d/2 + edge_margin,
               ls_xy + screw_margin);
plate_hh = max(car_h/2 + tr_up + tr_down + 0.5 + cover_margin,
               ls_xy + screw_margin + abs(car_off),
               tr_down + abs(car_off) + lock_d/2 + edge_margin);

win_z0     = mount_wall + win_end_m;
win_z1     = mount_len - lip_w - lip_t - win_end_m;
win_len    = win_z1 - win_z0;
rib_ang    = (rib_w / (mount_id/2)) * 180/PI;
win_w      = 2*(mount_id/2)*sin(45 - rib_ang/2);

clip_hw    = track_r - clip_side_gap;
notch_d    = clip_grip*tube_od;
notch_y    = clip_hw - clip_inset*tube_od;

preview_drop = min(tr_down, 2*tube_wall*(1-occlusion));
Hc         = H - preview_drop;

function fl_x(i) = rot_x0 + i*pitch;
function ch_x(j) = fl_x(j) + fl_t + ch_w/2;

assert(2*roller_pcd_r*sin(180/n_rollers) > roller_d + 1, "Rollers collide");
assert(hub_d/2 < roller_pcd_r - roller_d/2 - 1, "Hub hits rollers");
assert(roll_out_r < fl_r, "Rollers stick out past flange");
assert(car_above > brg608_od/2 + 5, "Carrier too short above bearing");
assert(top_z - (nut_z + adj_nut_t) > 8, "Not enough bridge above nut");
assert(H - tr_down + car_off - plate_hh > 0, "Carrier plate hits table");
assert(H - tr_down - mount_od/2 > 0, "Motor mount hits table");
assert(motor_bolt_r - motor_bolt_d/2 > motor_boss_d/2 + 1, "Motor bolts hit boss hole");
assert(lock_y + 4 < body_w/2, "Lock screws too close to body edge");
assert(plate_hw < body_w/2 + 0.01, "Carrier plate wider than body");
assert(notch_y + notch_d/2 > clip_hw, "Notch must break the edge (C shape)");
assert(top_z - clip_rib_h > H + tr_up + fl_r + 2, "Clip rib hits rotor");
assert(win_len > 5, "No room for windows");

echo(str("Shaft height ", H, ", body ", L, " x ", base_w, " x ", top_z));
echo(str("Carrier tongue ", car_w, " x ", car_h, ", plate ", 2*plate_hw, " x ", 2*plate_hh, ", lock y=+/-", lock_y));
echo(str("Motor mount OD ", mount_od, ", windows ", win_w, " x ", win_len));
echo(str("Clip notch mouth ", 2*sqrt(pow(notch_d/2,2) - pow(clip_hw-notch_y,2)),
         ", rib-to-flange gap ", top_z - clip_rib_h - (H + tr_up + fl_r)));
echo(str("For ", occlusion*100, "% occlusion lower carriers ", 2*tube_wall*(1-occlusion), " mm"));
echo(str("Shaft length (min): ", ceil(L + 2*car_pl_t + 25), ",  axles M8 x ", ceil(rotor_len + 10)));

// ------------------------- helpers ----------------------------------
module hole_x(d, h) { rotate([0,90,0]) cylinder(d=d, h=h, center=true); }
module u_cut(r, len) {
    rotate([0,90,0]) cylinder(r=r, h=len, center=true);
    translate([-len/2, -r, 0]) cube([len, 2*r, top_z*2]);
}
module axle_positions() {
    for (a=[0:360/n_rollers:359]) rotate(a) translate([roller_pcd_r,0,0]) children();
}
module rrect_x(hw, hh, rc, t) {
    hull() for (y=[-hw+rc, hw-rc], z=[-hh+rc, hh-rc])
        translate([0,y,z]) rotate([0,90,0]) cylinder(r=rc, h=t, $fn=32);
}
module stadium_y(w, h, depth) {
    d = min(w, h);
    hull() for (o=[-1,1])
        translate(w > h ? [o*(w-d)/2, 0, 0] : [0, 0, o*(h-d)/2])
            rotate([90,0,0]) cylinder(d=d, h=depth, center=true);
}

// ------------------------- FLANGE (x5) ------------------------------
module flange() {
    difference() {
        union() {
            cylinder(r=fl_r, h=fl_t);
            cylinder(d=hub_d, h=fl_t + ch_w);
        }
        translate([0,0,-1]) cylinder(d=shaft_d + bore_clr, h=fl_t + ch_w + 2);
        axle_positions() translate([0,0,-1]) cylinder(d=axle_d + axle_clr, h=fl_t+2);
        for (a=[0:360/n_set:359]) rotate(a+180/n_set)
            translate([0,0,fl_t + ch_w/2]) rotate([0,90,0]) cylinder(d=set_d, h=hub_d, $fn=24);
        translate([0,0,-0.01]) cylinder(d1=shaft_d+1, d2=shaft_d+bore_clr, h=0.5);
    }
}

// ------------------------- U-FRAME BODY -----------------------------
module body() {
    difference() {
        union() { 
                bar([L, body_w, top_z],taper=5);
            
          //  translate([-L/2, -base_w/2, 0]) cube([L, base_w, base_t]);
            bar([L, base_w, base_t],taper=3);
            
        }
        translate([0,0,H]) u_cut(track_r, inner_len);
        for (i=[0:n_ch])
            translate([fl_x(i) + fl_t/2, 0, H]) u_cut(groove_r, fl_t + 1.5);
        for (s=[-1,1]) {
            translate([s*adj_x, 0, (slot_bot+slot_top)/2])
                cube([end_t+2, slot_w, slot_top-slot_bot], center=true);
            translate([s*adj_x, 0, slot_top-1]) cylinder(d=adj_screw_d, h=top_z);
            translate([s*adj_x, 0, nut_z]) hull() {
                cylinder(d=adj_nut_af/cos(30), h=adj_nut_t, $fn=6);
                translate([s*end_t, 0, 0]) cylinder(d=adj_nut_af/cos(30), h=adj_nut_t, $fn=6);
            }
            for (y=[-lock_y, lock_y]) translate([s*(L/2 - 7), y, H]) hole_x(3.3, 16);
            for (y=[-12,12]) translate([s*adj_x, y, top_z - 10]) cylinder(d=2.6, h=11);
        }
        for (sx=[-1,1], sy=[-1,1])
            translate([sx*(L/2-8), sy*(body_w/2+ear_w/2), -1]) cylinder(d=4.5, h=base_t+2);
    }
}

// ------------------------- BEARING CARRIER (x2) ---------------------
module carrier() {
    difference() {
        union() {
            translate([0, -car_w/2, car_off - car_h/2]) cube([end_t, car_w, car_h]);
            translate([end_t, 0, car_off]) rrect_x(plate_hw, plate_hh, plate_rc, car_pl_t);
        }
        translate([-0.01,0,0]) rotate([0,90,0]) cylinder(d=brg608_od + 2*clr, h=brg608_w);
        hole_x(12, 60);
        for (y=[-lock_y, lock_y]) hull()
            for (z=[-tr_up, tr_down]) translate([end_t-1, y, z])
                rotate([0,90,0]) cylinder(d=lock_d, h=car_pl_t+2, $fn=32);
        for (a=[screw_ang:90:359+screw_ang]) rotate([a,0,0]) translate([end_t + 1, 0, lip_screw_r])
            rotate([0,90,0]) cylinder(d=2.6, h=car_pl_t, $fn=24);
    }
}

// ------------------------- KNOB (M6 head) ---------------------------
module knob() {
    difference() {
        ccyl(d=26, h=knob_h,tc=2,bc=2,center=false);
            
        for (a=[0:30:359]) rotate(a) translate([13,0,0]) 
            cylinder(d=3, h=knob_h, $fn=16);
        
        translate([0,0,-1]) cylinder(d=adj_screw_d, h=knob_h+2);
        translate([0,0,knob_h-adj_head_h]) cylinder(d=adj_head_af/cos(30), h=adj_head_h+1, $fn=6);
    }
}

// ------------------------- TUBE CLIP --------------------------------
// Assembly position: plate on top of body, rib hanging down inside.
module clip() {
    difference() {
        union() {
            //translate([-inner_len/2, -clip_hw, top_z]) cube([inner_len, 2*clip_hw, clip_t]);
            translate([0,0,top_z])
                bar([inner_len, 2*clip_hw, clip_t]);
            
            for (s=[-1,1])
                translate([s*adj_x,0, top_z]) bar([end_t, 36, clip_t]);
            
            //translate([s*adj_x - end_t/2, -18, top_z]) cube([end_t, 36, clip_t]);
            // underside rib, stops short of the end walls
            translate([-inner_len/2 + clip_rib_gap, -clip_rib_w/2, top_z - clip_rib_h])
                cube([inner_len - 2*clip_rib_gap, clip_rib_w, clip_rib_h + 0.01]);
        }
        for (j=[0:n_ch-1], s=[-1,1])
            translate([ch_x(j), s*notch_y, top_z-1]) {
                cylinder(d=notch_d, h=clip_t+2);
                translate([0,0,clip_t]) cylinder(d1=notch_d, d2=notch_d+2, h=1.01);  // top lead-in
            }
        for (s=[-1,1]) {
            translate([s*adj_x, 0, top_z-1]) cylinder(d=7.5, h=clip_t+2);
            for (y=[-12,12]) translate([s*adj_x, y, top_z-1]) {
                cylinder(d=3.4, h=10);
                translate([0,0,clip_t-1.4]) cylinder(d1=3.4, d2=6.5, h=2.41);
            }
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
module rotor_assembly() {
    translate([0,0,Hc]) rotate([0,90,0]) {
        for (i=[0:n_ch])
            color(i%2 ? "gold" : "orange") translate([0,0,fl_x(i)]) flange();
        for (j=[0:n_ch-1]) {
            z0 = fl_x(j) + fl_t + roller_play/2;
            axle_positions() translate([0,0,z0]) {
                washer8();
                for (k=[0:1]) translate([0,0,washer_t + k*brg608_w]) bearing_608();
                translate([0,0,washer_t + stack_w]) washer8();
            }
        }
        axle_positions() color("gray")
            translate([0,0,rot_x0-5]) cylinder(d=axle_d, h=rotor_len+10);
    }
}
module tubes() {
    for (j=[0:n_ch-1]) color("deepskyblue", 0.5) translate([ch_x(j),0,H]) {
        rotate([0,90,0]) rotate_extrude(angle=180) translate([tube_rc,0]) circle(d=tube_od);
        for (s=[-1,1]) translate([0, s*tube_rc, 0]) cylinder(d=notch_d, h=top_z-H+25);
    }
}
module assembly() {
    color("steelblue") body();
//    color("lightgreen") clip();
    rotor_assembly();
    tubes();
    for (s=[-1,1]) translate([s*(L/2 - end_t), 0, Hc]) mirror([s<0?1:0,0,0]) {
        color("tomato") carrier();
        rotate([0,90,0]) bearing_608();
    }
    tip_z = Hc + car_above;
    for (s=[-1,1]) translate([s*adj_x, 0, 0]) {
        color("gray") translate([0,0,tip_z]) cylinder(d=6, h=adj_len);
        color("crimson") translate([0,0,tip_z + adj_len - (knob_h - adj_head_h)]) knob();
    }
    for (s=[-1,1], y=[-lock_y, lock_y])
        color("black") translate([s*(L/2 + car_pl_t), y, H]) rotate([0, s*90, 0]) {
            cylinder(d=lock_head_d, h=4);
            translate([0,0,-12]) cylinder(d=4, h=12);
        }
    color("dimgray") translate([0,0,Hc]) rotate([0,90,0])
        translate([0,0,-L/2-car_pl_t-2]) cylinder(d=shaft_d, h=L + 2*car_pl_t + 27);
    mx = L/2 + car_pl_t + mount_len;
    color("plum") translate([mx, 0, Hc]) rotate([0,-90,0]) motor_mount();
    color("#333") translate([mx, 0, Hc]) rotate([0,90,0]) cylinder(d=motor_d, h=80);
}
module clip_print() {   // plate on bed, rib up
    translate([0,0,top_z+clip_t]) rotate([180,0,0]) clip();
}
module print_plate() {
    body();
    translate([0, base_w/2 + 20 + clip_hw, 0]) clip_print();
    sp = 2*fl_r + 6;
    for (i=[0:n_ch]) translate([-L/2 + fl_r + i*sp, -base_w/2 - fl_r - 10, 0]) flange();
    for (i=[0:1]) translate([L/2 + plate_hh + 10 + i*(2*plate_hh+8), 0, end_t + car_pl_t])
        rotate([0,90,0]) translate([0,0,-car_off]) carrier();
    for (i=[0:1]) translate([L/2 + 30 + i*32, plate_hw + 25, 0]) knob();
    translate([L/2 + mount_od/2 + 200, 0, 0]) motor_mount();
}

// ------------------------- render -----------------------------------
if      (part=="assembly")    assembly();
else if (part=="body")        body();
else if (part=="carrier")     translate([0,0,end_t+car_pl_t]) rotate([0,90,0]) translate([0,0,-car_off]) carrier();
else if (part=="clip")        clip_print();
else if (part=="flange")      flange();
else if (part=="knob")        knob();
else if (part=="print") print_plate();

else if (part=="motor_mount") motor_mount();

// ------------------------- ROUND MOTOR MOUNT ------------------------
// z=0 motor face (PRINT THIS END DOWN), z=mount_len carrier face.
module motor_mount() {
    lip_z0 = mount_len - lip_t - lip_w;
    difference() {
        union() {
            difference() {
                cylinder(d=mount_od, h=mount_len);
                translate([0,0,-1]) cylinder(d=mount_id, h=mount_len+2);
            }
            cylinder(d=mount_od, h=mount_wall);
            difference() {
                translate([0,0,lip_z0]) cylinder(d=mount_id+0.02, h=lip_w+lip_t);
                translate([0,0,lip_z0-0.01])
                    cylinder(d1=mount_id, d2=mount_id-2*lip_w, h=lip_w+0.01);
                cylinder(d=mount_id-2*lip_w, h=mount_len*3, center=true);
            }
        }
        translate([0,0,-1]) cylinder(d=motor_boss_d, h=mount_wall+2);
        for (i=[0:motor_bolt_n-1]) rotate(i*360/motor_bolt_n + screw_ang)
            translate([motor_bolt_r,0,-1]) cylinder(d=motor_bolt_d, h=mount_wall+2, $fn=32);
        for (a=[screw_ang:90:359+screw_ang]) rotate(a) translate([lip_screw_r,0,0]) {
            translate([0,0,lip_z0-1]) cylinder(d=lip_screw_d, h=lip_w+lip_t+2, $fn=24);
            translate([0,0,lip_z0-1]) cylinder(d=lip_head_d, h=lip_w+1, $fn=32);
        }
        for (a=[screw_ang:90:359+screw_ang]) rotate(a - 90)
            translate([0, mount_od/2, (win_z0+win_z1)/2])
                stadium_y(win_w, win_len, 2*(mount_od/2 - mount_id/2*cos(45)) + 4);
    }
}

