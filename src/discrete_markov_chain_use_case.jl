include("hidden_state_structure.jl")
include("transition.jl")
using CSV
using DataFrames

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/weather.csv"

println()
println("Reading the dataset...")

df = CSV.read(file_path, DataFrame; delim=',', ignorerepeated=true, missingstring="NA", header=1)
df_col = df[!, :weather]

println()
println(first(df,5))
println()

# observations from the dataset

observations = ["drizzle", "rain", "snow", "sun", "fog"]

count_num_obs = count_observations(df, observations, 7)

print(count_num_obs)

println()

# make the transition matrix

transition_matrix_estimate = transition_matrix(df_col, observations)
#println(transition_matrix_estimate)
#
#

# suppose today's state is snow
πₜ= [0,0,1,0,0]
current_state = 0

tomorrow = vec(πₜ' * transition_matrix_estimate)

print(tomorrow)

# most probable

predicted_index = argmax(tomorrow)

predicted_state = observations[predicted_index]

println("Predicted weather : ", predicted_state)
println("Probability : ", maximum(tomorrow))






