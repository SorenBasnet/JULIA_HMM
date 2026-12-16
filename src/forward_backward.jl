include("emission.jl")
include("logspace.jl")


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



# TODO : make steps and turns into kwarg arg equivalent
#function log_forward(hmm::BasicHMM, AbstractVector, turns::AbstractVector)
#
#    # Number of hideen states
#    num_hidden_state = length(hmm.states)
#
#    # number of observations
#    num_observations = length(steps)
#
#    if length(steps) == 0
#        throw(ArgumentError("Error : Number of observations cannot be empty"))
#    end
#
#    # make emission likelihood
#    log_emission_matrix = log_emission_likelihood(hmm, steps, turns)
#
#    log_transition_matrix = log.(hmm.transition_matrix)
#
#    # initial prob matrix
#    log_pi = log.(hmm.initial_probability)
#
#    log_alpha = fill(-Inf, num_hidden_state, num_observations)
#
#    # initialization
#
#    for j in 1:num_hidden_state
#        #log_alpha[j, 1] = log_pi[j] + log_emission_matrix[j] + log_transition_matrix[j ,1]
#        log_alpha[j, 1] = log_pi[j] + log_emission_matrix[j,1]
#
#    end
#
#
#    for t in 2:num_observations
#        for j in 1:num_hidden_state
#
#            candidates = [
#                log_alpha[i, t-1] + log_transition_matrix[i, j]
#                for i in 1:num_hidden_state
#            ]
#
#            log_alpha[j, t] = log_emission_matrix[j, t] + log_sum_exp(candidates)
#
#        end
#    end
#
#    return log_alpha
#
#end


function log_forward(
    hmm::BasicHMM,
    steps::AbstractVector,
    turns::AbstractVector
)

    num_hidden_state = length(hmm.states)
    num_observations = length(steps)

    if length(steps) != length(turns)
        throw(ArgumentError("Steps and turns must have equal lengths"))
    end

    if num_observations == 0
        throw(ArgumentError("Number of observations cannot be empty"))
    end

    log_emission_matrix = log_emission_likelihood(hmm, steps, turns)
    log_transition_matrix = log.(hmm.transition_matrix)
    log_pi = log.(hmm.initial_probability)

    log_alpha = fill(-Inf, num_hidden_state, num_observations)

    for j in 1:num_hidden_state
        log_alpha[j, 1] = log_pi[j] + log_emission_matrix[j, 1]
    end

    for t in 2:num_observations
        for j in 1:num_hidden_state

            candidates = [
                log_alpha[i, t-1] + log_transition_matrix[i, j]
                for i in 1:num_hidden_state
            ]

            log_alpha[j, t] =
                log_emission_matrix[j, t] + log_sum_exp(candidates)
        end
    end

    return log_alpha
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


# TODO : make steps and turns into kward arg equivalent
#
function log_backward(
        hmm::BasicHMM,
    steps::AbstractVector,
    turns::AbstractVector)


    num_hidden_state = length(hmm.states)
    num_observations = length(steps)

    log_emission_matrix = log_emission_likelihood(hmm, steps, turns)
    log_transition_matrix = log.(hmm.transition_matrix)

    log_beta = fill(-Inf, num_hidden_state, num_observations)

    #beta = zeros(num_hidden_state, num_observations)

    #beta[:, num_observations] .= 1.0
    #

    log_beta[:, num_observations] .= 0.0




    for t in (num_observations-1):-1:1
        #beta[:, t] = hmm.transition_matrix * (emission_matrix[:, t+1] .* beta[:, t+1])

        for i in 1:num_hidden_state

            candidates = [
                log_transition_matrix[i, j] +
                log_emission_matrix[j, t+1] +
                log_beta[j, t+1]
                for j in 1:num_hidden_state
            ]

            log_beta[i, t] = log_sum_exp(candidates)
        end

    end

    return log_beta

end





