struct Leaf
    a::Rational
    b::Rational
    #a is less than b and both are between zero and one
    function Leaf(x::Rational, y::Rational)
        return if x <= y
            new(x, y)
        else
            new(y, x)
        end
    end
end

import Base.==
function ==(x::Leaf, y::Leaf)
    return x.a == y.a && x.b == y.b
end

function double(leaf::Leaf)
    c = mod(leaf.a * 2, 1)
    d = mod(leaf.b * 2, 1)
    return Leaf(c, d)
end

function pre_images(leaf::Leaf, α)
    #assume that leaf[2] is counterclockwise of leaf[1]
    #always output pairs with the same orientation

    a = leaf.a / 2
    b = leaf.b / 2
    c = leaf.a / 2 + 1 // 2
    d = leaf.b / 2 + 1 // 2

    return if α / 2 <= a #then α/2<a<1/2
        if b < α / 2
            return [Leaf(a, d), Leaf(c, b)]
        else
            return [Leaf(a, b), Leaf(c, d)]
        end
    else #then 0<a<α/2
        if b < α / 2
            return [Leaf(a, b), Leaf(c, d)]
        else
            return [Leaf(a, d), Leaf(c, b)]
        end
    end
end

# Proposition II.4.5, page 69
function saturation(alpha; depth = 9)
    leaves = [[Leaf(alpha / 2, alpha / 2 + 1 // 2)]]
    for j in 1:depth
        children = copy(leaves[end])
        parents = vcat([pre_images(leaf, alpha) for leaf in children]...)
        push!(leaves, parents)
    end
    return leaves
end

function linked(X::Leaf, Y::Leaf)
    if X.b < Y.a
        return false
    elseif Y.b < X.a
        return false
    elseif X.a < Y.a && Y.a < X.b
        if Y.b < X.b
            return false
        else
            return true
        end
    elseif Y.a < X.a && X.a < Y.b
        if X.b < Y.b
            return false
        else
            return true
        end
    else
        error("you missed a case")
    end
end

function companion(angle::Rational)
    orb = orbit(double, angle)
    n = orb.period

    halfa = angle / 2
    halfb = angle / 2 + 1 // 2

    if halfa in orb.items
        theta = [halfb]
    elseif halfb in orb.items
        theta = [halfa]
    else
        error("Not a periodic angle")
    end

    criticalleaf = Leaf(halfa, halfb)

    for k in 2:n
        a = theta[k - 1] / 2
        b = theta[k - 1] / 2 + 1 // 2

        if ! linked(criticalleaf, Leaf(a, orb[n - k + 1]))
            push!(theta, a)
        elseif ! linked(criticalleaf, Leaf(b, orb[n - k + 1]))
            push!(theta, b)
        else
            error("one leaf should be unlinked")
        end
    end

    return angle + (theta[n] - angle) // (1 - 1 // (2^n))

end

function leaflength(theta::Rational)
    return abs(theta - companion(theta))
end

function minorleaf(theta::Rational)
    return Leaf(theta, companion(theta))
end
