include("transition.jl")
include("negative_binomial_distribution.jl")
include("Distributions.jl")

m = [30, 30]


A = [
    0.0 1.0
    1.0 0.0
]

#fitted_hmm_instance is a matrix
fitted_hmm_instance = fitted_hmm.transition_matrix

gam₀ = [1.0, 1.0, fitted_hmm_instance[1,2], fitted_hmm_instance[2,1]]

# nbinomial
#







hazards = [
    [0.2, 0.4, 0.8],
    [0.3, 0.6]
]

B = hsmm_transition_matrix(A, hazards)

display(B)
