## Function Documentation

### Sequences

```@docs
Sequence
shift
prepend
orbit
```

### Angles and kneading sequences

```@docs
BinaryExpansion
KneadingSequence
```

### Internal addresses

```@docs
InternalAddress
AngledInternalAddress
```

### Hubbard trees

```@docs
HubbardTree
leafvertices
edgevertices
branchvertices
OrientedHubbardTree
characteristicset
criticalanglesof
EmbeddedHubbardTree
```

### Spider algorithm

```@docs
parameter
```

## Source File Dependencies

```@mermaid
flowchart TD
    Seq["Sequences.jl"]
    KS["KneadingSequence.jl"]
    IA["InternalAddress.jl"]
    G["Graphs.jl"]
    HT["HubbardTrees.jl"]
    OT["orienttrees.jl"]
    SF["spiderfuncs.jl"]
    DR["dynamicrays.jl"]
    SM["spidermap.jl"]
    ET["embedtrees.jl"]

    Seq --> KS
    KS --> IA
    Seq --> G
    G --> HT
    IA --> HT
    HT -. findone .-> G
    HT --> OT
    KS --> DR
    SF --> DR
    SF --> SM
    DR -- goestoidx --> SM
    OT --> ET
    SM --> ET
    DR --> ET
```
