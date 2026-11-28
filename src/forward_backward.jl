include("emission.jl")

# forward-backward algorithm


# TODO : make steps and turns into kwarg arg equivalent 
function forward(hmm::BasicHMM, steps::Vector{Float64}, turns::Vector{Float64})

    # Number of hideen states 
    num_hidden_state = length(hmm.states)

    # number of observations 
    num_observations = length(steps)

    if length(steps) == 0 
        throw(ArgumentError("Error : Number of observations cannot be empty"))
    end 

    # make emission likelihood 
    emission_matrix = emission_likelihood(hmm, steps, turns)

    # forward prob matrix 
    alpha = zeros(num_hidden_state, num_observations)

    # initial prob 
    alpha[:, 1] = hmm.initial_probability .* emission_matrix[:, 1]

    for t in 2:num_observations
        alpha[:, t] = emission_matrix[:, t] .* (hmm.transition_matrix' * alpha[:, t-1])
    end 


    return alpha 





end


# TODO : make steps and turns into kward arg equivalent 
#
function backward(hmm::BasicHMM, steps::Vector{Float64}, turns::Vector{Float64})

    num_hidden_state = length(hmm.states)
    num_observations = length(steps)

    emission_matrix = emission_likelihood(hmm, steps, turns)
    beta = zeros(num_hidden_state, num_observations)

    beta[:, num_observations] .= 1.0 


    for t in (num_observations -1):-1:1 
        beta[:, t] = hmm.transition_matrix * (emission_matrix[:, t+1] .* beta[:, t+1])
    end 

    return beta 

end




