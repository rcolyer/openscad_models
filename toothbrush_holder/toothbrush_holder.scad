// Created in 2018 by Ryan A. Colyer.
// This work is released with CC0 into the public domain.
// https://creativecommons.org/publicdomain/zero/1.0/

$fa = 1;
$fs = 0.4;

eleclen = 55;
elecwidth = 43;
elecdepth = 24;
elecwirewidth = 8;

toothbrushdiam = 22;
toothbrushdepth = 60;

toothpastelong = 60;
toothpasteshort = 40;
toothpasteround = 4;
toothpastedepth = toothbrushdepth;

addcomb = true;
combwidth = 7;
comblen = 33;
combdepth = 25;
combcurve = 5;
combround = 1;

rimthick = 3;
corner_inset = 2;

mountthick = 9;

mounting_screw = 5;
mount_piece_tolerance = 0.7;

wallbuffer = 0.4;

wallsidethickness = addcomb && ((combwidth+rimthick) > mountthick) ?
  combwidth+rimthick : mountthick;

baselen = toothpastelong*2 + rimthick*3;
basewidth = elecwidth + toothpasteshort + wallsidethickness + rimthick*3;
basethick = 3;
totalheight = toothpastedepth + basethick;

mountheight = totalheight-combdepth-basethick;
mountlen = baselen - 4*mountthick;

wirewrap_outer = basewidth - elecwidth - rimthick - 0.5*elecwirewidth;
wirewrap_outerthick = rimthick;
wirewrap_inner = 12;
wirewrap_innerthick = 18;
wirewrap_y = (basewidth + elecwidth + rimthick)/2;
wirewrap_top = totalheight - wirewrap_outer/2 - 0.25*elecwirewidth;


module ElecToothbrushBaseCutout() {
  eleccubelen = eleclen - elecwidth/2;
  wirecut = rimthick*3;
  cube([eleccubelen, elecwidth, elecdepth+0.1]);
  translate([eleccubelen, elecwidth/2, 0])
    cylinder(d=elecwidth, h=elecdepth+0.1);
  translate([0.01, elecwidth/2 - elecwirewidth/2, 0])
    mirror([1,0,0]) cube([wirecut, elecwirewidth, elecdepth+0.1]);
}

module ElecToothbrushCornerCutout() {
  elec_height = basethick + elecdepth;
  translate([0, 0, elec_height])
  linear_extrude(height=totalheight - elec_height + 0.1)
  hull() {
    projection()
      translate([rimthick, rimthick, basethick])
      ElecToothbrushBaseCutout();
    polygon([[-0.1, -0.1],
             [eleclen+rimthick, -0.1],
             [-0.1, elecwidth+rimthick]]);
  }
}



module StandardToothbrushCutout() {
  translate([0, 0, toothbrushdiam/2]) {
    cylinder(d=toothbrushdiam, h=toothbrushdepth+0.1-toothbrushdiam/2);
    sphere(d=toothbrushdiam);
  }
}


module ToothpasteCutout() {
  minkowski() {
    cylinder(d=toothpasteshort-2*toothpasteround-0.1,
             h=toothpastedepth+0.1-toothpasteround-0.1);
    translate([0, 0, 0.05])
    cube([toothpastelong-toothpasteshort, 0.1, 0.1], center=true);
    translate([0, 0, toothpasteround])
      sphere(r=toothpasteround);
  }
}


module CombCutout() {
  minkowski() {
    cube([comblen-2*combcurve-2*combround, combwidth-2*combround-0.1, combdepth-combcurve-combround+0.1]);
    translate([combcurve, 0, combcurve])
      rotate([-90, 0, 0])
      cylinder(r=combcurve, h=0.1);
    translate([combround, combround, combround])
      sphere(r=combround);
  }
}


module WireWrap() {
  intersection() {
    translate([1, -1, 0])
    mirror([1,0,0])
      cube([wirewrap_innerthick+wirewrap_outerthick+2,
            basewidth+2,
            totalheight+1]);
    union() {
      hull() {
        translate([0, wirewrap_y, wirewrap_top])
        rotate([0, -90, 0])
          cylinder(d=wirewrap_inner, h=wirewrap_innerthick);
        translate([0, wirewrap_y, 0.433*wirewrap_inner])
        rotate([0, -90, 0])
          cylinder(d=wirewrap_inner, h=wirewrap_innerthick);
      }
      hull() {
        translate([0, wirewrap_y, wirewrap_top])
        rotate([0, -90, 0])
          translate([0, 0, wirewrap_innerthick])
            cylinder(d=wirewrap_outer, h=wirewrap_outerthick);
        translate([0, wirewrap_y, 0.433*wirewrap_outer])
        rotate([0, -90, 0])
          translate([0, 0, wirewrap_innerthick])
            cylinder(d=wirewrap_outer, h=wirewrap_outerthick);
      }
    }
  }
}


module MountingScrewHole(wallbuffer_used) {
  recessed_amnt = mounting_screw < mountthick / 2 ?
    mounting_screw : mountthick / 2;

  cylinder(d=mounting_screw, h=mountthick+wallbuffer_used+0.2);
  translate([0, 0, mountthick-recessed_amnt])
    cylinder(d=1.85*mounting_screw, h=recessed_amnt+wallbuffer_used+0.2);
}


