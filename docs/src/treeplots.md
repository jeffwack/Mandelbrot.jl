# Tree Plot Gallery

Two ways to visualize the same Hubbard tree.

## ``1/7`` (internal address ``[1,3]``)

```@example treeplots
using CairoMakie, BrotViz, Mandelbrot

fig = Figure(size=(600, 300))
ax1 = Axis(fig[1,1], title="Embedded")
embeddedtreeplot!(ax1, 1//7)
limits!(ax1, -2, 2, -2, 2)
generationtreeplot!(Axis(fig[1,2], title="Generation"), 1//7)
fig
```

## ``3/15`` (internal address ``[1,3,4]``)

```@example treeplots
fig = Figure(size=(600, 300))
ax1 = Axis(fig[1,1], title="Embedded")
embeddedtreeplot!(ax1, 3//15)
limits!(ax1, -2, 2, -2, 2)
generationtreeplot!(Axis(fig[1,2], title="Generation"), 3//15)
fig
```

## ``12/31`` (internal address ``[1,2,5]``)

```@example treeplots
fig = Figure(size=(600, 300))
ax1 = Axis(fig[1,1], title="Embedded")
embeddedtreeplot!(ax1, 12//31)
limits!(ax1, -2, 2, -2, 2)
generationtreeplot!(Axis(fig[1,2], title="Generation"), 12//31)
fig
```

## Hubbard trees with special properties

### Is non-admissible
$1 \rightarrow 2 \rightarrow 4 \rightarrow 5 \rightarrow 6$

### contains a non-fixed periodic branch point
$\theta = \frac{12}{31}$

$1 \rightarrow 2 \rightarrow 5$

```@example treeplots
fig, ax = embeddedtreeplot(12//31)
fig
```

### contains a branch point between the critical point and the critical value which is periodic and non-characteristic
$1 \rightarrow 2 \rightarrow 6 \rightarrow 11$

### contains two characteristic cycles
$1 \rightarrow 3 \rightarrow 7$

$\theta = \frac{19}{127}$

```@example treeplots
fig, ax = embeddedtreeplot(19//127)
fig
```

### has beta and minus beta attached to a non-leaf
$\theta = \frac{5}{31}$

```@example treeplots
fig, ax = embeddedtreeplot(5//31)
fig
```

### Has preperiodic branch points
$\theta = \frac{2}{9}$

### Has branch points which map to a non-characteristic periodic point before a characteristic point
$\theta = \frac{7}{19}$
