# Sturdy Door Knob Lever, Customizable

![Printed lever mounted on a door knob](images/door_lever2_printed.jpg)

This is a customizable adapter to convert a round door knob into a door handle with a lever. It is a remix of my [previous design](../door_knob_lever/README.md), but adapted to be overall thicker and sturdier, to render 10 times faster, and to be easily customized in the OpenSCAD customizer.

As before this is a smooth ergonomic design, so depending on your computer it may take a few minutes to render.

The most elegant resulting appearance is obtained if you match the `nom_knob_diam` variable in the .scad file to within at least 0.3mm of the correct diameter for your door knob. Calipers and good calibration are helpful for this, otherwise you may have to adjust and reprint. You can also try terminating a test print early, and using the first few layers to check your measurement. At the ideal size the nut and bolt sides will clamp together tightly right as it reaches the desired grip on the door knob. If you aren't getting enough grip to your door knob, try adding a very thin strip of poster putty around the door knob before clamping the lever on.

The example stl file is for a 54.9mm diameter door knob, and is designed to be held on with an M5x18 bolt and an M5 nut.

Note: `door_lever2.scad` uses my [threading library](https://github.com/rcolyer/threads-scad) for creating the properly sized recessed bolt and nut holes. The `door_lever2_customizable.scad` version has the dependencies copied and pasted in, so it can be customized in the OpenSCAD customizer without installing the library.

## Images

Render of door_lever2_54.9mm_M5x18.stl:

![Render of door_lever2_54.9mm_M5x18.stl](images/door_lever2_54.9mm_M5x18.png)

## Files

- [door_lever2.scad](door_lever2.scad)
- [door_lever2_customizable.scad](door_lever2_customizable.scad)
- [door_lever2_54.9mm_M5x18.stl](door_lever2_54.9mm_M5x18.stl)

Requires [threads.scad](https://github.com/rcolyer/threads-scad), placed in the same directory or in your OpenSCAD library folder. The `door_lever2_customizable.scad` file is self-contained and does not need it.

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
