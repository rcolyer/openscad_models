# Idler Pulley Bearing, Prints Fully Assembled

![Printed bearing mounted with a belt](images/idler_pulley_bearing_mounted.jpg)

This is a fully parameterized all-plastic bearing for use as an idler pulley which prints fully assembled. The provided stl file works with GT2 belts, but the OpenSCAD script should be easily adjustable for other sizes.

I created this just to see if it could be done. I think it is sufficiently stable and sturdy that you could use it successfully on a printer and get adequate results. It rolls very smoothly, but it does not achieve the rigid stability of a well machined metal part. There is a bit of axial wobble that is a necessary consequence of leaving enough clearance for the part to print without fusing. The OpenSCAD script attempts to estimate the amount of this wobble for the given parameters.

It is necessary to calibrate your printer before printing this, with particular attention to the effective extrusion width and extrusion rate. Errors in calibration will cause the bearing to fuse. The included stl file is for 0.5mm clearance, and there is an extra stl file for a looser bearing with 0.6mm clearance.

I obtained similarly shaped metal bearings with rims for $2.20 each, while this fully printed piece requires about $0.03 worth of plastic. Perhaps someone out there has a use which will benefit from that cost difference.

## Images

Render of idler_bearing.stl:

![Render of idler_bearing.stl](images/idler_bearing.png)

Render of idler_bearing_0.6.stl:

![Render of idler_bearing_0.6.stl](images/idler_bearing_0.6.png)

## Files

- [idler_bearing.scad](idler_bearing.scad)
- [idler_bearing.stl](idler_bearing.stl)
- [idler_bearing_0.6.stl](idler_bearing_0.6.stl)

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
