// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad


module TSlotNut(thread_diam=5) {
  botheight = 4.0;
  botrimheight = 1.5;
  botcurv = 9;
  thread_tolerances = 0.2;
  slot_width = 6.0;
  topmaxextent = slot_width/2;
  botmaxextent = 10.8/2;
  center_cyl_height = botheight + 1.75;
  center_cyl_diam = slot_width;
  // Guarantee one layer.
  center_inner_cyl_diam = center_cyl_diam - 1.0;

  translate([0,0,slot_width/2])
  rotate([90,0,0])
  union() {
  difference() {
    cylinder(h=center_cyl_height, r=center_cyl_diam/2, $fn=24*slot_width);
    translate([0,0,-0.5*center_cyl_height])
      cylinder(h=center_cyl_height*2, r=center_inner_cyl_diam/2,
      $fn=24*slot_width);
  }
  ScrewHole(thread_diam, center_cyl_height, tolerance=thread_tolerances)
  union() {
    difference() {
      union() {
        cylinder(h=center_cyl_height, r=center_cyl_diam/2, $fn=24*slot_width);
        cylinder(h=botheight, r=slot_width/2);
        botconeheight = botheight - botrimheight;
          translate([0,0,0.9995*botconeheight])
             cylinder(h=botrimheight+0.0005*botconeheight, r=botmaxextent,
             $fn=24*botmaxextent);
           translate([0,0,0.0005*botconeheight])
             cylinder(h=1.001*botconeheight, r1=topmaxextent, r2=botmaxextent,
             $fn=24*botmaxextent);

        rotate([90,0,0])
        linear_extrude(height=slot_width)
        polygon([[0,0],[0,botheight],[-botmaxextent,botheight],[-botmaxextent,botconeheight],[-topmaxextent,0]]);
        rotate([-90,0,0])
        linear_extrude(height=slot_width)
        polygon([[0,0],[topmaxextent,0],[botmaxextent,-botconeheight],[botmaxextent,-botheight],[0,-botheight]]);
      }
      cw = botmaxextent*4;
      translate([0,(cw+slot_width)/2,0]) cube([cw,cw,cw], center=true);
      translate([0,(-cw-slot_width)/2,0]) cube([cw,cw,cw], center=true);
    }
  }
  }
}

module SetOfTen(thread_diam=5) {
  for(y=[0:9]) {
    translate([20*floor(y/5),15*(y%5),0])
      render() TSlotNut(thread_diam);
  }
}


//TSlotNut(5);
//SetOfTen(5);
SetOfTen(4);


