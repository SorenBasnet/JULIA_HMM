include("transition.jl")
include("emission.jl")
include("initialize_hmm.jl")
include("forward_backward.jl")
include("aic.jl")
include("bic.jl")
include("likelihood.jl")


hmm = initialize_hmm()

println(hmm.initial_probability)
println(hmm.transition_matrix)
println(hmm.states)

steps = [1.2, 2.5, 0.8, 1.7]
turns = [0.1, -0.4, 1.2, 0.5]

alpha = forward(hmm, steps, turns)
beta = backward(hmm, steps, turns)

println(alpha)
println(beta)

p = 5 # say 
n = 4

log_likelihood = likelihood(alpha, "Log")

println(log_likelihood)

model_aic = aic(log_likelihood, p)
model_bic = bic(log_likelihood, p, n)

println("AIC : ", model_aic)
println("BIC : ", model_bic)





