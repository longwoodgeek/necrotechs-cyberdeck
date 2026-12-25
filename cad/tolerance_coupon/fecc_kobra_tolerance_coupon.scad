// =============================================================================
// FECC CyberDeck — Anycubic Kobra Tolerance & Fit Test Coupon (v1.0)
// =============================================================================
// Purpose:
//   Fast (~18-25 min, ~18 g filament, zero supports) calibration coupon to dial
//   in exact FDM tolerances on Gerry's Anycubic Kobra BEFORE printing the FECC
//   Inner Core Sled and swappable cosplay armor plates.
//
// Tests included on ONE flat print bed:
//   1. Caliper dimensional check : 110.0 mm (X) x 64.0 mm (Y) x 6.0 mm (Z)
//   2. M2.5 Pi 5 / X1203 holes   : 2.6, 2.7, 2.8, 2.9 mm (through-holes)
//   3. M3 armor clearance holes  : 3.2, 3.3, 3.4, 3.5 mm (through-holes)
//   4. M3 heat-set insert bores  : 4.0, 4.2, 4.4, 4.6 mm (5.2 mm deep + relief)
//   5. M3 captive hex nut traps  : 5.5, 5.7, 5.9 mm across-flats (2.8 mm deep)
//   6. Swappable armor dovetails : 0.15, 0.25, 0.35 mm per-side clearance
//      + matching separate Male Dovetail Test Tongue on the same bed
//   7. Cosplay microSD slot test : 13.0 mm x 2.8 mm edge window (bridging + fit)
//
// Recommended Slicer Settings (Anycubic Kobra, 0.4 mm nozzle):
//   - Layer height : 0.20 mm
//   - Walls / Perimeters : 3 (1.2 mm)
//   - Top / Bottom layers : 4 / 4
//   - Infill : 20% Gyroid or Grid
//   - Supports : NONE (all overhangs are >= 60 deg from horizontal)
//   - Brim : None needed on clean PEI (or 3 mm outer skirt)
// =============================================================================

// Select what to render / export:
//   "plate"  -> Base coupon + male dovetail tongue side-by-side (recommended)
//   "base"   -> Base coupon only
//   "slider" -> Male dovetail test tongue only
part = "plate"; // ["plate", "base", "slider"]

// Curve resolution (48 = super smooth holes; text uses $fn=12 for fast CGAL render)
$fn = 48;

// --- Base Plate Dimensions (also serve as X/Y/Z caliper references) ---
plate_x = 110.0;
plate_y = 64.0;
plate_z = 6.0;
corner_r = 2.0;

// --- Text Engraving Settings (debossed so calipers sit flat on top face) ---
text_depth = 0.40; // 2 layers at 0.20 mm layer height
font_name  = "Liberation Sans:style=Bold";

// --- Fastener Test Arrays ---
m25_holes      = [2.6, 2.7, 2.8, 2.9]; // Pi 5 / NVMe / X1203 M2.5 standoffs
m3_clr_holes   = [3.2, 3.3, 3.4, 3.5]; // Swappable cosplay armor M3 bolts
m3_ins_bores   = [4.0, 4.2, 4.4, 4.6]; // M3 brass heat-set inserts
m3_ins_labels  = ["4.0", "4.2", "4.4", "4.6"];
m3_nut_flats   = [5.5, 5.7, 5.9];      // M3 captive hex nut traps (across-flats)

hole_x_start  = 25.0;
hole_x_pitch  = 13.0;
nut_x_pitch   = 15.0;

row_y_m25     = 47.5;
row_y_m3_clr  = 34.5;
row_y_m3_ins  = 21.5;
row_y_m3_nut  = 8.5;

// --- Dovetail Geometry (60 deg walls = self-supporting, zero supports) ---
dt_angle          = 60.0;              // Degrees from horizontal
dt_male_base_w    = 11.0;              // Male dovetail wide base width (mm)
dt_male_h         = 3.70;              // Male dovetail height (mm)
dt_female_h       = 4.00;              // Female channel height (0.30 mm Z clearance)
dt_female_floor_z = plate_z - dt_female_h; // 2.0 mm solid floor beneath groove
dt_slot_len       = 21.0;              // Engagement length along X
dt_clearances     = [0.15, 0.25, 0.35];// Per-side perpendicular clearances (mm)
dt_slot_ys        = [48.0, 31.0, 14.0];// Center Y positions of the 3 slots
dt_labels         = [".15", ".25", ".35"];

// --- External Cosplay microSD Slot Test (front edge Y = 0) ---
usd_x_center  = 74.0;
usd_width     = 13.0; // Standard microSD is 11.0 mm wide
usd_height    = 2.8;  // Standard microSD is 1.0 mm thick + fingertip clearance
usd_depth     = 7.0;
usd_z_bottom  = 1.2;  // Leaves 1.2 mm solid floor and 2.0 mm roof (1.2 mm above top scoop)

