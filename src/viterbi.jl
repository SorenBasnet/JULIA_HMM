

"""
Implement viterbi algorithm here
"""

function viterbi(states, initial_matrix, transition_matrix, emission_matrix, observations)

    rows = length(observations)
    cols = length(states)

    prob = zeros(rows, cols)

    #prob = Dict{String, Float64}()
    #sizehint!(prob, rows)
    #for state in states
    #    prob[state] = zeros(rows)
    #end

    #prev = Matrix{Float64}(undef, rows, cols)
    #prev = Dict{String, Float64}()

    prev = zeros(Int, rows, cols)

    # initialization
    for j in 1:cols
        prob[1, j] = initial_matrix[j] * emission_matrix[j,1]
    end


    #winner_prob = -1
    #best_prob = ""
    #best_states = String[]

#
#    for state in states
#        prob[state][1] = _initialization(initial_matrix[state], emission_matrix[state][observations[1]])
#
#        if winner_prob == -1
#            best_prob = state
#            winner_prob = prob[state]
#        elseif winner_prob < prob[state]
#            winner_prob = prob[state]
#            best_prob = state
#        end
#    end
#
#    #println(prob)
#
#    #println(winner_prob)
#    println(best_prob)
#    best_state = best_prob
#    push!(best_states, best_state)
#
#    for observation in observations
#
#        #winner_prob = -1
#        #best_prob = ""
#
#        for state in states
#
#            prob[state] = _recursion(transition_matrix[observation][state], emission_matrix[state][observations[2]]) * prob[state]
#
#
#        end
#
#        best_state = states[argmax(prob)]
#        push!(best_states, best_state)
#
#    end
#
#    print(best_states)
#
    #recursion
    for t in 2:rows
        for j in 1:cols

            candidates = [
                prob[t-1, i] * transition_matrix[i, j]
                for i in 1:cols
            ]

            best_previous = argmax(candidates)

            prob[t, j] = candidates[best_previous] *
                          emission_matrix[j, t]

            prev[t, j] = best_previous
        end
    end

    # termination
    best_final_state = argmax(prob[rows, :])

    best_probability = prob[rows, best_final_state]

    # backtracking
    best_path = zeros(Int, rows)

    best_path[rows] = best_final_state

    for t in (rows-1):-1:1
        best_path[t] = prev[t+1, best_path[t+1]]
    end

    decoded_states = states[best_path]

    return decoded_states, best_probability

end



function _initialization(initial_matrix_state, emission_matrix_state_observation)
    return initial_matrix_state * emission_matrix_state_observation
end

function _recursion(initial_matrix_state, emission_matrix_state_observation)
    return initial_matrix_state * emission_matrix_state_observation
end

"""
initial_prob = Dict(
                    "Sad" => 0.6,
                    "Happy" => 0.4,
                   )


transition_prob_matrix = Dict(
                              "Sad" => Dict(
                                            "Sad" => 0.7,
                                            "Happy" => 0.3
                                           ),
                              "Fever" => Dict(
                                              "Sad" => 0.4,
                                              "Happy" => 0.6
                                             ),
                             )

emission_prob_matrix = Dict("Sad" => Dict("Red" => 0.1, "Green" => 0.4, "Blue" => 0.5),
                            "Happy" => Dict("Red" => 0.8, "Green" => 0.1, "Blue" => 0.1 ))

O = ["Red", "Green", "Blue"]
hidden_states = ["Sad", "Happy"]


viterbi(hidden_states, initial_prob, transition_prob_matrix, emission_prob_matrix, O)

"""

"""
states = ["Sad", "Happy"]

initial_matrix = [0.6, 0.4]

transition_matrix = [
    0.7 0.3;
    0.4 0.6
]

emission_matrix = [
    0.1 0.4 0.5;
    0.8 0.1 0.1
]

observations = ["Red", "Green", "Blue"]

result = viterbi(states, initial_matrix, transition_matrix, emission_matrix, observations)

println(result)

"""



