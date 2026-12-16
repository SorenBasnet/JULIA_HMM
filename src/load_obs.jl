using CSV, DataFrames

function load_datafile(filepath::String)

    df = CSV.read(filepath, DataFrame; missingstring=["NA", ""])

    steps = Vector{Union{Missing, Float64}}(df.steps)
    turns = Vector{Union{Missing, Float64}}(df.turns)

    obs = hcat(steps, turns)

    return obs

end




