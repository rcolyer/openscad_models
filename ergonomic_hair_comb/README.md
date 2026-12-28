# Ergonomic Hair Comb With Personalized Text

![Printed comb, current version](images/hair_comb_v2_printed.jpg)

How do you convince your kid to comb their hair? You put their name on a comb.

I was originally inspired by the comb by Daniel Martinez, but after trying it I decided to start over from scratch so I could include ergonomic smoothing into the parameters and modules from the beginning. Additionally I wanted to start over so I could more cleanly integrate a calculated head-shape curvature to the ends of the teeth, while still responding properly to parameterized sizing of the comb. I also made use of the integrated OpenSCAD (version 15.03 and higher) text writing features for the personalized label.

The final result is a fairly comfortable comb to hold. At that thinness, PLA gives just enough flex to work okay for this purpose. It might be interesting to try a variety of slightly more flexible plastics on this design, but I don't have them on hand at the moment.

Note: The OpenSCAD script can take a while to render. There are a lot of high polygon minkowski sums used to generate the smooth ergonomically friendly shapes to everything in the design. Every attempt I made to reduce this resulted in polygonal textures in the print that are discernible to touch. This results in about 24 minutes to render on my current system, but may vary on yours. I figure this is worth it to get the ideal shape before printing. If you don't care about personalized text, I've included an stl file with no words.

Update 2016-08-07: My kid pointed out that the corners of the original design were a little sharp due to the flattened sphere I used to generate the ends of the teeth, so I redid the teeth with a spherical tip approached at a parameterized angle. (The files here include this update, which is shown in the first photo and the rendered images.) The small spherical tip at the end of the comb's teeth also facilitates better parting of the hair. Also, if you can, I recommend printing this in PETG as the slight flexibility makes it a very nice material for this.

## Images

Printed comb, original version:

![Printed comb, original version](images/hair_comb_printed.jpg)

Render of HairComb.stl:

![Render of HairComb.stl](images/HairComb.png)

Render of HairComb_RyanColyer.stl:

![Render of HairComb_RyanColyer.stl](images/HairComb_RyanColyer.png)

## Files

- [HairComb.scad](HairComb.scad)
- [HairComb.stl](HairComb.stl)
- [HairComb_RyanColyer.stl](HairComb_RyanColyer.stl)

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
