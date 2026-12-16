#
# contruct emission likelihood
#

include("weibull_pdf.jl")
include("wrapped_cauchy_distribution.jl")
include("hidden_state_structure.jl")
include("von_mises_distribution.jl")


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









function log_emission_likelihood(hmm, steps, turns)

    if length(steps) != length(turns)
        throw(ArgumentError("Steps and turns must be aligned"))
    end

    K = length(hmm.states)
    T = length(steps)

    log_B = zeros(K, T)

    for i in 1:K

        state = hmm.states[i]

        for t in 1:T

            # Both missing: identity emission
            if ismissing(steps[t]) && ismissing(turns[t])
                log_B[i,t] = 0.0
                continue
            end

            # Step likelihood
            step_ll = ismissing(steps[t]) ? 0.0 :
                log_weibull_pdf(
                    steps[t],
                    state.scale,
                    state.shape
                )

            # Turning angle likelihood
            turn_ll = ismissing(turns[t]) ? 0.0 :
                #log_von_mises(
                #    turns[t],
                #    state.μ,
                #    state.κ
                #)
                log_wrapped_cauchy_pdf(
                                       turns[t],
                                       state.μ,
                                       state.γ
                                      )

            log_B[i,t] = step_ll + turn_ll

        end
    end

    return log_B
end



