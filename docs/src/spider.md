# Spider Algorithm

The spider algorithm [Hubbard_Schleicher_1995](@cite) describes an algorithm to find, for any
given angle `θ`, a complex parameter `c` such that `f_c(z)` has dynamics which correspond
precisely to the dynamics of `θ` under doubling. It works by iterating a "spider" — a collection
of legs connecting the points of the critical orbit to infinity — until convergence.

## ``2/9``

```@example spider
using Mandelbrot
using BrotViz
using CairoMakie

angle = 2//9
S0 = Mandelbrot.standardspider(angle)
list = Mandelbrot.spideriterates(S0, 20)

fig = Figure()
ax = Axis(fig[1, 1])

record(fig, "spider_2_9.gif", 1:20; framerate=3) do i
    empty!(ax)
    spiderplot!(ax, list[i])
end
nothing # hide
```

![Spider algorithm for 2/9](spider_2_9.gif)

```@example standardspider
using Mandelbrot
using BrotViz
using CairoMakie

theta = 9//56
S = Mandelbrot.standardspider(theta)

fig = Figure()
ax = Axis(fig[1,1])

spiderplot!(ax,S)

fig
```

## References

```@bibliography
Pages = [@__FILE__]
Canonical = false
```

