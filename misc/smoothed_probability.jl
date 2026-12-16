include("logspace.jl")


"""
smoothed probabilities

combine past and future evidence for single
posterior distribution over hidden states
at every time step
"""


function smoothed_prob(log_alpha, log_beta)

    num_rows, num_cols = size(log_alpha)

    log_likelihood = log_sum_exp(log_alpha[:, num_cols])

    log_gamma = log_alpha + log_beta .- log_likelihood

    gamma = exp.(log_gamma)

    return gamma, log_likelihood
end




