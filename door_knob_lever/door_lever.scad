// Created in 2016 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/


use <threads.scad>  // Library at https://github.com/rcolyer/threads-scad


// This is the smoothing amount.  Use 0 for fast rendering, 4 for smooth.
sfn = 4;

// Match this value very closely to the desired door knob.
nom_knob_diam = 56.0;

knob_width = 20;
knob_thick = 3;
knob_smooth_rad = 1;

bolt_nomdiam = 5;
bolt_nomlen = 12;

bolt_compressby = 2;
bolt_support_angle = 24;
bolt_offset_out = 12;

lever_intersect_angle1 = -23;
lever_intersect_angle2 = 40;
lever_end_angle = -50;
lever_circ1_diam = 60;
lever_circ2_diam = 100;
set_lever_thick = 12;

round_lever_by = 4;

splice_angle = -12;


knob_diam = nom_knob_diam + 0.5;
splice_rotby = 360 * (bolt_compressby / (PI*knob_diam));

bigval = 2 * (lever_circ1_diam + knob_diam + lever_circ2_diam);
lever_thick = set_lever_thick - 2*round_lever_by;

knob_outer_rad = knob_diam/2 + knob_thick;

knob_inter_x = knob_outer_rad * cos(-lever_intersect_angle1);
knob_inter_y = knob_outer_rad * sin(-lever_intersect_angle1);

lever_inter_x = (knob_outer_rad+lever_circ1_diam/2)*cos(-lever_intersect_angle1) + (lever_circ1_diam/2+lever_thick)*cos(lever_intersect_angle2-90);
lever_inter_y = (knob_outer_rad+lever_circ1_diam/2)*sin(-lever_intersect_angle1) + (lever_circ1_diam/2+lever_thick)*sin(lever_intersect_angle2-90);


lever_cent_x = lever_inter_x + (lever_circ2_diam/2)*sin(lever_intersect_angle2);
lever_cent_y = lever_inter_y - (lever_circ2_diam/2)*cos(lever_intersect_angle2);

lever_end_x = lever_cent_x + (lever_circ2_diam/2)*cos(90+lever_end_angle);
lever_end_y = lever_cent_y + (lever_circ2_diam/2)*sin(90+lever_end_angle);


module NutPocket(nom_diameter, height, position=[0,0,0], rotation=[0,0,0], tolerance=0.4, post_rot_offset=[0,0,0]) {
  pocket_tolerance = pow(3*tolerance/HexAcrossCorners(nom_diameter),2)
      + 0.75*tolerance;

  difference() {
    children();
    translate(position)
      rotate(rotation)
      translate(post_rot_offset)
      translate([0,0,-0.0005*height])
      cylinder(h=height+0.001*height,
        r = (HexAcrossCorners(nom_diameter)+pocket_tolerance)/2, $fn=6);
  }
}


