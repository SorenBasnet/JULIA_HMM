"""
Viterbi algorithm implementation here
"""


function viterbi(hmm::BasicHMM, steps::AbstractVector, turns::AbstractVector)

    K = length(hmm.states)
    T = length(steps)
    log_B = log_emission_likelihood(hmm, steps, turns)
    log_Gamma = log.(hmm.transition_matrix)
    log_delta = log.(hmm.initial_probability)
    delta_v = fill(-Inf, K, T)
    psi = zeros(Int, K, T)

    #initialization, t = 1
    for j in 1:K
        delta_v[j, 1] = log_delta[j] + log_B[j, 1]
    end

    for t in 2:T
        for j in 1:K
            best_score = -Inf
            best_prev_state = 1

            for i in 1:K
                score = delta_v[i, t - 1] + log_Gamma[i, j]
                if score > best_score
                    best_score = score
                    best_prev_state = i
                end
            end

            delta_v[j, t] = best_score + log_B[j, t]
            psi[j, t] = best_prev_state
        end
    end

    path = zeros(Int, T)
    best_path_logprob, path[T] = findmax(delta_v[:, T])

    for t in (T - 1):-1:1
        path[t] = psi[path[t + 1], t + 1]
    end

    state_labels = [hmm.states[s].state_name for s in path]

    return path, state_labels, best_path_logprob
end


function _initialization(initial_matrix_state, emission_matrix_state_observation)
    return initial_matrix_state * emission_matrix_state_observation
end

function _recursion(initial_matrix_state, emission_matrix_state_observation)
    return initial_matrix_state * emission_matrix_state_observation
end
