# Mandelbrot.jl

## Package Features
```mermaid
flowchart TD
    RA["Rational"]
    AIA["AngledInternalAddress"]
    IA["InternalAddress"]
    KS["KneadingSequence"]
    CHT["HubbardTree"]
    OHT["OrientedHubbardTree"]
    CP["parameter"]

    RA --> AIA
    RA --> IA
    RA --> KS
    AIA --> IA
    IA --> KS
    KS --> IA
    KS --> CHT
    CHT --> OHT
    AIA --> OHT
    RA -- spider --> CP
```

## Related Work

- [Hubbard-tree-automata](https://github.com/evsmath/Hubbard-tree-automata/tree/main)
- [Mandel](https://www.mndynamics.com/indexp.html)
- [mathr.co.uk m-code](https://mathr.co.uk/web/m-code.html)


