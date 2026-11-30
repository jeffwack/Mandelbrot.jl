# Mandelbrot.jl

## Package Features
```mermaid
flowchart TD
    RA["Rational angle"]
    AIA["Angled internal address"]
    IA["Internal address"]
    KS["Kneading sequence"]
    CHT["Combinatorial Hubbard tree"]
    OHT["Oriented Hubbard tree"]
    OP["Orbit portrait<br/>(angles of every vertex)"]
    CA["Companion angles<br/>(minor leaf)"]
    SS["Standard spider"]
    CP["Center parameter"]
    ER["Dynamic rays"]
    LP["Ray landing points"]
    EVHT["Embedded vertex Hubbard tree"]
    EHT["Embedded Hubbard tree"]

    RA -- AngledInternalAddress --> AIA
    RA -- InternalAddress --> IA
    RA -- KneadingSequence --> KS
    AIA -- "drop the angles" --> IA
    IA -- KneadingSequence --> KS
    KS -- InternalAddress --> IA
    KS -- HubbardTree --> CHT
    CHT --> OHT
    AIA -- OrientedHubbardTree --> OHT
    OHT -- allanglesof --> OP
    OHT -- criticalanglesof --> CA
    CA -- Rational --> RA
    RA -- standardspider --> SS
    SS -- parameter --> CP
    OP -- dynamicrays --> ER
    CP -- dynamicrays --> ER
    ER --> LP
    LP --> EVHT
    CP -- "critical orbit" --> EVHT
    OHT --> EVHT
    EVHT -- "refinetree!" --> EHT

    CP ==> JS(["Julia set"])
    ER ==> ERout(["External rays"])
    EHT ==> HTout(["Hubbard tree"])
```

## Related Work

- [Hubbard-tree-automata](https://github.com/evsmath/Hubbard-tree-automata/tree/main)
- [Mandel](https://www.mndynamics.com/indexp.html)
- [mathr.co.uk m-code](https://mathr.co.uk/web/m-code.html)


