

"""
this file addresses underflow of values
very small numbers cannot be represented
nicely by computers
"""

function log_sum_exp(x::Vector{Float64})

    if maximum(x) == -Inf
        return -Inf
    end

    return maximum(x) + log(sum(exp.(x .- maximum(x))))

end