module Handle() {
  RecessedClearanceHole(bolt_nomdiam, knob_diam,
    [knob_inter_x + bolt_offset_out, knob_inter_y, knob_width/2],
    [90, 0, splice_angle], recessed_height=10.5+bolt_nomdiam)
  NutPocket(bolt_nomdiam, knob_diam,
    [knob_inter_x + bolt_offset_out, knob_inter_y, knob_width/2],
    [90, 0, splice_angle],
    post_rot_offset=[0, 0, 10.5 + bolt_nomdiam + bolt_nomlen
    - NutThickness(bolt_nomdiam)])
  minkowski() {
    if (sfn==0) {
      cube([2*round_lever_by, 2*round_lever_by, 2*round_lever_by],
        center=true);
    }
    else {
      sphere(r=round_lever_by, $fn=4*sfn*round_lever_by);
    }
    render()
    translate([-round_lever_by*cos(-lever_intersect_angle1),
      -round_lever_by*sin(-lever_intersect_angle1), round_lever_by])
    scale([1, 1, (knob_width-2*round_lever_by)/knob_width])
    union() {
      // First segment of lever.
      difference() {
        rotate([0,0,-lever_intersect_angle1])
          translate([knob_outer_rad+lever_circ1_diam/2,0,0])
          difference() {
            hull() {
              cylinder(h=knob_width, r=lever_circ1_diam/2+lever_thick,
                $fn=sfn*lever_circ1_diam);
              rotate([0,0,bolt_support_angle])
                translate([-lever_circ1_diam, 0, 0])
                cylinder(h=knob_width, r=0.01);
            }
            cylinder(h=3*knob_width, r=lever_circ1_diam/2, center=true,
              $fn=sfn*lever_circ1_diam);
          };
        translate([0, 2*lever_circ1_diam + knob_inter_y, 0])
          cube([4*lever_circ1_diam, 4*lever_circ1_diam, 4*knob_width], center=true);
        translate([-2*lever_circ1_diam + knob_inter_x, 0, 0])
          cube([4*lever_circ1_diam, 4*lever_circ1_diam, 4*knob_width], center=true);

        // Trim off overlap for next lever stretch.
        translate([lever_inter_x+0.01, lever_inter_y+0.01, 0])
          rotate([0, 0, lever_intersect_angle2])
          translate([0, -2*lever_circ1_diam, -2*knob_width])
          cube([4*lever_circ1_diam, 4*lever_circ1_diam, 4*knob_width]);
      }

      // Second segment of lever.
      difference() {
        translate([lever_cent_x,lever_cent_y,0])
          difference() {
            cylinder(h=knob_width, r=lever_circ2_diam/2+lever_thick,
              $fn=sfn*lever_circ1_diam);
            cylinder(h=3*knob_width, r=lever_circ2_diam/2, center=true,
              $fn=sfn*lever_circ2_diam);
          };

        // Trim off overlap for last lever stretch.
        translate([lever_inter_x, lever_inter_y, 0])
          rotate([0, 0, lever_intersect_angle2])
          translate([-4*lever_circ2_diam, -2*lever_circ2_diam, -2*knob_width])
          cube([4*lever_circ2_diam, 4*lever_circ2_diam, 4*knob_width]);

        // Trim off end of last lever stretch.
        translate([lever_end_x, lever_end_y, 0])
          rotate([0, 0, lever_end_angle])
          translate([0, -2*lever_circ2_diam, -2*knob_width])
          cube([4*lever_circ2_diam, 4*lever_circ2_diam, 4*knob_width]);
      }
    }
  }
}


module DoorLever() {
  rotate([0, 0, -90])
  difference() {
    intersection() {
      union() {
        rotate([0, 0, splice_angle-splice_rotby-0.01])
          translate([-bigval/2, -bigval, -bigval/2])
          cube([bigval, bigval, bigval]);
        rotate([0, 0, splice_angle+0.01])
          translate([-bigval/2, 0, -bigval/2])
          cube([bigval, bigval, bigval]);
      }
      union() {
        // Main knob wrap.
        minkowski() {
          cylinder(h=knob_width-2*knob_smooth_rad,
            r=knob_outer_rad-knob_smooth_rad,
            $fn=sfn*knob_diam);
          translate([0, 0, knob_smooth_rad])
            sphere(r=knob_smooth_rad, $fn=4*knob_smooth_rad*8);
        }

        difference() {
          Handle();
          rotate([0, 0, splice_angle])
            translate([-bigval/2, -bigval, -bigval/2])
            cube([bigval, bigval, bigval]);
        }

        rotate([0, 0, -splice_rotby])
        difference() {
          Handle();
          rotate([0, 0, splice_angle])
            translate([-bigval/2, 0, -bigval/2])
            cube([bigval, bigval, bigval]);
        }
      }
    }

    cylinder(h=3*knob_width, r=knob_diam/2, center=true, $fn=sfn*knob_diam);
  }
}


DoorLever();

