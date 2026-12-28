# Customizable Drywall Anchors, Auger-Style

![Printed anchors next to a ruler](images/auger_anchors.jpg)

These are auger-style drywall anchors. They appear to me under my printing results to be sturdier than any other auger-style drywall anchor I've used. I will not certify a strength rating because your printing results and drywall conditions may vary, but the shape is quite robust. Significantly smaller commercial ones of similar shapes are rated for 75lbs on loads flush with the wall.

## Instructions for use

1. Make a little pilot hole. (You can drill, or just twist a screwdriver through drywall for this.) Make sure you're not in front of a stud, as anchors will not go into a stud.
2. Use the Phillips tip to screw the anchor directly into the drywall until it is flush with the surface.
3. Place what you are mounting and screw the metal screw into the hole centered in the Phillips tip of the anchor.
4. As the screw enters, the anchor will split open slightly on the inside part of the drywall, wedging it tightly in place.

I've often experienced the problem of some excess force removing an old anchor from a wall leaving a hole larger than the old anchors that were used. This requires either extensive effort to repair that part of the wall or if possible moving what was hung to a new spot. Or, you can simply print significantly larger anchors to fit in the new larger hole, which is what motivated this design. The included stl files are for anchors 20mm in diameter. Feel free to customize to your preferred sizing in the OpenSCAD customizer.

## OpenSCAD note

`augeranchor.scad` requires v2.1 or higher of my [threading library](https://github.com/rcolyer/threads-scad). In the future I am likely to only update the main threading library with updates to the threading routines, and I might not actively merge those changes with the self-contained `augeranchor_customizer_version.scad` here.

The 2017-04-10 update corresponds to the v2.1 auger thread bug fix of `threads.scad`. The resulting anchor should be effectively the same with both updated.

## Images

Render of augeranchor_20mm.stl:

![Render of augeranchor_20mm.stl](images/augeranchor_20mm.png)

Render of augeranchor_20mm_setof6.stl:

![Render of augeranchor_20mm_setof6.stl](images/augeranchor_20mm_setof6.png)

## Files

- [augeranchor.scad](augeranchor.scad)
- [augeranchor_customizer_version.scad](augeranchor_customizer_version.scad)
- [augeranchor_20mm.stl](augeranchor_20mm.stl)
- [augeranchor_20mm_setof6.stl](augeranchor_20mm_setof6.stl)

Requires [threads.scad](https://github.com/rcolyer/threads-scad), placed in the same directory or in your OpenSCAD library folder. The `augeranchor_customizer_version.scad` file is self-contained and does not need it.

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
