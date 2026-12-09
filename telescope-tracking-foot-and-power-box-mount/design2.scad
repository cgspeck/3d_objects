include <shared.scad>
include <MCAD/nuts_and_bolts.scad>

foot_bolt_d = 6;
foot_bolt_dx = 30;
foot_dim = [
    foot_bolt_dx + foot_bolt_d * 2.5, 
    31, 
5]; // CHECK!

echo("foot_dim", foot_dim);

powerbox_hole_d = 4;
powerbox_hole_nut_thickness = METRIC_NUT_THICKNESS[powerbox_hole_d];
powerbox_hole_dx = 20; // CHECK!

module FootPad() {
    difference() {
        cube(foot_dim, center=true);
        translate([-foot_bolt_dx / 2, 0, -foot_dim.z / 2 - epsilon]) cylinder_outer(foot_dim.z + epsilon * 2, foot_bolt_d/2 + clearance_loose); 
        translate([foot_bolt_dx / 2, 0, -foot_dim.z / 2 - epsilon]) cylinder_outer(foot_dim.z + epsilon * 2, foot_bolt_d/2 + clearance_loose); 
    }
}

pb_mount_z=5;
pb_mount_add_z_for_bolts=1.5;
pb_pad_dim=[powerbox_hole_dx + powerbox_hole_d * 2.5, powerbox_hole_dx + powerbox_hole_d * 2.5, pb_mount_z + pb_mount_add_z_for_bolts];
echo("pb_pad_dim", pb_pad_dim);
// 115.89 OD Behind Lens / 2 = 57.94
// + z ring clamps 11.4
// + thickness of the "foot" 8
// = 77.34
// 73
larger_arm_rad=57.94 + 18.4 - 5; // CHECK
// 
// SIDE RAD - to clear the bolt-holders on the tube clamps
//  115.89 OD Behind Lense / 2 = 57.94
//  + distance to edge of tube clamp bolt-holders 30
//  = 87.94 = 88
side_outer_rad = 88;

chord_angle = asin(foot_dim.y / larger_arm_rad);
chord_dist_from_origin = larger_arm_rad * cos(chord_angle);

mount_outer_r = larger_arm_rad;
mount_inner_r = mount_outer_r - foot_dim.z;
right(chord_dist_from_origin) 
    // back(foot_dim.y / 2) 
    // right(foot_dim.z)
    right(foot_dim.z / 2) 
    up(foot_dim.x / 2) 
    rotate([0, 90, 0]) FootPad();


// #cube([chord_dist_from_origin, chord_dist_from_origin, 1]);
// #translate([chord_dist_from_origin, 0, 0]) cube([foot_dim.z, foot_dim.y / 2, 1]);
difference() {
    linear_extrude(height = foot_dim.x) ring(r1=mount_inner_r, r2=mount_outer_r, angle=90);
    translate([chord_dist_from_origin, 0, 0]) cube([mount_outer_r, foot_dim.y / 2, foot_dim.x]);
}

// module PowerBoxPad(pad_dim=pb_pad_dim, additional_z=0) {
//     diff() {
//         cuboid(pad_dim + [0, 0, additional_z]);
//         tag("remove") left(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
//         tag("remove") right(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);

//         tag("remove") back(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
//         tag("remove") fwd(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
//     }

// }

// PowerBoxPad(additional_z=0);
