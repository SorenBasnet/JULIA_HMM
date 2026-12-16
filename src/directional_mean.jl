using Statistics
using CSV
using DataFrames
# directional mean from HMM for TS Zucchini book

function directional_mean(X)

    non_missing = skipmissing(X)

    mean_rad = atan(mean(sin.(non_missing)), mean(cos.(non_missing)))
    mean_degree = rad2deg(mean_rad)

    return mean_rad,mean_degree

end


file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"
df = CSV.read(file_path, DataFrame; delim=' ', ignorerepeated=true, missingstring="NA", header=1)


#df = load_datafile("/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt")

turns = df.turns

directional_mean_value = directional_mean(turns)

print(directional_mean_value[1])








