
"""
Implement e-step portion here
"""

function e_step(log_alpha, log_beta, log_Gamma, log_B)

    K, T = size(log_alpha)

    state_prob = zeros(K, T)
    transition_prob = zeros(K, K, T-1)
    loglik = log_sum_exp(log_alpha[:, T])

    for t in 1:T

        log_gamma = log_alpha[:, t] .+ log_beta[:, t] .- loglik

        state_prob[:, t] = exp.(log_gamma)

    end

    for t in 1:T-1

        log_xi = fill(-Inf, K, K)

        for i in 1:K
            for j in 1:K

                log_xi[i,j] =
                    log_alpha[i,t] +
                    log_Gamma[i,j] +
                    log_B[j,t+1] +
                    log_beta[j,t+1]

            end
        end

        normalizer = log_sum_exp(vec(log_xi))

        transition_prob[:,:,t] = exp.(log_xi .- normalizer)

    end

    return state_prob, transition_prob, loglik

end


