$fa = 1;
$fs = 0.2;

holeSize = 17;
holeDepth = 90;
taperLength = 14;

// Must match erg-phone-holder.scad
magnet_outer_diameter = 62;
magnet_inner_diameter = 39;
magnet_depth = 4;
magnet_buffer = 4;

mountRadius = (magnet_outer_diameter / 2) + magnet_buffer;
mountDepth = magnet_depth + 3;

difference() {
  cylinder(mountDepth, mountRadius, mountRadius);

  translate([0, 0, -0.01]) linear_extrude(magnet_depth) difference() {
    circle(magnet_outer_diameter / 2);
    circle(magnet_inner_diameter / 2);
  }
}

translate([0, 0, mountDepth]) {
  cylinder(holeDepth - taperLength, holeSize / 2, holeSize / 2);
  // Elliptical nose: tangent to the peg wall, rounded tip, no sharp edges
  translate([0, 0, holeDepth - taperLength])
    scale([1, 1, taperLength / (holeSize / 2)])
      sphere(holeSize / 2);
}
