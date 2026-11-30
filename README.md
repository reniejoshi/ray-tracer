# Ray Tracer
Implementation of Peter Shirley's RTIOW and RTTNW books in Rust (WIP)

### Resources

- [Ray Tracing In One Weekend website](https://raytracing.github.io/)
- [raytracing.github.io repository](https://github.com/RayTracing/raytracing.github.io/)
- [Ray Tracing In One Weekend book](https://raytracing.github.io/books/RayTracingInOneWeekend.html) (WIP)
- [Ray Tracing The Following Week book](https://raytracing.github.io/books/RayTracingTheNextWeek.html) (not started)

Inspiration: [nukkeldev/rtftwatfwir](https://github.com/nukkeldev/rtftwatfwir/)

### Notes

My personal notes from the ray tracing books:

- [Ray Tracing In One Weekend notes](docs/notes/ray-tracing-in-one-weekend.pdf) (WIP)
- Ray Tracing The Following Week notes (TBR)

### Running

Ray tracer:
```bash
cargo run > renders/image.ppm
```

Typst RTIOW notes recompile on save:
```bash
./watch-docs.sh
```

### Example renders

First PPM Image

<img src="docs/images/first-ppm-image.png" />

Blue to White Gradient

<img src="docs/images/blue-to-white-gradient.png" />

Mauve Sphere on Blue to White Gradient

<img src="docs/images/mauve-sphere-on-blue-to-white-gradient.png" />

Sphere Color According to its Normal Vectors

<img src="docs/images/sphere-colored-according-to-its-normal-vectors.png" />

### To-Do

- [x] Foundations & Output
    - [x] PPM image format generation and file streaming (Write)
    - [x] Custom Vec3 math library (operators, dot product, cross product, unit vectors)
    - [x] Ray struct and point evaluation (at)

- [x] Basic Rendering
    - [x] Camera setup and viewport calculations
    - [x] Background color gradient (blue-to-white linear interpolation)

- [x] Geometry & Shading
    - [x] Sphere intersection logic (quadratic formula solution)
    - [x] Surface normal vectors and normal-mapped shading

- [ ] Scene Architecture & Antialiasing
    - [ ] Multi-object support (Hittable trait and HittableList)
    - [ ] Multi-sample antialiasing (MSAA) for smooth edges
- [ ] Materials
    - [ ] Lambertian (diffuse) materials with random scatter
    - [ ] Metal (reflective) materials with fuzziness
    - [ ] Dielectric (glass) materials with refraction and Schlick approximation

- [ ] Camera Enhancements
    - [ ] Positionable camera (FOV, look-from, look-at)
    - [ ] Defocus blur (depth of field)

- [ ] Final Scene
    - [ ] The full cover scene with random small spheres and big glass/metal spheres
