include("../wrapped_cauchy_distribution.jl")

using CSV
using DataFrames
using Plots

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"
data = CSV.read(file_path, DataFrame; delim=' ', ignorerepeated=true, missingstring="NA", header=1)

turns = collect(skipmissing(data.turns))

# Convert [0, 2π] angles into [-π, π]
turns_wrapped = mod2pi.(turns .+ π) .- π

p2 = histogram(
    turns_wrapped,
    normalize = :pdf,
    bins = range(-π, π, length=31), # Explicit bin edges on [-π, π]
    alpha = 0.35,
    color = :gray,
    label = "Observed Turns",
    xlabel = "Turning Angle (radians)",
    ylabel = "Probability Density",
    title = "Bison Turning Angles: Wrapped Cauchy Cases",
    xticks = ([-π, -π/2, 0, π/2, π], ["-π", "-π/2", "0", "π/2", "π"]),
    xlims = (-π, π),
    ylims = (0, 0.7) # Adjusted so the histogram bars are easier to see
)

wc_cases = [
    (μ = 0.0, γ = -log(0.3), label = "Exploratory : (μ=0, γ=-ln0.3)"),
    (μ = π,   γ = -log(0.2), label = "Encamped : (μ=π, γ=-ln(0.2)")
]

θ = range(-π, π, length=400)

for c in wc_cases
    plot!(p2, θ, wrapped_cauchy_pdf.(θ, c.μ, c.γ),
        label = c.label,
        lw = 2.5
    )
end

savefig(p2, "turns_combined.png")
display(p2)



