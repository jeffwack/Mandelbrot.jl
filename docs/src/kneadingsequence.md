# Kneading Sequences

## Binary expansion

Consider the binary expansion of a fraction between 0 and 1. 
```@example seq
using Mandelbrot
BinaryExpansion(3//10)
```

We will interpret these fractions as angles, measured in full turns, so that $\frac{1}{4}$ corresponds to 90 degrees, etc.
We can interpret this sequence of digits as an itinerary describing the dynamics of this angle under repeated doubling.
To do this we first divide the circle into two halves labeled by '0' and '1'.

```math
\left[ 0,1/2 \right) \rightarrow 0 ;
\left[ 1/2, 1 \right) \rightarrow 1
```

We compute the orbit of our angle by iteratively doubling.

```@example seq
orbit(3//10)
```

```math
3/10 \rightarrow 3/5 \rightarrow 1/5 \rightarrow 2/5 \rightarrow 4/5 \rightarrow 3/5 \rightarrow...
```

Since we are dealing with angles, we take all fractions modulo 1, so that $6/5 = 1/5$ and $8/5 = 3/5$.
We then assign each angle to the symbol corresponding to the interval it lies in. 

Notice that doubling an angle corresponds to shifting its binary expansion by one digit.

## Correspondence to the Mandelbrot Set 

We can begin to understand the structure of the Mandelbrot set by considering the behavior of our
function `z -> z^2 + c,` which we will refer to as `f_c(z),` at infinity. Intuitively, at
infinity the `+ c` displacement is irrelevant, and the act of squaring a complex number reduces to
doubling its angle once we consider all sufficiently large radii to be equivalent. Thus, at
infinity, all the maps `f_c(z)` in our family behave like the simpler map `f_0(z),` whose
dynamics are fully captured by angle doubling ` θ → 2*θ mod 1 ` when we only consider the angle of
each iterate. In order to best understand this correspondence we introduce the kneading sequence,
which can be thought of as an alternative sequence of symbols to encode an angle with.

## Kneading sequences

A kneading sequence is an infinite sequence of symbols from the set $\{A,B,*\}$. This sequence
encodes the itinerary of an angle $\theta$ under the doubling map, where $A$ denotes the
interval $(\frac{\theta}{2},\frac{\theta+1}{2})$, $B$ the interval
$(\frac{\theta+1}{2},\frac{\theta}{2})$, and $*$ is a kind of wildcard, assigned
to the angles which fall exactly in the set
$\{\frac{\theta+1}{2},\frac{\theta}{2}\}$.

```@example seq
KneadingSequence(4//15)
```
