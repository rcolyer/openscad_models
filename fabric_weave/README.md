# Fabric Weave Library

![Y-Flex weave wrapped around a pencil](images/Y-Flex_1mm_printed.jpg)

This is an OpenSCAD library for generating 3D prints of tightly woven fabrics. I was inspired by the many chainmail patterns I had seen, and started wondering what it would take to generate a woven fabric pattern. There are three weave patterns I came up with. One is a flat classic fabric weave with sinusoidal waves in the z direction. The second is a crossed pattern of right handed and left-handed helices where each helix always cross the others at a right angle. The third pattern has interlocking helices traveling only in the x direction, resulting in a tightly woven fabric pattern that flexes freely in the y direction without even bending the plastic. (This last pattern might work very well for bracelets, as one example.)

Fabric samples can be created and customized in the OpenSCAD customizer. But probably for most interesting uses this will be a component of other designs. The useful API functions for use in your own OpenSCAD routines are as follows:

```openscad
// Creates a flat fabric weave with overall fabric dimensions of x_len by
// y_len.  Each thread has a diameter of diam, and the threads print with a
// minimum distance between each other of approximately clearance.
module MakeFlatFabric(x_len, y_len, diam, clearance)

// Creates a helical/counterhelical fabric weave with overall fabric dimensions
// of x_len by y_len.  Each thread has a diameter of diam, and the threads
// print with a minimum distance between each other of approximately clearance.
module MakeHelicalFabric(x_len, y_len, diam, clearance)

// Creates an interlocking x-oriented helical weave with overall fabric
// dimensions of x_len by y_len.  Each thread has a diameter of diam, and the
// threads print with a minimum distance between each other of approximately
// clearance.  This pattern naturally flexes and stretches well in the y
// direction as generated, while being more rigid in the x direction.
module MakeYFlexFabric(x_len, y_len, diam, clearance)
```

Version 2: More recent versions of OpenSCAD were able to detect and notify about some polyhedron errors at one edge of each thread, which were fixed for this version.

## Images

Flat weave wrapped around a pencil:

![Flat weave wrapped around a pencil](images/flat_weave_1mm_printed.jpg)

Helical and flat weaves with 1.5mm threads:

![Helical and flat weaves with 1.5mm threads](images/helical_and_straight_1.5mm.jpg)

Render of fabric_demo.stl:

![Render of fabric_demo.stl](images/fabric_demo.png)

Render of fabric_flat.stl:

![Render of fabric_flat.stl](images/fabric_flat.png)

Render of fabric_flat_large.stl:

![Render of fabric_flat_large.stl](images/fabric_flat_large.png)

Render of fabric_helical.stl:

![Render of fabric_helical.stl](images/fabric_helical.png)

Render of fabric_helical_large.stl:

![Render of fabric_helical_large.stl](images/fabric_helical_large.png)

Render of fabric_yflex.stl:

![Render of fabric_yflex.stl](images/fabric_yflex.png)

## Files

- [fabric.scad](fabric.scad)
- [fabric_demo.stl](fabric_demo.stl)
- [fabric_flat.stl](fabric_flat.stl)
- [fabric_flat_large.stl](fabric_flat_large.stl)
- [fabric_helical.stl](fabric_helical.stl)
- [fabric_helical_large.stl](fabric_helical_large.stl)
- [fabric_yflex.stl](fabric_yflex.stl)

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