// =============================================================================
// Helper Modules
// =============================================================================

module rounded_plate(w, d, h, r) {
    linear_extrude(height = h)
        offset(r = r)
            offset(r = -r)
                square([w, d]);
}

module label_2d(str, x, y, sz = 2.7, halign = "center", valign = "center") {
    translate([x, y])
        text(str, size = sz, font = font_name, halign = halign, valign = valign, $fn = 8);
}

// Through-hole with subtle 0.3 mm top/bottom chamfers to eliminate elephant's foot
module chamfered_through_hole(d, h = plate_z, ch = 0.3) {
    union() {
        translate([0, 0, -0.1])
            cylinder(d = d, h = h + 0.2);
        // Bottom anti-elephant-foot chamfer
        translate([0, 0, -0.05])
            cylinder(d1 = d + 2 * ch, d2 = d, h = ch + 0.05);
        // Top lead-in chamfer
        translate([0, 0, h - ch])
            cylinder(d1 = d, d2 = d + 2 * ch, h = ch + 0.05);
    }
}

// Heat-set insert bore: 5.2 mm deep from top + 0.5 mm lead-in + 3.2 mm relief
module heatset_bore(d, h = plate_z, depth = 5.2, lead = 0.5, relief_d = 3.2) {
    union() {
        // Screw / molten-plastic relief through-hole
        translate([0, 0, -0.1])
            cylinder(d = relief_d, h = h + 0.2);
        // Main knurled insert bore from top surface
        translate([0, 0, h - depth])
            cylinder(d = d, h = depth + 0.1);
        // 45-deg self-centering lead-in chamfer at top
        translate([0, 0, h - lead])
            cylinder(d1 = d, d2 = d + 2 * lead, h = lead + 0.05);
    }
}

// Captive M3 hex nut pocket (flat-to-flat = across_flats) + 3.4 mm bolt hole
module hex_nut_trap(across_flats, pocket_depth = 2.8, bolt_d = 3.4, h = plate_z) {
    hex_r = across_flats / (2 * cos(30));
    union() {
        translate([0, 0, -0.1])
            cylinder(d = bolt_d, h = h + 0.2);
        translate([0, 0, h - pocket_depth])
            cylinder(r = hex_r, h = pocket_depth + 0.1, $fn = 6);
    }
}

// 2D Trapezoid cross-section for dovetail (wide at bottom z=0, narrow at top z=h)
// Centered on x=0 in 2D (mapped to Y-Z plane when extruded along X)
module dovetail_2d(base_w, h, angle_deg, extra_per_side = 0.0, bottom_chamfer = 0.0) {
    // Horizontal expansion for a perpendicular clearance on an angled wall
    horiz_offset = extra_per_side / sin(angle_deg);
    bw = base_w + 2 * horiz_offset;
    dx = h / tan(angle_deg);
    tw = bw - 2 * dx;

    if (bottom_chamfer > 0) {
        // Male tongue with 0.35 mm bottom chamfer so Kobra bed squish won't bind
        c = bottom_chamfer;
        polygon(points = [
            [-(bw/2 - c), 0],
            [ (bw/2 - c), 0],
            [  bw/2,      c],
            [  tw/2,      h],
            [ -tw/2,      h],
            [ -bw/2,      c]
        ]);
    } else {
        polygon(points = [
            [-bw/2, 0],
            [ bw/2, 0],
            [ tw/2, h],
            [-tw/2, h]
        ]);
    }
}

// Female dovetail groove cut inward from X = plate_x to X = plate_x - dt_slot_len
module female_dovetail_cut(clearance) {
    // Extend +0.5 mm above plate_z and +1.0 mm past plate_x for clean boolean cut
    extra_top = 0.5;
    cut_h = dt_female_h + extra_top;
    // Keep wall slope continuous through the +0.5 mm top extension
    // Base width at z = dt_female_floor_z is shifted outward by clearance/sin(angle)
    translate([plate_x - dt_slot_len, 0, dt_female_floor_z])
        rotate([90, 0, 90])
            linear_extrude(height = dt_slot_len + 1.0)
                dovetail_2d(
                    base_w         = dt_male_base_w,
                    h              = cut_h,
                    angle_deg      = dt_angle,
                    extra_per_side = clearance,
                    bottom_chamfer = 0.0
                );
}

// =============================================================================
// Primary Printable Assemblies
// =============================================================================

module all_labels_2d() {
    label_2d("FECC KOBRA CAL v1  [110x64x6]", 4.5, 59.0, sz = 3.3, halign = "left");

    label_2d("M2.5", 4.5, row_y_m25, sz = 2.8, halign = "left");
    for (i = [0 : len(m25_holes) - 1])
        label_2d(str(m25_holes[i]), hole_x_start + i * hole_x_pitch, row_y_m25 - 5.2, sz = 2.5);

