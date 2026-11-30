#set page(paper: "a4", margin: 2.5cm)
#set text(font: "Liberation Sans", size: 11pt)

= Ray Tracing In One Weekend Notes

== 4. Rays, a Simple Camera, and Background

=== 4.1 The ray Class

In this project, rays are cast from a camera origin through pixels into a 3D viewport. The primary ray equation is defined as:

$ P(t) = bold(A) + t bold(B) $

where $t$ represents the scalar distance along the ray.

#image("../figures/linear-interpolation.jpg", width: 50%)

=== 4.2 Sending Rays Into the Scene

#quote(block: true, quotes: true)[
    At its core, a ray tracer sends rays through pixels and computes the color seen in the direction of those rays.
]

Steps:
1. Calculate the ray from the “eye” through the pixel,
2. Determine which objects the ray intersects, and
3. Compute a color for the closest intersection point.

Vocabulary:
- aspect ratio: width : height
- viewport: a virtual rectangle in the 3D world that contains the grid of image pixel locations
- pixel spacing: the distance between two adjacent pixels
- camera center (aka eye point): a point in 3D space from which all scene rays will originate
- focal point: the distance between the viewport and the camera center point
- right-handed coordinates: y-axis goes up, x-axis goes to the right, and negative z-axis points in the viewing direction
- inset: shifted inward away from the outer edges
- unit vector: a vector with a magnitude of 1.0

$bold("Right-handed coordinates diagram")$
#image("../figures/camera-geometry.jpg", width: 50%)
The vector from the camera center to the viewport center will be perpendicular to the viewport.

#image("../figures/viewport-and-pixel-grid.jpg", width: 50%)
Right-handed coordinates conflicts with our image coordinates.
So in our image coordinates, the y-axis is inverted: y increases going down the image.
The pixel grid is inset from the viewport edges by half the pixel-to-pixel distance.

Variables:
- Q: the viewport upper left corner
- $V_u$: the viewport vector along the x-axis
- $V_v$: the viewport vector along the y-axis
- Δu and Δv: pixel delta vectors

$bold("Linear interpolation (aka lerp)")$

Formula to linearly scale 0.0 ≤ a ≤ 1.0
$ "blended Value" = (1 - a) dot.op "start Value" + a dot.op "end Value" $
where $a$ represents the interpolation weight

When a = 1.0, color is blue.
When a = 0.0, color is white.
In between, blue and white are blended.

$bold("Rendering a blue-to-white gradient")$
```cpp
color ray_color(const ray& r) {
     // direction of the unit vector
    vec3 unit_direction = unit_vector(r.direction());
    // interpolation weight
    // unit-direction.y ranges from -1.0 to 1.0
    // multiplying by 0.5 and adding 1.0 shifts that into 0.0 to 1.0 range
    auto a = 0.5*(unit_direction.y() + 1.0);
     // linear interpolation formula for white and blue
    return (1.0-a)*color(1.0, 1.0, 1.0) + a*color(0.5, 0.7, 1.0);
}
```
This produces a blue-to-white gradient depending on ray Y coordinate