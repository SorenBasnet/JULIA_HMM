
function transition_matrix(n_states::Int)

    transition_matrix = zeros(n_states, n_states)

end


function qlogit(p::Float64)
    return log(p/(1-p))
end

function plogit(p::Float64)
    return exp(p)/1+exp(p)
end






