
"""
Implement baum-welch algorithm

"""

function e_step(alpha, beta, transition_matrix, emission_matrix)
    #num_iteration = length(alpha)
    num_states = size(alpha, 1)
    num_observations = size(alpha, 2)

    state_prob = zeros(num_states, num_observations)
    transition_prob = zeros(num_states, num_states, num_observations-1)

     #state posterior
    for t in 1:num_observations
        state_prob[:, t] = (alpha[:, t] .* beta[:, t]) ./ sum(alpha[:, t] .* beta[:, t])
    end

    #transition posterior (xi)
    for t in 1:num_observations-1
        numerator = zeros(num_states, num_states)

        for i in 1:num_states
            for j in 1:num_states
      
                numerator[i, j] = alpha[i, t] * transition_matrix[i, j] * emission_matrix[j, t+1] * beta[j, t+1]
            end
        end

        transition_prob[:, :, t] = numerator ./ sum(numerator)
    end


    return state_prob, transition_prob

end


function m_step(state_prob, transition_prob, steps, turns)

    num_states = size(state_prob, 1)
    num_observations = size(state_prob, 2)
    initial_state_prob = state_prob[:, 1]
    transition_matrix = zeros(num_states, num_states)

    for i in 1:num_states
        for j in 1:num_states
        
            transition_matrix[i, j] = sum(transition_prob[i, j, :])
        end

        transition_matrix[i, :] ./= sum(transition_matrix[i, :])
    end

    mu_steps = zeros(num_states)
    mu_turns = zeros(num_states)

    for i in 1:num_states
        mu_steps[i] = sum(state_prob[i, :] .* steps) / sum(state_prob[i, :])
        mu_turns[i] = sum(state_prob[i, :] .* turns) / sum(state_prob[i, :])
    end

    return initial_state_prob, transition_matrix, mu_steps, mu_turns
end







