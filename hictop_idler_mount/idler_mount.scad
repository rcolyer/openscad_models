// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad

///////////////////////////////////
// Bearing-specific configuration:

// Length between axial bolt head and nut at desired location.
bolt_inner_len = 21;

// Axial thickness near the bore hole of the pulley.
bearing_thick = 8.7;
// The diameter of the bore hole through the bearing where the axle bolt goes.
bearing_bore_diam = 5;
// These two are the same for a bearing with no rim.
bearing_rim_diam = 18;  // The rims.
bearing_contact_diam = 12;  // Where the belt contacts.


// To generate one compatible with the stock bearing, uncomment these:
//bolt_inner_len = 23;
//bearing_thick = 7.0;
//bearing_bore_diam = 8;
//bearing_rim_diam = 22;
//bearing_contact_diam = 22;  // Where the belt contacts.


////////////////////////
// Standard parameters:

// The line-width of the ring that contacts the inner ring of the bearing.
// Leave clearance to the next obstruction on the pulley.
bearing_mount_ring_size = 0.2*bearing_bore_diam;
//bearing_mount_ring_size = 1;

// Used to retain the same belt tightness.
original_bolt_displacement = 28;  // From the extruded aluminum
original_bearing_contact_diam = 22;

belt_thickness = 1.5;
min_bearing_clearance_radial = 2;  // after outermost of belt or rims.


// The width of the extruded aluminum being mounted to.
extruded_width = 20;
// The thread diameter of the mounting bolts.
mount_diam = 5;
mount_thick = 8;


/////////////////////
// Dependent values:

// From the extruded aluminum.
// Shift closer to maintain belt tightness, adjusting for semicircle.
bolt_displacement = original_bolt_displacement - 
  PI*(original_bearing_contact_diam - bearing_contact_diam)/4;

// Leave clearance for the bolt head and nut.
mountplate_len = bolt_inner_len + 2*bearing_bore_diam + 6*mount_diam;
//mountplate_len = 60;
mount_offset = 1.5*mount_diam;

try_triangle_len1 = bolt_displacement - mount_thick - 1.5*bearing_bore_diam;
try_triangle_len2 = (mountplate_len - bolt_inner_len)/2 - 3*mount_diam;
min_triangle_len = (try_triangle_len1 < try_triangle_len2) ?
                   try_triangle_len1 : try_triangle_len2;
triangle_len = (min_triangle_len < 0) ? 0 : min_triangle_len;

bearing_mount_diam = bearing_bore_diam + 2*bearing_mount_ring_size;
bearing_clearance_axial = (bearing_rim_diam > bearing_contact_diam) ? 1 : 0.5;

try_bearing_clearance_radius1 =
  bearing_contact_diam/2 + belt_thickness + min_bearing_clearance_radial;
try_bearing_clearance_radius2 =
  bearing_rim_diam/2 + min_bearing_clearance_radial;
bearing_clearance_radius =
  (try_bearing_clearance_radius1 > try_bearing_clearance_radius2) ?
  try_bearing_clearance_radius1 :
  try_bearing_clearance_radius2;


module Base() {
  ClearanceHole(mount_diam, mount_thick,
    [-mountplate_len/2+mount_offset, 0, 0])
  ClearanceHole(mount_diam, mount_thick,
    [+mountplate_len/2-mount_offset, 0, 0], [0, 0, 0])
  translate([0, 0, mount_thick/2])
    cube([mountplate_len, extruded_width, mount_thick], center=true);
}

module Clearance() {
  difference() {
    translate([0, 0, bolt_displacement])
      rotate([0, 90, 0])
      cylinder(h=bearing_thick+2*bearing_clearance_axial,
        r=bearing_clearance_radius, center = true,
        $fn=100);
    translate([-(bearing_thick+bearing_clearance_axial+0.01)/2, 0,
      bolt_displacement])
      rotate([0, 90, 0])
      cylinder(h=bearing_clearance_axial+0.01, r=bearing_mount_diam/2, center=true, $fn=50);
    translate([(bearing_thick+bearing_clearance_axial+0.01)/2, 0,
      bolt_displacement])
      rotate([0, 90, 0])
      cylinder(h=bearing_clearance_axial+0.01, r=bearing_mount_diam/2, center=true, $fn=50);
  }
}

module SupportTriangle() {
  translate([bolt_inner_len/2, extruded_width/2, mount_thick])
    rotate([90,0,0])
    linear_extrude(height=extruded_width)
    polygon(points=[[0,0], [triangle_len,0], [0,triangle_len]]);
}

module IdlerMount() {
  ClearanceHole(bearing_bore_diam, bolt_inner_len,
    [-bolt_inner_len/2, 0, bolt_displacement], [0, 90, 0])
  difference() {
    union() {
      hull() {
        translate([0, 0, bolt_displacement])
          rotate([0, 90, 0])
          cylinder(h=bolt_inner_len, r=extruded_width/2, center=true, $fn=100);
        translate([0, 0, 0.5])
          cube([bolt_inner_len, extruded_width, 1], center=true);
      }
      Base();
    }
    Clearance();
  }
  SupportTriangle();
  scale([-1,1,1]) SupportTriangle();
}


IdlerMount();

