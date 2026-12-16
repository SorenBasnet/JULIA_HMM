include("hidden_state_structure.jl")
include("von_mises_distribution.jl")
include("load_obs.jl")
include("transition.jl")
include("emission.jl")
include("initialize_hmm.jl")
include("forward_backward.jl")
include("aic.jl")
include("bic.jl")
include("likelihood.jl")
include("logspace.jl")
include("viterbi.jl")
#include("smoothed_probability.jl")
include("e_step.jl")
include("estimate_emission.jl")
include("m_step.jl")
include("baum_welch.jl")


#########################
# EDA
#########################

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"
df = CSV.read(file_path, DataFrame; delim=' ', ignorerepeated=true, missingstring="NA", header=1)


#df = load_datafile("/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt")

turns = df.turns
steps = df.steps


println("Number of observations: ", size(df, 1))
println("Number of variables: ", size(df, 2))
println(first(df, 5))

println("Missing step values: ", count(ismissing, df[:, 1]))
println("Missing turn values: ", count(ismissing, df[:, 2]))


states = [
          HiddenState(state_name="Encamped State", shape=0.8, scale=0.1, μ=π, γ=-log(0.2)),
          HiddenState(state_name="Exploratory State", shape=0.9, scale=0.5, μ=0.0, γ=-log(0.3))
         ]


#states = [
#          HiddenState(state_name="Encamped State", shape=0.8, scale=0.1, μ=π, κ=0.3),
#          HiddenState(state_name="Exploratory State", shape=0.9, scale=0.5, μ=0.0, κ=0.7)
#         ]

#vm_cases = [
#            (μ=0.0, κ=0.7, label="Exploratory: (μ=0, κ=0.7)"),
#            (μ=π, κ=0.3, label="Encamped: (μ=π, κ=0.3)")
#]




γ₀ = [0.8, 0.8]
l_γ₀ = qlogit.(γ₀)

Gamma0 = [
    plogit(l_γ₀[1])        1.0 - plogit(l_γ₀[1]);
    1.0 - plogit(l_γ₀[2])  plogit(l_γ₀[2])
]

println(Gamma0)

δ = [0.5, 0.5] #derived from stationary distribution - implement later


hmm = BasicHMM(
    δ,
    Gamma0,
    states
)

fitted_hmm, final_ll = baum_welch(
    hmm,
    steps,
    turns;
    max_iter=500,
    tol=1e-6
)

println("\nFinal log-likelihood: ", final_ll)

println("\nEstimated initial probabilities:")
println(fitted_hmm.initial_probability)

println("\nEstimated transition matrix:")
println(fitted_hmm.transition_matrix)

println("\nEstimated emission parameters:")
for state in fitted_hmm.states
    println(state)
end



# Decode the most likely state sequence
viterbi_states, viterbi_labels, viterbi_ll = viterbi(fitted_hmm, steps, turns)

df.state_id = viterbi_states
df.behavior = viterbi_labels

println("\nViterbi best path log-probability: ", viterbi_ll)
println("First 15 decoded time steps:")
println(first(df, 15))

n_encamped = count(==(1), viterbi_states)
n_exploratory = count(==(2), viterbi_states)
println("\nState Breakdown:")
println("Encamped State (1):    $n_encamped steps ($(round(100 * n_encamped / length(viterbi_states), digits=1))%)")
println("Exploratory State (2): $n_exploratory steps ($(round(100 * n_exploratory / length(viterbi_states), digits=1))%)")


