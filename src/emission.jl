#
# Contruct emission likelihood
#


include("weibull_pdf.jl")
include("wrapped_cauchy_distribution.jl")


struct HiddenState

    state_name::String

    #Weibull parameters
    shape::Float64
    scale::Float64

    #Cauchy
    μ::Float64
    γ::Float64

end

function emission_likelihood(hmm, steps::Vector, turns::Vector{Float64})

    n_hidden_states = length(hmm.states)
    n_observations = length(steps)

    emission_matrix = zeros(n_hidden_states, n_observations)

    for i in 1:n_hidden_states
        for t in 1:n_observations

            state = hmm.states[i]

            step_likelihood = weibull_pdf(state.shape, state.scale,steps[t])
            turn_likelihood = wrapped_cauchy_pdf(turns[t], state.μ, state.γ)
            emission_matrix[i, t] = step_likelihood * turn_likelihood
        end
    end

    return emission_matrix

end



function log_emission_likelihood(hmm, steps::Vector, turns::Vector{Float64})

    n_hidden_states = length(hmm.states)
    n_observations = length(steps)

    emission_matrix = zeros(n_hidden_states, n_observations)

    for i in 1:n_hidden_states
        for t in 1:n_observations

            state = hmm.states[i]

            step_likelihood = weibull_pdf(state.shape, state.scale,steps[t])
            turn_likelihood = wrapped_cauchy_pdf(turns[t], state.μ, state.γ)
            emission_matrix[i, t] = log(step_likelihood) * log(turn_likelihood)
        end
    end

    return emission_matrix

end