module MountPieceHemisphere(wallbuffer_used) {
  translate([0, wallbuffer_used, 0])
  intersection() {
    sphere(r=mountthick+wallbuffer_used);
    translate((mountthick+wallbuffer_used)*[-2, -2, -2])
      cube((mountthick+wallbuffer_used)*[4, 2, 4]);
  }
}


module MountPiece(cutout=false) {
  size_boost = cutout ? mount_piece_tolerance : 0;
  rotateby = cutout ? 0 : -90;
  translatexby = cutout ? 0 : baselen/2;
  translateyby = cutout ? 0 : basewidth + mountheight + 15;
  wallbuffer_used = cutout ? 0 : wallbuffer;

  translate([translatexby, translateyby, wallbuffer_used])
  difference() {
    rotate([rotateby, 0, 0])

    hull() {
      translate([-mountlen/4, 0, -mountheight+mountthick-mounting_screw/2])
        MountPieceHemisphere(wallbuffer_used);
      translate([+mountlen/4, 0, -mountheight+mountthick-mounting_screw/2])
        MountPieceHemisphere(wallbuffer_used);
      linear_extrude(height=mountheight+size_boost)
        polygon([
          [-mountlen/2-size_boost+wallbuffer_used, wallbuffer],
          [ mountlen/2+size_boost-wallbuffer_used, wallbuffer],
          [ mountlen/2+mountthick+2*size_boost,
           -mountthick-size_boost],
          [-mountlen/2-mountthick-2*size_boost,
           -mountthick-size_boost]
        ]);
    }

    if (!cutout) {
      translate([mountlen/2-2.1*mounting_screw,
                 mountheight-2.1*mounting_screw,
                 -wallbuffer_used-0.1])
        MountingScrewHole(wallbuffer_used);

      translate([-mountlen/2+2.1*mounting_screw,
                 mountheight-2.1*mounting_screw,
                 -wallbuffer_used-0.1])
        MountingScrewHole(wallbuffer_used);

      translate([0, -mountheight+2.0*mounting_screw, -wallbuffer_used-0.1])
        MountingScrewHole(wallbuffer_used);
    }
  }
}


module CutCorner(insetby, cornerpos=[0,0,0], positives=[undef,undef,undef]) {
  clearance = 4*insetby + 0.001;
  positives = positives==[undef,undef,undef] ? cornerpos : positives;
  angle_offset = (positives[0]?90:0) + (positives[1]?-90:0)
    + ((positives[0]&&positives[1])?180:0);

  difference() {
    children();
    translate(cornerpos)
    rotate([0, 0, 225+angle_offset])
    rotate([0, positives[2]?-45:45, 0])
    translate([-insetby, -clearance/2, -clearance/2])
    cube([clearance, clearance, clearance]);
  }
}

module CutCube(size, insetby=0) {
  CutCorner(insetby, [0,0,0])
  CutCorner(insetby, [0,0,size[2]])
  CutCorner(insetby, [0,size[1],0])
  CutCorner(insetby, [0,size[1],size[2]])
  CutCorner(insetby, [size[0],0,0])
  CutCorner(insetby, [size[0],0,size[2]])
  CutCorner(insetby, [size[0],size[1],0])
  CutCorner(insetby, [size[0],size[1],size[2]])
  cube(size);
}


module ToothbrushHolder() {
  CutCorner(corner_inset, [eleclen+rimthick, 0, totalheight], [0,0,1])
  CutCorner(corner_inset, [0, elecwidth+rimthick, totalheight], [0,0,1])
  CutCorner(corner_inset, [0, 0, elecdepth+basethick], [0,0,1])
  difference() {
    CutCube([baselen, basewidth, totalheight], corner_inset);

    translate([rimthick, rimthick, basethick])
    ElecToothbrushBaseCutout();

    ElecToothbrushCornerCutout();

    toothpaste1x = toothpastelong/2 + rimthick;
    toothpaste2x = toothpastelong*3/2 + 2*rimthick;
    toothpastey = toothpasteshort/2 + elecwidth + 2*rimthick;
    translate([toothpaste1x, toothpastey, basethick])
      ToothpasteCutout();
    translate([toothpaste2x, toothpastey, basethick])
      ToothpasteCutout();

    toothbrush1x = baselen-toothbrushdiam/2-rimthick;
    toothbrush2x = (toothbrush1x-toothbrushdiam/2 + eleclen+rimthick)/2;
    toothbrushy = elecwidth/2 + rimthick;
    translate([toothbrush2x, toothbrushy, basethick])
      StandardToothbrushCutout();
    translate([toothbrush1x, toothbrushy, basethick])
      StandardToothbrushCutout();

    if (addcomb) {
      comb1x = toothpaste1x-comblen/2;
      comb2x = toothpaste2x-comblen/2;
      comby = toothpastey + toothpasteshort/2 + rimthick;
      combz = totalheight - combdepth;
      translate([comb1x, comby, combz])
        CombCutout();
      translate([comb2x, comby, combz])
        CombCutout();
    }

    translate([baselen/2, basewidth+0.01, -0.01])
      MountPiece(cutout=true);
  }

  WireWrap();
}


ToothbrushHolder();

//translate([0,101+wallbuffer,-0.8])
//rotate([90,0,0])
//translate([0,-150,0])
MountPiece();

