using CSV
using DataFrames
include("hidden_state_structure.jl")
include("von_mises_distribution.jl")
include("transition.jl")
include("emission.jl")
include("initialize_hmm.jl")
include("forward_backward.jl")
include("../misc/viterbi.jl")
include("e_step.jl")

df = CSV.read("/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/weather_umbrella.csv", DataFrame)

weather = ["rainy", "sunny"]
symbols = ["umbrella", "no_umbrella"]

π₀ = [0.5, 0.5]
A = transition_matrix(String.(df.hidden_weather), weather)

rainy = count_observations(df[df.hidden_weather .== "rainy", :], symbols, 3)
sunny = count_observations(df[df.hidden_weather .== "sunny", :], symbols, 3)
B = [rainy["umbrella"] rainy["no_umbrella"];
     sunny["umbrella"] sunny["no_umbrella"]]
B = B ./ sum(B, dims=2)

obs = [findfirst(==(o), symbols) for o in df.observation]

K, T = length(weather), length(obs)

B_obs = B[:, obs]

log_A, log_B = log.(A), log.(B_obs)


log_alpha = fill(-Inf, K, T)
log_alpha[:, 1] = log.(π₀) .+ log_B[:, 1]
for t in 2:T, j in 1:K
    log_alpha[j, t] = log_B[j, t] + log_sum_exp(log_alpha[:, t-1] .+ log_A[:, j])
end

log_beta = zeros(K, T)
for t in (T-1):-1:1, i in 1:K

    log_beta[i, t] = log_sum_exp(log_A[i, :] .+ log_B[:, t+1] .+ log_beta[:, t+1])
end

state_prob, transition_prob, loglik = e_step(log_alpha, log_beta, log_A, log_B)
path, path_prob = viterbi(weather, π₀, A, B_obs, obs)

println("A = ", A)
println("B = ", B)
println("log-likelihood: ", loglik)
println("decoded: ", path)
println("tomorrow [rainy, sunny]: ", vec(state_prob[:, end]' * A))



