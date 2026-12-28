// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad

// If this does not fit within the height of your printer, then set "shrink_height_by" to
// lower it, and it will print an extender with ExtraPTRod(length).
// If this is not sufficient, print a bunch of extra extenders manually.

shrink_height_by = 0;

Tlen = 40;
Tdepth = 14;
Tthick = 8;
Tcurve = 4;

joint_len = 10;
joint_diam = 15;
joint_pitch = 2;

rod_diam = 20;

paper_towel_len = 280;
total_rod_len = paper_towel_len + Tdepth + 20 - 2*shrink_height_by;


module PTRod1() {
  rotate([0,0,90])
  translate([0, -Tthick/4, Tdepth/2])
    minkowski() {
      rotate([-90,0,0]) cylinder(r=Tcurve, h=Tthick/2);
      cube([Tlen-2*Tcurve, Tthick/2, Tdepth-2*Tcurve], center=true);
    }

  translate([0, 0, Tdepth])
    // To mount on a half-turn.
     ScrewThread(40, 10, 20, 45);

    // To mount on a full turn.  Also change Mount1 to match.
    //ScrewThread(40, 10, 10);

  translate([0, 0, Tdepth-(40-Tthick)/4])
    cylinder(h=(40-Tthick)/4, r1=Tthick/2, r2=40/2);

  cyl1_height = (total_rod_len-10-Tdepth-joint_len)/2;

  translate([0, 0, Tdepth+10])
    RodStart(rod_diam, cyl1_height, joint_len, joint_diam, joint_pitch);
}

module PTRod2() {
  cyl2_height = (total_rod_len+10+Tdepth+joint_len)/2;
  
  translate([60, 0, 0])
    RodEnd(rod_diam, cyl2_height, joint_len, joint_diam, joint_pitch);
}

module ExtraPTRod(length) {
  translate([120, 0, 0])
    RodExtender(rod_diam, length, joint_len, joint_diam, joint_pitch);
}

PTRod1();
PTRod2();
if (shrink_height_by > 0) {
  translate([-60, -60, 0])
    ExtraPTRod(2*shrink_height_by);
}
//ExtraPTRod(20);
