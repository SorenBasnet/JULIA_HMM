include("von_mises_distribution.jl")
using LinearAlgebra

#function m_step(state_prob, transition_prob,
#                steps, turns, states)
#
#    K = size(state_prob, 1)
#
#    # Update initial probabilities
#    δ_new = copy(state_prob[:, 1])
#
#    # Update transition matrix
#    Gamma_new = zeros(K, K)
#
#    for i in 1:K
#
#        denominator = sum(transition_prob[i, :, :])
#
#        if denominator > 0
#
#            for j in 1:K
#                Gamma_new[i,j] =
#                    sum(transition_prob[i,j,:]) / denominator
#            end
#
#        else
#            Gamma_new[i,:] .= 1/K
#        end
#
#    end
#
#    states_new = deepcopy(states)
#
#    for i in 1:K
#
#        λ, k, μ, γ = estimate_emission(
#            steps,
#            turns,
#            state_prob[i,:],
#            states[i]
#        )
#
#        states_new[i] = HiddenState(
#            state_name = states[i].state_name,
#            shape = k,
#            scale = λ,
#            μ = μ,
#            γ = γ
#        )
#
#    end
#
#    return δ_new, Gamma_new, states_new
#
#end


function m_step(state_prob, transition_prob, steps, turns, states)

    K = size(state_prob, 1)

    Gamma_new = zeros(K, K)

    for i in 1:K
        denominator = sum(transition_prob[i, :, :])

        if denominator > 0
            for j in 1:K
                Gamma_new[i, j] = sum(transition_prob[i, j, :]) / denominator
            end
        else
            Gamma_new[i, :] .= 1 / K
        end
    end

    δ_new = transpose(I - Gamma_new .+ 1.0) \ ones(K)

    states_new = deepcopy(states)

    for i in 1:K
        #λ, k, μ, κ = estimate_emission(
        #    steps,
        #    turns,
        #    state_prob[i, :],
        #    states[i]
        #)


        λ, k, μ, γ = estimate_emission(
            steps,
            turns,
            state_prob[i, :],
            states[i]
        )

        states_new[i] = HiddenState(
            state_name = states[i].state_name,
            shape = k,
            scale = λ,
            μ = μ,
            γ = γ
        )
    end

    return δ_new, Gamma_new, states_new
end
