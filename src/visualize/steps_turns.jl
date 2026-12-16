
using CSV
using DataFrames
using Plots

"""
Visualize steps
"""

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"

#steps

data = CSV.read(file_path, DataFrame; delim=' ', ignorerepeated=true, missingstring="NA", header=1)

steps = collect(skipmissing(data.steps))

p1 = histogram(steps, bins=0:0.05:3.0, xlims=(0, 3.0), xlabel="Step Length (km)", ylabel="Count", title="Bison Step Lengths (n = $(length(steps)))", legend=false, color=:steelblue)
savefig(p1, "steps.png")

# as we see it

plot(
    1:length(steps),
    steps,
    seriestype = :sticks,
    xlabel = "Observation",
    ylabel = "Step length",
    title = "Individual Steps",
    legend = false
)

savefig("steps_obs.png")




# log transformed steps

p1 = histogram(log.(steps), bins=0:0.05:3.0, xlims=(0, 3.0), xlabel="Log-Step Length (km)", ylabel="Count", title="Bison Step Lengths (n = $(length(steps)))", legend=false, color=:steelblue)
savefig(p1, "log_steps.png")


# visualize turns now

turns = collect(skipmissing(data.turns))

p2 = histogram(turns, bins=30, xlabel="Turning Angle (radians)", ylabel="Count", title="Bison Turning Angles", legend=false)

savefig(p2, "turns.png")







