include <shared.scad>
include <MCAD/nuts_and_bolts.scad>

foot_dim = [8 * inch, 31, 8]; // checked
ota_hole_d = 1/4 * inch; // checked
ota_hole_dx = (7 + 1/4) * inch; // checked
powerbox_hole_d = 4;
powerbox_hole_nut_thickness = METRIC_NUT_THICKNESS[powerbox_hole_d];
powerbox_hole_dx = 20; // checked

// M4 bolt head dim
// 7.9 across widest part / 6.9 across flats
// z = 2.8
guider_scope_scope_hole_d = 5; // checked
guider_scope_scope_hole_dx = 102.5; // checked

pb_mount_z=5;
pb_pad_dim=[foot_dim.y, foot_dim.y, pb_mount_z];
// 115.89 OD Behind Lens / 2 = 57.94
// + z ring clamps 11.4
// + thickness of the "foot" 8
// = 77.34
larger_arm_rad=77.34;
// alternate
// 115.89 OD Behind Lens / 2 = 57.94
// + z ring clamps 11.4
// - z of the powerbox bracket 5
// = 64.34
smaller_arm_rad=64.34;
// 
// SIDE RAD - to clear the bolt-holders on the tube clamps
//  115.89 OD Behind Lense / 2 = 57.94
//  + distance to edge of tube clamp bolt-holders 30
//  = 87.94 = 88
side_outer_rad = 88;

module Foot() {
    diff() {
        cuboid(foot_dim, rounding=1/4 * inch, edges="Z");
        // for the OTA
        tag("remove") left(ota_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(ota_hole_d / 2) + clearance_loose, center = true);
        tag("remove") right(ota_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(ota_hole_d / 2) + clearance_loose, center = true);
        // for the guider scope
        tag("remove") left(guider_scope_scope_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(ota_hole_d / 2) + clearance_loose, center = true);
        tag("remove") right(guider_scope_scope_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(ota_hole_d / 2) + clearance_loose, center = true);
        // for the power box
        tag("remove") left(powerbox_hole_dx / 2) {
            cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
            up((foot_dim.z / 2) - powerbox_hole_nut_thickness / 2) nutHole(powerbox_hole_d);
        };
        tag("remove") right(powerbox_hole_dx / 2) {
            cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
            up((foot_dim.z / 2) - powerbox_hole_nut_thickness / 2) nutHole(powerbox_hole_d);
        }
    }
}

module PowerBoxPad(pad_dim=pb_pad_dim, additional_z=0) {
    diff() {
        cuboid(pad_dim + [0, 0, additional_z]);
        tag("remove") left(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
        tag("remove") right(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);

        tag("remove") back(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
        tag("remove") fwd(powerbox_hole_dx / 2) cylinder(foot_dim.z + epsilon * 2, r=(powerbox_hole_d / 2) + clearance_loose, center = true);
    }

}

module PowerBoxMount(mount_inner_r = larger_arm_rad, mount_side_outer_r = side_outer_rad) {
    pad_dim = pb_pad_dim;
    pb_pad_additional_z_for_bolts = 1.5;
    mount_outer_r = mount_inner_r + pb_mount_z;
    mount_mid_r = (mount_outer_r + mount_inner_r) / 2;
    actual_mount_side_outer_r = mount_side_outer_r - pad_dim.z - pb_pad_additional_z_for_bolts / 2;

    PowerBoxPad(pad_dim);

    right(pad_dim.x / 2)
        down(mount_mid_r)
        back(pad_dim.x / 2)
        rotate([90, 0, 0])
        linear_extrude(pad_dim.x)
        // resize([actual_mount_side_outer_r - foot_dim.y / 2, mount_outer_r])
        resize([actual_mount_side_outer_r - pb_mount_z * 2, mount_outer_r])
        ring(r1=mount_inner_r, r2=mount_outer_r, angle=90);

    right(actual_mount_side_outer_r) 
        down(mount_inner_r)
        down(pad_dim.x/2)
        right(pad_dim.x / 2)
        right(pb_mount_z / 2)
        left(foot_dim.y / 2)
        down(pb_mount_z / 2)
        rotate([0, 90, 0])
        PowerBoxPad(pad_dim, additional_z=pb_pad_additional_z_for_bolts
    );
    // down(80) rotate([90, 0, 0]) ruler();
}

Foot();
back(100) xrot(90) PowerBoxMount();
left(50) back(150) xrot(90) PowerBoxMount(smaller_arm_rad);

!PowerBoxMount(smaller_arm_rad);

// PowerBoxPad(additional_z=0);
