include("transition.jl")
include("emission.jl")
include("initialize_hmm.jl")
include("forward_backward.jl")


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





