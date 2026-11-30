# Introduction

[The Mandelbrot set](https://en.wikipedia.org/wiki/Mandelbrot_set) is well-known for exhibiting
complex structure despite being simple to define. We can see this property clearly when we look at
how few lines of code it takes to render depictions of the Mandelbrot set, as in this short script
adapted from [FedericoStra on Julia
Discourse](https://discourse.julialang.org/t/seven-lines-of-julia-examples-sought/50416/10)

```@example
using CairoMakie
function mandelbrot(c) 
    z = c
    for n in 1:300
        abs2(z) < 4 ? z = z^2 + c : return n
    end
    return 300
end
x, y = range(-0.65, -0.45; length=1600), range(0.51, 0.71; length=1600)
heatmap(x, y, -log.(mandelbrot.(x .+ y' .* im)); axis = (aspect = DataAspect(),))
```

In these few lines of code, there are only a few pieces of data:
- The maximum number of iterations, 300
- The function `z = z^2 + c` 
- The stopping condition `abs2(z) < 4` 
- The evenly spaced 1600x1600 grid with (-0.65,0.51) and (-0.45,0.71) as corners

And yet the picture has a striking fractal structure. Where is the structure of this image hiding
within those few lines of code? 
