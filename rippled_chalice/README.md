# Customizable Rippled Chalice / Vase

![Render of ripple_chalice.stl](images/ripple_chalice.png)

This design is a rippled chalice, which could hold a drink with a safe material, or it could serve as a vase. The design is a demonstration of the axial plotting mode of my function plotting library, which allows rendering arbitrary functions to form the surfaces of objects.

Aside from the work done by the library, most of the code volume is just some trickery to round out the lip at the top. The code sections for the general chalice shape and for the ornate outer surface are actually quite simple and would be easy to adjust arbitrarily with a different functional shape, so interesting derivatives should be quite straightforward.

The parameters of the existing functions can be customized in the OpenSCAD customizer.

Note: The `ripple_chalice.scad` file uses my [plotting library](https://github.com/rcolyer/plot-function).

## Files

- [ripple_chalice.scad](ripple_chalice.scad)
- [ripple_chalice_customizer_version.scad](ripple_chalice_customizer_version.scad)
- [ripple_chalice.stl](ripple_chalice.stl)

Requires [plot_function.scad](https://github.com/rcolyer/plot-function), placed in the same directory or in your OpenSCAD library folder. The `ripple_chalice_customizer_version.scad` file is self-contained and does not need it.

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
