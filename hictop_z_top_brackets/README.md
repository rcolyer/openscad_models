# HICTOP Prusa i3 (3DP-11) Z-Axis Top Brackets With Stabilizer

![Close-up of a bracket installed on the printer](images/top_brackets_on_printer_zoomed.jpg)

Update 2016-08-03: This one still works, but I instead now recommend using the [upgraded version with a printed bearing](../hictop_z_bearing_top_brackets/README.md), which provides slightly better results.

This is a replacement part and stabilization upgrade for the brackets at the top of the Z-axis rods on the HICTOP Prusa i3 3DP-11 and similar printers. The design is fully parameterized with OpenSCAD to facilitate adaptation to other printers.

I was worried that the acrylic brackets which come with the printer might be brittle as others have mentioned them breaking, and I realized that the threaded bar clearance hole in the standard top brackets is too large, introducing z-axis wobble. You can spot this on your prints as a wobble with the exact same pitch as your threaded bar. Therefore I upgraded to a PLA part with a tighter clearance hole and an extended stabilizer for the threaded bar, and I saw my print quality immediately improve as this wobble went away.

While the bracket appears thicker, it uses the same mounting screws as the standard part because the mounting holes are recessed. I've also added stl files with "_standard_shape" in the filename for a version of the top bracket without my stabilization extension.

If you're going to install this top bracket, I recommend also installing daks07's Z-axis braces at the same time to stabilize the bottom. http://www.thingiverse.com/thing:1233882

Note: The OpenSCAD file uses my [threading library](https://github.com/rcolyer/threads-scad) for the clearance and mounting holes.

## Images

Both brackets installed on the printer:

![Both brackets installed on the printer](images/top_brackets_on_printer.jpg)

Print quality before and after stabilization:

![Print quality before and after stabilization](images/stabilization_before_after.jpg)

Render of top_brackets.stl:

![Render of top_brackets.stl](images/top_brackets.png)

Render of top_bracket_left.stl:

![Render of top_bracket_left.stl](images/top_bracket_left.png)

Render of top_bracket_right.stl:

![Render of top_bracket_right.stl](images/top_bracket_right.png)

Render of top_brackets_standard_shape.stl:

![Render of top_brackets_standard_shape.stl](images/top_brackets_standard_shape.png)

Render of top_bracket_left_standard_shape.stl:

![Render of top_bracket_left_standard_shape.stl](images/top_bracket_left_standard_shape.png)

Render of top_bracket_right_standard_shape.stl:

![Render of top_bracket_right_standard_shape.stl](images/top_bracket_right_standard_shape.png)

## Files

- [top_brackets.scad](top_brackets.scad)
- [top_brackets.stl](top_brackets.stl)
- [top_bracket_left.stl](top_bracket_left.stl)
- [top_bracket_right.stl](top_bracket_right.stl)
- [top_brackets_standard_shape.stl](top_brackets_standard_shape.stl)
- [top_bracket_left_standard_shape.stl](top_bracket_left_standard_shape.stl)
- [top_bracket_right_standard_shape.stl](top_bracket_right_standard_shape.stl)

Requires [threads.scad](https://github.com/rcolyer/threads-scad), placed in the same directory or in your OpenSCAD library folder.

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
