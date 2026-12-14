using DataFrames

function transition_matrix(df, observations::Vector{String})

    n_states = length(observations)
    counts = zeros(n_states, n_states)

    # map states to matrix indices
    state_index = Dict(
                       s => i for (i,s) in enumerate(observations)
                      )

    #println(state_index)
    #
    #

    # count consecutive transitions
    for t in 1:length(df)-1
        i = state_index[df[t]]
        j = state_index[df[t+1]]

        counts[i, j] += 1
    end

    P = zeros(Float64, n_states, n_states)

    for i in 1:n_states
        total = sum(counts[i, :])

        if total > 0
            P[i, :] = counts[i, :] ./ total
        end
    end

    return P


end


function qlogit(p::Float64)
    return log(p/(1-p))
end

function plogit(p::Float64)
    return exp(p)/(1+exp(p))
end

function count_observations(df::DataFrame, observations::Vector{String}, column::Int)

    data = df[!, column]

    counts = Dict(
                  obs => count(x -> x == obs, data)
                  for obs in observations
                 )

    return counts

end






