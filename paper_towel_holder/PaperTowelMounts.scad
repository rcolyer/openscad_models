// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad

module Sidebar(topwidth, bottomwidth, height, thickness) {
  curvature = bottomwidth/10;
  bottomdelta = (bottomwidth-topwidth)/2;
  hull() {
    translate([0, -topwidth/2, 0]) cube([0.1, topwidth, thickness]);
    translate([height, -topwidth/2-bottomdelta, 0]) cylinder(r=curvature, h=thickness);
    translate([height, topwidth/2+bottomdelta, 0]) cylinder(r=curvature, h=thickness);
  }
}

module Topbar(width, length, thickness) {
  translate([0,-width/2,0]) cube([thickness, width, length]);
}

// Makes an x-z curved connection.
module CurvedConnect(topwidth, bottomwidth, height, topthick, botthick, curvewidth) {
  working_width = bottomwidth*2;

  difference() {
    intersection() {
      hull() {
        Sidebar(topwidth, bottomwidth, height, botthick);
        translate([0,0,curvewidth]) Sidebar(topwidth, bottomwidth, height, botthick);
      }
      translate([0,-working_width/2,0]) cube([curvewidth,working_width,curvewidth+botthick]);
    }
    translate([curvewidth+0.98*topthick,working_width/2,curvewidth+0.92*botthick])
      rotate([90,0,0])
      cylinder(r=curvewidth, h=working_width);
  }
}

module Lbar(topwidth, toplength, topthick, bottomwidth, botheight, botthick, curvature) {
  height = botheight + curvature + topthick;
  union() {
    Sidebar(topwidth, bottomwidth, height, botthick);
    Topbar(topwidth, toplength, topthick);
    CurvedConnect(topwidth, bottomwidth, height, topthick, botthick, curvature);
  }
}

module MountableLbar() {
  mounting_hole = 5;
  ClearanceHole(mounting_hole, 5, [0,-15,38], [0,90,0])
  ClearanceHole(mounting_hole, 5, [0,15,38], [0,90,0])
  Lbar(50, 48, 5, 70, 95, 10, 20);
}

module Mount1() {
  // To mount on a full turn.  Also change PTRod1 to match.
  // ScrewHole(40, 10, [100,0,0], [0,0,180], pitch=10)

  // To mount on a half-turn.
  ScrewHole(40, 10, [100,0,0], [0,0,180], pitch=20, tooth_angle=45)  
    MountableLbar();
}

module Mount2() {
  translate([0,100,0])
    CountersunkClearanceHole(20, 10, [100,0,10], [180,0,0], sinkdiam=32)
    MountableLbar();
}

Mount1();
Mount2();

