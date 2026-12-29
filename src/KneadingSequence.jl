struct KneadingSymbol{N}
    value::Int
    function KneadingSymbol{N}(value::Int) where {N}
        0 <= value <= N || error("Value must be in range [0, $N]")
        return new{N}(value)
    end
end

function Base.show(io::IO, s::KneadingSymbol{N}) where {N}
    k = s.value
    return if k == 0
        print(io, "*")
    else
        chars = Char[]
        while k > 0
            k, r = divrem(k - 1, 26)
            pushfirst!(chars, 'A' + r)
        end
        print(io, String(chars))
    end
end

#Separator is called by the Sequence show method
function separator(::Type{<:KneadingSymbol{N}}) where {N}
    if N > 26
        return " "
    else
        return ""
    end
end

"""
    KneadingSequence(θ::Rational)

The kneading sequence is a combinatorial description of the orbit of an angle under doubling, 
defined as the itinerary of ``θ`` with respect to the partition of the circle by ``θ/2`` and ``(θ+1)/2``
[Bruin_Kaffl_Schleicher_2009](@cite) (TreesBook, Definition 2.1).

# Examples
```jldoctest
julia> KneadingSequence(1//7)
|AA*|

julia> KneadingSequence(1//6)
A|AB|
```
"""
const KneadingSequence{N} = Sequence{KneadingSymbol{N}}

KneadingSequence(angle) = KneadingSequence{2}(angle)

function KneadingSequence{N}(angle) where {N}
    angle = mod(angle, 1)
    orb = orbit(x -> mod(N * x, 1), angle)
    return thetaitinerary(angle, orb, N)
end

function double(x)
    return mod(x * 2, 1)
end


"""
    orbit(f, x)

Return the forward orbit ``x, f(x), f(f(x)), …`` of `x` under `f`, as an eventually periodic
[`Sequence`](@ref). Iteration stops at the first repeated point.
"""
function orbit(f, x::T) where {T}
    items = T[]

    while !(x in items)
        push!(items, x)
        x = f(x)
    end

    preperiod = findfirst(y -> y == x, items) - 1

    return Sequence{T}(items, preperiod)
end

function thetaitinerary(theta, orb::Sequence, N)
    itinerary = KneadingSymbol{N}[]
    s = floor(Int, (N - 1) * mod(theta, 1))
    a = (theta + s) / N
    for angle in orb.items
        u = mod(N * (angle - a), N)
        if isinteger(u)
            push!(itinerary, KneadingSymbol{N}(0))
        else
            push!(itinerary, KneadingSymbol{N}(Int(floor(u)) + 1))
        end
    end

    return Sequence{KneadingSymbol{N}}(itinerary, orb.preperiod)
end


struct Digit{N} #<: Integer #not sure why I wanted this to be a subtype of integer
    value::Int
    function Digit{N}(value::Int) where {N}
        m = N - 1
        0 <= value < N || error("Value must be in range [0, $m]")
        return new{N}(value)
    end
end

Base.hash(d::Digit, h::UInt64) = hash(d.value, h)
Base.show(io::IO, d::Digit{N}) where {N} = print(io, string(d.value; base = N))
Base.Int(d::Digit) = d.value

separator(::Type{<:Digit}) = ""

function Base.isless(a::Digit{M}, b::Digit{N}) where {M, N}
    if M == N
        return Base.isless(Int(a), Int(b))
    else
        return error("can't compare Digit{$M} and Digit{$N}")
    end
end

"""
    BinaryExpansion(θ::Rational)

The binary expansion of an angle ``θ ∈ [0, 1)`` as a `Sequence`. This can be interpreted either as place-value representation of the angle, or as an itinerary of the angle under doubling.

# Examples
```jldoctest
julia> BinaryExpansion(1//6)
0|01|

julia> Rational(BinaryExpansion(1//6))
1//6
```
"""
const BinaryExpansion = Sequence{Digit{2}}

function Sequence{Digit{N}}(theta::Rational) where {N}
    orb = orbit(x -> mod(N * x, 1), mod(theta, 1))
    itinerary = Digit{N}[]

    for theta in orb.items
        push!(itinerary, Digit{N}(Int(floor(theta * N))))
    end

    return Sequence{Digit{N}}(itinerary, orb.preperiod)
end

function Base.isless(a::Sequence{Digit{N}}, b::Sequence{Digit{N}}) where {N}
    if a == b
        return false
    else
        ii = 1
        while a[ii] == b[ii]
            ii += 1
        end
        return isless(a[ii], b[ii])
    end
end


function Base.Rational(digits::Sequence{Digit{N}}) where {N}
    theta = BigInt(0)
    k = digits.period
    r = BigInt(1) // (BigInt(1) - (BigInt(1) // BigInt(N))^k)
    for (ii, digit) in enumerate(digits.items)
        if ii <= digits.preperiod
            theta += digit.value * (BigInt(1) // BigInt(N))^(ii)
        else
            theta += r * digit.value * (BigInt(1) // BigInt(N))^(ii)
        end
    end

    #this fix is for mapping 1 to 0
    theta = mod(theta, 1)

    if numerator(theta) <= typemax(Int) && denominator(theta) <= typemax(Int)
        return Rational{Int}(theta)
    else
        return theta
    end
end
