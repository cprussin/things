$fa = 1;
$fs = 0.2;

holeSize = 17;
holeDepth = 110;
taperLength = 14;

// Must match erg-phone-holder.scad
magnet_outer_diameter = 62;
magnet_inner_diameter = 39;
magnet_depth = 4;
magnet_buffer = 4;

// Rack upright (Titan X-3: 3x3" 11ga, 17.7mm holes)
uprightWidth = 75.5; // measured
uprightClearance = 0.5;

// Side lips that hug the upright to stop rotation
lipThickness = 3;
lipDepth = 12;
cornerRadius = 6;

// Disc magnets in the back of the plate that grip the steel upright
rackMagnetDiameter = 10;
rackMagnetDepth = 3;
rackMagnetClearance = 0.2;
rackMagnetRadius = 25;

mountHeight = magnet_outer_diameter + (2 * magnet_buffer);
mountWidth = uprightWidth + (2 * (uprightClearance + lipThickness));
mountDepth = magnet_depth + 3 + rackMagnetDepth;

module plate() {
  linear_extrude(mountDepth)
    offset(r = cornerRadius)
      offset(delta = -cornerRadius)
        square([mountWidth, mountHeight], center = true);
}

difference() {
  plate();

  // Phone magnet ring recess
  translate([0, 0, -0.01]) linear_extrude(magnet_depth) difference() {
    circle(magnet_outer_diameter / 2);
    circle(magnet_inner_diameter / 2);
  }

  // Rack magnet pockets
  for (a = [45:90:315])
    rotate(a)
      translate([rackMagnetRadius, 0, mountDepth - rackMagnetDepth])
        cylinder(rackMagnetDepth + 0.01, d = rackMagnetDiameter + rackMagnetClearance);
}

// Side lips
for (side = [-1, 1])
  translate([side * (mountWidth - lipThickness) / 2, 0, mountDepth + (lipDepth / 2)])
    cube([lipThickness, mountHeight - (2 * cornerRadius), lipDepth], center = true);

translate([0, 0, mountDepth]) {
  cylinder(holeDepth - taperLength, holeSize / 2, holeSize / 2);
  // Elliptical nose: tangent to the peg wall, rounded tip, no sharp edges
  translate([0, 0, holeDepth - taperLength])
    scale([1, 1, taperLength / (holeSize / 2)])
      sphere(holeSize / 2);
}
