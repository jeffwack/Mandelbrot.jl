# Internal Addresses

Each hyperbolic component of the Mandelbrot set corresponds to a
pair of angles, and we can translate between angles and internal addresses, which are a
human-readable roadmap for locating a hyperbolic component within the Mandelbrot set.

We can imagine generating the internal address by making a sequence of guesses as to what the period
of a kneading sequence is. We will look at the sequence one term at a time and make the smallest
possible guess consistent with the amount of the sequence we have seen so far. The first term of the
internal address is always 1, corresponding to the guess that the sequence is constant. The second
term of the internal address is the smallest index of a term which is different from the first. 
Source: [Bruin_Kaffl_Schleicher_2011; Def 2.2](@cite)

## Angled Internal Addresses

Internal addresses specify kneading sequences, but kneading sequences do not uniquely specify
hyperbolic components. To distinguish between hyperbolic components we can use angled internal
addresses.

### Denominators of Angled Internal Addresses

These are determined uniquely by the un-angled internal address

### Numerators of Angled Internal Addresses

These can be chosen freely among the positive integers less than and coprime to the denominator

## Summary Table
```@example testinternaladdress
using CairoMakie, BrotViz, Mandelbrot
kneadingtable([1//3, 1//7,7//9])
```

## References

```@bibliography
Pages = [@__FILE__]
Canonical = false
```
