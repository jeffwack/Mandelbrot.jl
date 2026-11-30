# Hubbard Trees

The Hubbard tree is a description of the dynamics of a quadratic polynomial

Topological, embedded perspective: Take a Julia set with finite critical orbit. The Hubbard tree is the minimal tree containing all the critical points, and the dynamics of the tree are given by restricting the function on the plane to the tree.

Combinatorial perspective: Given a kneading sequence, the Hubbard tree can be defined using the triod map

Implementation: The tree is stored as an adjacency dictionary, holding the critical point, its forward images, and branch points.

```@example htree
using CairoMakie, BrotViz, Mandelbrot
fig, ax = embeddedtreeplot(1//7)
fig
```

```@example htree
fig, ax = generationtreeplot(1//7)
fig
```

