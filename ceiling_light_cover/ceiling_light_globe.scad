// Created in 2018 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/

include <plot_function.scad>  // https://github.com/rcolyer/plot-function

perimeter = 0.8;
base_diameter = 152;
base_clipheight = 5;
base_inset = 4;
globe_height = 80;
globe_diameter = 160;

twist_factor = 2.5;
ripple_count = 12;
ripple_radius = 7;

bottom_thickness = 2.0;

vent_holes = ripple_count;
vent_width = 1.0 * base_diameter / vent_holes;
vent_height = 0.225 * vent_width;
vent_hole_offset = 0.20;

globe_startheight = 2*base_clipheight;
globe_roundheight = globe_height - globe_startheight;
globe_rrad = globe_diameter/2;

maxdiam_angle_if_round = acos(base_diameter / globe_diameter);
maxdiam_height_from_base_if_round =
  (globe_diameter/2) * sin(maxdiam_angle_if_round);
maxdiam_height_from_base_calc = maxdiam_height_from_base_if_round *
  (globe_roundheight / (maxdiam_height_from_base_if_round + globe_rrad));

maxdiam_height_from_base = (maxdiam_height_from_base_calc > 0) ?
  maxdiam_height_from_base_calc : 0;

ripple_fade = (maxdiam_height_from_base > ripple_radius) ?
  maxdiam_height_from_base : ripple_radius;

globe_zrad = globe_roundheight - maxdiam_height_from_base;

base_rrad = base_inset * 10;
base_radcent = base_diameter/2 - base_inset + base_rrad;

bottom_angle_if_round = acos((base_rrad - base_inset) / base_rrad);
inset_height_from_bottom_if_round =
  base_rrad * sin(bottom_angle_if_round);

base_zrad = base_rrad * (base_clipheight / inset_height_from_bottom_if_round);


function AxialFunc1(z, ang) = let(
    globe_z = z - globe_startheight,
    zcent = z - (globe_height - globe_zrad),
    globe_r = globe_rrad*sqrt(1 - zcent*zcent/(globe_zrad*globe_zrad)),
    base_z = z - base_clipheight,
    base_r = base_radcent -
      base_rrad*sqrt(1 - base_z*base_z/(base_zrad*base_zrad)),
    ripple_r = globe_r + ripple_radius*(globe_z < ripple_fade ?
      sqrt(1.001-pow((1-globe_z / ripple_fade),2)) : 1) * 0.5 *
      (1+cos(-twist_factor*360*globe_z/globe_roundheight+ripple_count*ang))
  )
    z < globe_startheight ?
      base_r :
      ripple_r;

function AxialFunc2(z, ang) = let(
    globe_z = z - globe_startheight,
    zcent = (z - (globe_height - globe_zrad)) *
      (globe_height - globe_zrad) / (globe_height - globe_zrad - perimeter),
    globe_r = globe_rrad*sqrt(1 - zcent*zcent/(globe_zrad*globe_zrad)),
    base_z = z - base_clipheight,
    base_r = base_radcent -
      base_rrad*sqrt(1 - base_z*base_z/(base_zrad*base_zrad)),
    ripple_r = globe_r + ripple_radius*(globe_z < ripple_fade ?
      sqrt(1.001-pow((1-globe_z / ripple_fade),2)) : 1) * 0.5 *
      (1+cos(-twist_factor*360*globe_z/globe_roundheight+ripple_count*ang)),
    base_or_bottom_r = (z < bottom_thickness/2) ?
      base_r - 2*(bottom_thickness/2 - z) : base_r
  )
    (z < globe_startheight ?
      base_or_bottom_r :
      ripple_r) * ((globe_rrad - perimeter) / globe_rrad);


module VentHoles() {
  for (r=[0:360/vent_holes:359.999]) {
    translate([0, 0, globe_startheight + vent_height/2])
      rotate([0, 90, r+vent_hole_offset*360/vent_holes])
      scale([vent_height/vent_width, 1, 1])
      cylinder(d=vent_width, h=(globe_diameter/2 + ripple_radius + 1), $fn=16);
  }
}


difference() {
  PlotAxialFunction(1, [0, 0.2, globe_height-0.001], 360);
  PlotAxialFunction(2, [-0.1, 0.2, globe_height-perimeter-0.001], 360);
  VentHoles();
}

