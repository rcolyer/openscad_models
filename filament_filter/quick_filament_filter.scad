// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad

holediam = 6;
outerdiam = 20;
height = 20;
tablen = outerdiam + 7;
tabthick = 2;
tabround = 2;
thread_diam = outerdiam - 2;
thread_pitch = ThreadPitch(thread_diam);
thread_len = height/4;
hollowdiff = 2*thread_pitch;
hollowdiam = thread_diam - 2.6*thread_pitch;
hollowzoff = 1.6;
hollowheight = height - 2*hollowzoff;
outtext = "OUT";
intext = "IN";
slitwidth = 2.5;  // For 1.75mm filament
//slitwidth = 4.3;  // For 3mm filament


module FilterTabs() {
  render()
  difference() {
    minkowski() {
      sphere(tabround, $fn=20);
      translate([-tablen/2+tabround, -0.005, tabround])
        cube([tablen-2*tabround, 0.01, height/2-2*tabround]);
    }
    cylinder(h = height, r = thread_diam/2 + 1);
  }
}


module FilterHollowOut() {
  translate([0,0,hollowzoff])
    cylinder(h = height, r = hollowdiam/2, $fn=hollowdiam*12);
  translate([0,0,-0.1])
    cylinder(h = height, r = holediam/2, $fn=holediam*12);
  translate([-slitwidth/2,0,-height])
    cube([slitwidth, outerdiam, 2*height]);
}


module FilterBottom() {
  difference() {
    union() {
      RodStart(outerdiam, height/2, thread_len, thread_diam);
      FilterTabs();
    }
    FilterHollowOut();
    scale([1,-1,1])
      translate([-0.3,outerdiam/5,-0.2])
      linear_extrude(height=(hollowzoff/2+0.2))
      text(outtext, halign="center", size=outerdiam/5.5, font="style:bold");
  }
}


module FilterTop() {
  translate([2*outerdiam,0,0])
  difference() {
    union() {
      RodEnd(outerdiam, height/2, height/2-hollowzoff+0.02, thread_diam);
      FilterTabs();
    }
    FilterHollowOut();
    scale([1,-1,1])
      translate([0,outerdiam/5,-0.2])
      linear_extrude(height=(hollowzoff/2+0.2))
      text(intext, halign="center", size=outerdiam/5.5, font="style:bold");
  }
}


FilterBottom();
FilterTop();

