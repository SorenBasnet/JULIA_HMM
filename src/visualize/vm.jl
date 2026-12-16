include("../von_mises_distribution.jl")

using CSV
using DataFrames
using Plots

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"

data = CSV.read(
    file_path,
    DataFrame;
    delim=' ',
    ignorerepeated=true,
    missingstring="NA",
    header=1
)

turns = collect(skipmissing(data.turns))

# Convert [0, 2π] angles into [-π, π]
turns_wrapped = mod2pi.(turns .+ π) .- π


# Histogram
p2 = histogram(
    turns_wrapped,
    normalize=:pdf,
    bins=range(-π, π, length=31),
    alpha=0.35,
    color=:gray,
    label="Observed Turns",
    xlabel="Turning Angle (radians)",
    ylabel="Probability Density",
    title="Bison Turning Angles: Von Mises Distribution",
    xticks=([-π, -π/2, 0, π/2, π],
            ["-π", "-π/2", "0", "π/2", "π"]),
    xlims=(-π, π),
    ylims=(0, 0.7)
)


# Von Mises parameter combinations
vm_cases = [
            (μ=0.0, κ=0.7, label="Exploratory: (μ=0, κ=0.7)"),
            (μ=π, κ=0.3, label="Encamped: (μ=π, κ=0.3)")
]


θ = range(-π, π, length=400)


# Plot Von Mises densities
for c in vm_cases

    plot!(
        p2,
        θ,
        von_mises.(θ, c.μ, c.κ),
        label=c.label,
        lw=2.5
    )
end




savefig(p2, "turns_von_mises.png")

display(p2)


