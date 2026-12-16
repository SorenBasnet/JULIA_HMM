using DataFrames
using Distributions

function transition_matrix(df, observations::Vector{String})

    n_states = length(observations)
    counts = zeros(n_states, n_states)

    # map states to matrix indices
    state_index = Dict(
                       s => i for (i,s) in enumerate(observations)
                      )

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

# hazard rates from Langrock and Zucchini paper 2011
# Parameters : r::Int is dwell time
function hazard_rates(dwell_time_distribution::DiscreteUnivariateDistribution, r::Int)

    cumulative_dist = cdf(dwell_time_distribution, r-1)

    if cumulative_dist < 1
        return pdf(dwell_time_distribution, r)/(1.0-cumulative_dist)
    elseif cumulative_dist == 1
        return 1.0

    end

end

function hsmm_transition_matrix(transition_matrix::Matrix{Float64}, hazards)

    N = size(transition_matrix, 1) # N from paper
    m = length.(hazards)

    #starting
    starts = cumsum(vcat(1, m[1:end-1]))


    #total states
    total_states = sum(m)

    # transition matrix
    B = zeros(total_states, total_states)

    for k in 1:N
        for r in 1:m[k]

            current = starts[k] + r - 1

            c = hazards[k][r]

            if r < m[k]
                B[current, current + 1] = 1 - c
            else
                B[current, current] = 1 - c
            end

            for j in 1:N
                if j != k
                    destination = starts[j]

                    B[current, destination] = A[k, j] * c
                end
            end


        end
    end

    return B

end






