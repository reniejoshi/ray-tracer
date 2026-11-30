#set page(paper: "a4", margin: 2.5cm)
#set text(font: "Liberation Sans", size: 11pt)

= Ray Tracing In One Weekend Notes

== 4. Rays, a Simple Camera, and Background

=== 4.1 The ray Class

In this project, rays are cast from a camera origin through pixels into a 3D viewport. The primary ray equation is defined as:

$ P(t) = bold(A) + t bold(B) $

where $t$ represents the scalar distance along the ray.

#image("../figures/linear-interpolation.jpg")