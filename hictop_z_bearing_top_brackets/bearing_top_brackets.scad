// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad


base_thick = 16;
xlen = 60;
ylen = 36;
roundby = 4;
stabil_thick = 6;

mountx = 9;
mounty1 = 7;
mounty2 = ylen - mounty1;
mountdiam = 5;
mount_thick = 6.5;
mount_width = 20;

smoothbarx = 38 + mountx;
smoothbary = ylen - 7;
smoothbardiam = 8;
smoothbar_depth = 8;
smooth_tolerance = 0.1;

threadbarx = smoothbarx + 6;
threadbary = smoothbary - 22;
threadbardiam = 8;
thread_tolerance = 0.3;

bearing_diam = threadbardiam + 6;
bearing_support = bearing_diam + 10;
bearing_smoothness = 24;
bearing_tolerance = 0.1;


module SmoothHole(diameter, height, position=[0,0,0], rotation=[0,0,0], tolerance=0.4) {
  extra_height = 0.001 * height;

  render()
  difference() {
    children();
    translate(position)
      rotate(rotation)
      translate([0, 0, -extra_height/2])
      cylinder(h=height + extra_height, r=(diameter/2+tolerance),
				$fn=bearing_smoothness*diameter);
  }
}


module BearingTopBracket() {
  union() {
    RecessedClearanceHole(mountdiam, base_thick, [mountx, mounty1, 0],
      [0,0,0], recessed_height=base_thick-mount_thick)
    RecessedClearanceHole(mountdiam, base_thick, [mountx, mounty2, 0],
      [0,0,0], recessed_height=base_thick-mount_thick)
  
    ClearanceHole(smoothbardiam, smoothbar_depth + stabil_thick,
      [smoothbarx, smoothbary, base_thick + stabil_thick], [180, 0, 0],
      tolerance=smooth_tolerance)

    SmoothHole(bearing_diam, base_thick+stabil_thick,
      [threadbarx, threadbary, 0], tolerance=bearing_tolerance)
  
		difference() {
			minkowski() {
				translate([roundby,roundby,0])
					cylinder(h=base_thick/2, r=roundby, $fn=24*roundby);
				union() {
					cube([xlen-2*roundby, ylen-2*roundby, base_thick/2 + stabil_thick]);
					translate([threadbarx - roundby, threadbary - roundby,
						base_thick/4+stabil_thick/2])
					cube([bearing_support - 2*roundby, bearing_support - 2*roundby,
						base_thick/2 + stabil_thick], center=true);
				}
			}
			translate([-0.01, -0.01, base_thick])
				cube([mount_width+0.01, ylen + 0.02, 2*stabil_thick]);
    }
  }
}


module ThreadedBearing() {
  translate([xlen + 40, threadbary, 0])
    ScrewHole(threadbardiam, base_thick+stabil_thick,
      [0, 0, 0], tolerance=thread_tolerance)
    cylinder(h=base_thick + stabil_thick, r=bearing_diam/2,
      $fn=bearing_smoothness*bearing_diam);
}


module LeftBracket() {
  BearingTopBracket();
}

module RightBracket() {
  translate([0, 20+2*ylen, 0])
    scale([1, -1, 1])
    BearingTopBracket();
}


LeftBracket();
ThreadedBearing();
RightBracket();
translate([0, 20+2*ylen - 2*threadbary, 0]) ThreadedBearing();

