"""
Building basic HMM structure :
    requires initial_probability
             transition_matrix
             states

# TODO : all should be extracted from dsc file

"""

struct BasicHMM

    # initial prob for the hidden states
    initial_probability::Vector{Float64}

    # state to state transition prob matrix
    transition_matrix::Matrix{Float64}

    # emission probabiliy from state
    states::Vector{HiddenState}

end
"""
initialize transition matrix based
off of source materials
"""

# diagonal elements of the transition matrix


function initialize_hmm()

    gamma_not = [0.8, 0.8]

    transition_matrix_inst = [
                         gamma_not[1] 1-gamma_not[1];
                         1-gamma_not[2] gamma_not[2]
                        ]

    initial_probability = [0.5, 0.5]

    states = [
              HiddenState(state_name = "State 1", shape=2.0, scale=1.5, μ=0.0, γ=0.2),

              HiddenState(state_name = "State 2", shape=1.0, scale=3.0, μ=0.0, γ=0.8)
             ]

    hmm = BasicHMM(initial_probability, transition_matrix_inst, states)

    return hmm

end








