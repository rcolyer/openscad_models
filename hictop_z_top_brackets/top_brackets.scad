// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad


thick = 8;
xlen = 60;
ylen = 36;
roundby = 4;
stabil_thick = 6;

mountx = 9;
mounty1 = 7;
mounty2 = ylen - mounty1;
mountdiam = 5;
mountnonrecessed = 6.5;

smoothbarx = 38 + mountx;
smoothbary = 7;
smoothbardiam = 8;
smooth_tolerance = 0.2;

threadbarx = smoothbarx + 6;
threadbary = smoothbary + 22;
threadbardiam = 7.8;
thread_tolerance = 0.2;

coverxlen = 2*(xlen-smoothbarx) - 2*roundby;
coverylen = 2*(smoothbary) - 2*roundby;
coverx = xlen - coverxlen - 2*roundby;
covery = 0;

stabilxlen = 2*(xlen-threadbarx) - 2*roundby;
stabilylen = 2*(ylen-threadbary) - 2*roundby;
stabilx = xlen - stabilxlen - 2*roundby;
stabily = ylen - stabilylen - 2*roundby;


module ClassicTopBracket() {
  // flip to ideal printing direction
  translate([0,thick,0]) rotate([90,0,0])
  ClearanceHole(mountdiam, thick, [mountx,mounty1,0])
  ClearanceHole(mountdiam, thick, [mountx,mounty2,0])
  
  ClearanceHole(smoothbardiam, thick, [smoothbarx,smoothbary,0])
  ClearanceHole(threadbardiam, thick, [threadbarx,threadbary,0])
  
  minkowski() {
    translate([roundby,roundby,0])
      cylinder(h=thick/2, r=roundby);
    union() {
      cube([xlen-2*roundby, ylen-2*roundby, thick/2]);
      translate([coverx,covery,-thick])
        cube([coverxlen, coverylen, thick]);
    }
  }
}

module StabilizedTopBracket() {
  // flip to ideal printing direction
  translate([0,ylen,2*thick]) rotate([180,0,0])
  union() {
    RecessedClearanceHole(mountdiam, 2*thick, [mountx,mounty1,2*thick],
      [180,0,0], recessed_height=2*thick-mountnonrecessed)
    RecessedClearanceHole(mountdiam, 2*thick, [mountx,mounty2,2*thick],
      [180,0,0], recessed_height=2*thick-mountnonrecessed)
  
    // Tight 0.2 tolerances for snug fit.
    ClearanceHole(smoothbardiam, thick, [smoothbarx,smoothbary,0],
      tolerance=smooth_tolerance)
    ClearanceHole(threadbardiam, 2*thick+stabil_thick,
      [threadbarx,threadbary,-stabil_thick], tolerance=thread_tolerance)
  
    minkowski() {
      translate([roundby,roundby,0])
        cylinder(h=thick, r=roundby, $fn=24*roundby);
      union() {
        cube([xlen-2*roundby, ylen-2*roundby, thick]);
        translate([stabilx,stabily,-stabil_thick])
          cube([stabilxlen, stabilylen, stabil_thick]);
      }
    }
  }
}


module LeftBracket() {
//  ClassicTopBracket();
  StabilizedTopBracket();
}

module RightBracket() {
//  translate([0,20+2*ylen,0])
//    scale([1,-1,1])
//    ClassicTopBracket();
  translate([0,20+2*ylen,0])
    scale([1,-1,1])
    StabilizedTopBracket();
}


LeftBracket();
RightBracket();