    label_2d("M3 CLR", 4.5, row_y_m3_clr, sz = 2.6, halign = "left");
    for (i = [0 : len(m3_clr_holes) - 1])
        label_2d(str(m3_clr_holes[i]), hole_x_start + i * hole_x_pitch, row_y_m3_clr - 5.4, sz = 2.5);

    label_2d("M3 INS", 4.5, row_y_m3_ins, sz = 2.6, halign = "left");
    for (i = [0 : len(m3_ins_bores) - 1])
        label_2d(m3_ins_labels[i], hole_x_start + i * hole_x_pitch, row_y_m3_ins - 5.8, sz = 2.5);

    label_2d("M3 NUT", 4.5, row_y_m3_nut, sz = 2.6, halign = "left");
    for (i = [0 : len(m3_nut_flats) - 1])
        label_2d(str(m3_nut_flats[i]), hole_x_start + i * nut_x_pitch, row_y_m3_nut - 5.6, sz = 2.4);

    label_2d("uSD", usd_x_center, 9.6, sz = 2.5);

    label_2d("DT", 82.0, 56.5, sz = 2.7);
    for (i = [0 : len(dt_clearances) - 1])
        label_2d(dt_labels[i], 82.0, dt_slot_ys[i], sz = 2.7);
}

module base_coupon() {
    difference() {
        rounded_plate(plate_x, plate_y, plate_z, corner_r);

        // Single-pass extruded debossed labels (10x faster in OpenSCAD CGAL)
        translate([0, 0, plate_z - text_depth])
            linear_extrude(height = text_depth + 0.2)
                all_labels_2d();

        // --- Row 1: M2.5 Pi 5 / X1203 Holes ---
        for (i = [0 : len(m25_holes) - 1])
            translate([hole_x_start + i * hole_x_pitch, row_y_m25, 0])
                chamfered_through_hole(m25_holes[i]);

        // --- Row 2: M3 Armor Clearance Holes ---
        for (i = [0 : len(m3_clr_holes) - 1])
            translate([hole_x_start + i * hole_x_pitch, row_y_m3_clr, 0])
                chamfered_through_hole(m3_clr_holes[i]);

        // --- Row 3: M3 Heat-Set Insert Bores ---
        for (i = [0 : len(m3_ins_bores) - 1])
            translate([hole_x_start + i * hole_x_pitch, row_y_m3_ins, 0])
                heatset_bore(m3_ins_bores[i]);

        // --- Row 4: M3 Captive Hex Nut Traps ---
        for (i = [0 : len(m3_nut_flats) - 1])
            translate([hole_x_start + i * nut_x_pitch, row_y_m3_nut, 0])
                hex_nut_trap(m3_nut_flats[i]);

        // --- External Cosplay microSD Slot Test (bottom edge Y = 0) ---
        translate([usd_x_center - usd_width/2, -0.5, usd_z_bottom])
            cube([usd_width, usd_depth + 0.5, usd_height]);
        // Shallow 0.8 mm fingernail scoop on top front edge (keeps solid 1.2 mm bridge roof)
        translate([usd_x_center, 0, plate_z - 0.8])
            cylinder(d = 6.0, h = 1.0);

        // --- Right Edge: 3 Female Sliding Dovetail Channels ---
        for (i = [0 : len(dt_clearances) - 1])
            translate([0, dt_slot_ys[i], 0])
                female_dovetail_cut(dt_clearances[i]);
    }
}

module male_dovetail_slider() {
    tongue_len = 20.0;
    grip_len   = 15.0;
    grip_w     = 14.0;
    grip_h     = 4.8;

    difference() {
        union() {
            // Sliding male dovetail tongue pointing LEFT (-X) straight toward the slots
            translate([-tongue_len, 0, 0])
                rotate([90, 0, 90])
                    linear_extrude(height = tongue_len + 1.0)
                        dovetail_2d(
                            base_w         = dt_male_base_w,
                            h              = dt_male_h,
                            angle_deg      = dt_angle,
                            extra_per_side = 0.0,
                            bottom_chamfer = 0.35
                        );

            // Finger grip tab on the right (X = 0..grip_len) with upright FECC label
            translate([0, -grip_w/2, 0])
                rounded_plate(grip_len, grip_w, grip_h, 2.0);
        }

        // Debossed label on grip tab
        translate([grip_len/2, 0, grip_h - text_depth])
            linear_extrude(height = text_depth + 0.2)
                text("FECC", size = 3.2, font = font_name, halign = "center", valign = "center", $fn = 12);
    }
}

// =============================================================================
// Top-Level Build Plate Dispatch
// =============================================================================

if (part == "base") {
    base_coupon();
} else if (part == "slider") {
    male_dovetail_slider();
} else {
    // Full Kobra print plate: base coupon + male dovetail tongue 8 mm to the right
    base_coupon();
    translate([plate_x + 28.0, plate_y / 2, 0])
        male_dovetail_slider();
}
