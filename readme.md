MatImage is a Matlab library for analysis and processing of digital images.
It contains functions for processing, analysis, and exploration of 2D, 3D, 
grayscale or color images. It is built as a complement to the Image Processing
Toolbox (IPT), and provides additional features as well as integration of IPT
functions into more elaborate functions.

<p align="center" width="100%">
  <img width="80%" src="doc/images/compo.png">
</p>

Official homepage for the MatImage project is http://github.com/mattools/matImage.
A [user manual](https://github.com/mattools/matImage/releases/download/v1.2.6/matImage-manual-1.2.6.pdf) is available.
A wiki is also provided in the [MatImage wiki](https://github.com/mattools/matImage/wiki "MatImage Wiki homepage") (work in progress...).

Installation
---
To install the library, with all sub-directories, run the script 'installMatImage.m'. 
This will add all required directories to the current path variable.

Some functions need the "MatGeom" library, also available on GitHub 
(http://github.com/mattools/matGeom)

Library organization
---

The library is organised into several modules.
* [imFilters](https://github.com/mattools/matImage/wiki/imFilters "imFilters Wiki page")       - Image filtering, some of them using kernel separability to enhance speed (smooth, enhance, gradient...)
* [imMeasures](https://github.com/mattools/matImage/wiki/imMeasures "imMeasures Wiki page")      - Measurement of various parameters in digital images (histogram, line profile, image value statistics...)
* [imStacks](https://github.com/mattools/matImage/wiki/imStacks "imStacks Wiki page")       - Functions for manipulation and display of 3D images. Contains also the functions "readstack" and "savestack" for import/export of 3D image data.
* [imRegions](https://github.com/mattools/matImage/wiki/imRegions "imRegions Wiki page")      - Processing and analysis of regions within 2D/3D label maps (equivalent ellipse / ellipsoid, geodesic diameter, largest inscribed disk / ball...)
* [imMinkowski](https://github.com/mattools/matImage/wiki/imMinkowski "imMinkowski Wiki page")     - Geometric measures (Surface area, Perimeter, mean breadth...) in 2D or 3D, with extension for quantification of microstructures (e.g. specific surface area)
* [imGeodesics](https://github.com/mattools/matImage/wiki/imGeodesics "imGeodesics Wiki page")     - Geodesic distance transform for 2D/3D binary images
* [imGranulometry](https://github.com/mattools/matImage/wiki/imGranulometry "imGranulometry Wiki page")  - Computation of gray-level granulometry curves with mathematical morphology
* [imShapes](https://github.com/mattools/matImage/wiki/imShapes "imShapes Wiki page")        - Generation of phantom images representing geometric shapes in 2D (disks, squares, ellipses, lunes, polar shapes...) or 3D (cubes, ellipsoids, cylinders, torus...), or random tessellations (such as Voronoi Diagrams)

A more specific help is provided in each module directory.



