module Mandelbrot

using IterTools,
    Primes

include("Sequences.jl")
export Sequence, shift, prepend

include("KneadingSequence.jl")
export BinaryExpansion, KneadingSequence, orbit

include("InternalAddress.jl")
export InternalAddress, AngledInternalAddress

include("Graphs.jl")
export leafvertices, edgevertices, branchvertices

include("HubbardTrees.jl")
export HubbardTree

include("orienttrees.jl")
export OrientedHubbardTree, characteristicset, criticalanglesof

include("dynamicrays.jl")
include("embedtrees.jl")
export EmbeddedHubbardTree

include("spiderfuncs.jl")
include("spidermap.jl")
export parameter

include("lamination.jl")
export Leaf, companion, saturation

end
