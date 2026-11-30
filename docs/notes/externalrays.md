# External rays, wake, and continuous map

External rays of the Mandelbrot set can be defined as the image of radial lines under the continuous
map from the exterior of the unit disk to the exterior of the Mandelbrot set. We see below external
rays from `9/31` to `10/31` on the exterior of the unit disk as well as the Mandelbrot set.

```@example
using CairoMakie, BrotViz
warm = RGBf(0.89, 0.34, 0.18)
box = (-0.65, -0.45, 0.51, 0.71)
angles, rays = parameterrayfan(9//31, 10//31; box, depth = 60, maxlevel = 20)
segments = [[cispi(2θ), 3cispi(2θ)] for θ in angles]
mid = cispi(2 * (9 // 31 + 10 // 31) / 2) * 1.15

fig = Figure(size = (1000, 1000))
# left: the exterior of the unit disk, with the external angles as radial segments;
# right: the same angles as parameter rays, for the whole set and the golf example
panes = [(fig[1, 1], :disk, 0.0im, 4.0, segments), (fig[2, 1], :disk, mid, 0.5, segments),
         (fig[1, 2], :M, -0.75 + 0.0im, 3.0, rays), (fig[2, 2], :M, -0.55 + 0.61im, 0.2, rays)]
for (pos, plane, center, zoom, fan) in panes
    ax = Axis(pos; aspect = DataAspect())
    decomposition!(alpha) = plane == :disk ?
        densedynamicraysplot!(ax, 0.0im, center, zoom; resolution = (800, 800),
            escape_radius = 10_000, interior_color = warm, alpha) :
        denseparameterraysplot!(ax, center, zoom; resolution = (800, 800),
            escape_radius = 10_000, interior_color = warm, alpha)
    decomposition!(1.0)
    rayfanplot!(ax, angles, fan; colorby = :random)
    decomposition!(0.2)
    limits!(ax, real(center) - zoom / 2, real(center) + zoom / 2,
        imag(center) - zoom / 2, imag(center) + zoom / 2)
    hidedecorations!(ax)
end
fig
```
