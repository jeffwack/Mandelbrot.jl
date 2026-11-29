Generating pictures of Julia sets is much-beloved computational task. Gorgeous figures emerge from so few lines of code, and the fractal nature of the sets makes no number of pixels adequate. Instead, their insufficiency only begs for more computational power, a deeper and deeper zoom. 

Much has been said and written about Julia sets, and here are some of my favorite introductions.

[Holly Krieger - Numberphile](https://www.youtube.com/watch?v=oCkQ7WK7vuY)

```@example julia
using CairoMakie, BrotViz, Mandelbrot
fig, ax = juliasetplot(-0.3+0.0im, 2.0)
fig
```

```@example julia
fig, ax = juliasetplot(-0.7269+0.1889im, 1.5, binary_decomposition=true)
fig
```

```@example julia
fig, ax = juliasetplot(1//7, 2.0)
fig
```

## Dynamic Rays

Dynamic rays assign an external angle to every point of the exterior of a Julia set by conjugating the dynamics of $p_c$ to the squaring map $z \rightarrow z^2$. For connected Julia sets this conjugacy is provided by the [Riemann Mapping Theorem](https://en.wikipedia.org/wiki/Riemann_mapping_theorem), and we will restrict our attention to the case of connected Julia sets for this article.

We want to "walk in" rays from infinity, by running the dynamics backwards. The seed for this "ray growing" algorithm is a collection of ray segments with the structure of an orbit. 

Take any periodic angle (these are the angles with an odd denominator!), $\theta$. Let $Orb(\theta)$ denote the orbit of $\theta$

Other prerequisites:

Julia Set

```@example julia
S0 = Mandelbrot.standardspider(1//7)
fig = Figure()
ax = Axis(fig[1,1])
spiderplot!(ax, S0)
fig
```

```@example julia
EHT = EmbeddedHubbardTree(1//7)
rays = collect(values(EHT.rays))
fig, ax = plotrays(rays)
fig
```

```@example julia
c = parameter(1//7, 500)
fig, ax = dynamicraysplot(c, 1//7)
fig
```
