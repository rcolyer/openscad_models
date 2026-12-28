# Twist-on Paper Towel Holder with Rod

![Holder mounted on a wall](images/paper_towel_holder_mounted.jpg)

This is a paper towel holder with an included printed rod and easy twist-on loading. The rod goes all the way through so the paper towels are held securely while rotating freely (in contrast to the squeeze-grip holders). The left or right (your choice) side of the paper towel holder has a plastic tab that you twist half a turn with your fingers to slide out the rod and exchange the paper towels.

Since this is for standard paper towels which are approximately 28 centimeters long, I solved the rod printing problem by putting some modules for extendable threaded rods in my [threading library](https://github.com/rcolyer/threads-scad), which allow the rod to be printed in pieces and threaded together. Two pieces were enough for my printer's 175mm maximum height, but the OpenSCAD file has parameters and instructions for making the rod segments much shorter.

The mounting holes are cleared for M5, but should also work fine with M4, #8, or #10 screws. The four mounting holes should be placed about 24cm apart horizontally, and 3cm apart vertically. Measure twice, make holes once, and use drywall anchors if mounting into drywall. Leave clearance on either the left or the right for sliding the rod out to exchange the paper towels. The mounts are vertically symmetric, so you can flip the twisting end, mount #1, to either side. Very quiet rolling can be achieved by placing a small strip of masking tape around the passive end of the rod where it enters mount #2.

## Images

Holder with paper towels:

![Holder with paper towels](images/paper_towel_holder_in_use.jpg)

Printed pieces:

![Printed pieces](images/paper_towel_holder_printed.jpg)

Render of PaperTowelMounts.stl:

![Render of PaperTowelMounts.stl](images/PaperTowelMounts.png)

Render of PaperTowelMount1.stl:

![Render of PaperTowelMount1.stl](images/PaperTowelMount1.png)

Render of PaperTowelMount2.stl:

![Render of PaperTowelMount2.stl](images/PaperTowelMount2.png)

Render of PaperTowelRod.stl:

![Render of PaperTowelRod.stl](images/PaperTowelRod.png)

Render of PaperTowelRod1.stl:

![Render of PaperTowelRod1.stl](images/PaperTowelRod1.png)

Render of PaperTowelRod2.stl:

![Render of PaperTowelRod2.stl](images/PaperTowelRod2.png)

## Files

- [PaperTowelMounts.scad](PaperTowelMounts.scad)
- [PaperTowelRod.scad](PaperTowelRod.scad)
- [PaperTowelMounts.stl](PaperTowelMounts.stl)
- [PaperTowelMount1.stl](PaperTowelMount1.stl)
- [PaperTowelMount2.stl](PaperTowelMount2.stl)
- [PaperTowelRod.stl](PaperTowelRod.stl)
- [PaperTowelRod1.stl](PaperTowelRod1.stl)
- [PaperTowelRod2.stl](PaperTowelRod2.stl)

Requires [threads.scad](https://github.com/rcolyer/threads-scad), placed in the same directory or in your OpenSCAD library folder.

## License

Released with [CC0](https://creativecommons.org/publicdomain/zero/1.0/) into the public domain.

[Back to the full collection](../README.md)
