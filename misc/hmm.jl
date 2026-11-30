include("read_textfile.jl")

"""
make sure that the read_paramfile works in this file
"""

if length(ARGS) < 1
    error("Filename is required as a parameter for the analysis")
end

parameters_txt = ARGS[1]

initial_parameters, transition_prob_matrix, emission_prob_matrix = read_file(parameters_txt)

#println(initial_parameters)
#println(transition_prob_matrix)
#println(emission_prob_matrix)


# Working the Forward-Backward algorithm

observations = [1, 1, 2, 1, 1, 2]

# foward algorith gives out alpha and likelihood
alpha, likelihood = forward(pi, transition_prob_matrix, emission_pro_matrix, observations)

beta = backward(transition_prob_matrix, emission_prob_matrix, observations)

# posterior prob
gamma = (alpha .* beta) ./ likelihood

println("Forward likelihood : ", likelihood)
println("Forward probabilities : ")
display(alpha)

println("Backward probabilities: ")
display(beta)

println("Posterior state probabilities :")
display(gamma)










