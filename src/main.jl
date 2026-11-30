include("hidden_state_structure.jl")

include("transition.jl")
include("emission.jl")
include("initialize_hmm.jl")
include("forward_backward.jl")
include("aic.jl")
include("bic.jl")
include("likelihood.jl")
include("logspace.jl")
include("smoothed_probability.jl")


hmm = initialize_hmm()

println(hmm.initial_probability)
println(hmm.transition_matrix)
println(hmm.states)

steps = [1.2, 2.5, 0.8, 1.7]
turns = [0.1, -0.4, 1.2, 0.5]

#alpha = forward(hmm, steps, turns)
#beta = backward(hmm, steps, turns)

log_alpha = log_forward(hmm, steps, turns)
log_beta = log_backward(hmm, steps, turns)

gamma, log_likelihood = smoothed_prob(log_alpha, log_beta)

println("Log Alpha:")
println(log_alpha)

println("Log Beta:")
println(log_beta)

println("Smoothed probabilities:")
println(gamma)

println("Log likelihood:")
println(log_likelihood)

println(sum(gamma, dims=1))


log_B = log_emission_likelihood(hmm, steps, turns)

log_likelihood_backward = log_sum_exp(
    log.(hmm.initial_probability) .+
    log_B[:, 1] .+
    log_beta[:, 1]
)

println(log_likelihood)
println(log_likelihood_backward)

@assert isapprox(
    log_likelihood,
    log_likelihood_backward;
    atol=1e-10
)

@assert all(!isnan, log_alpha)
@assert all(!isnan, log_beta)
@assert all(!isnan, gamma)



#println(alpha)
#println(beta)
#
#p = 5 # say
#n = 4
#
#log_likelihood = likelihood(alpha, "Log")
#
#println(log_likelihood)
#
#model_aic = aic(log_likelihood, p)
#model_bic = bic(log_likelihood, p, n)
#
#println("AIC : ", model_aic)
#println("BIC : ", model_bic)





