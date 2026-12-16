include("../weibull_pdf.jl")

using CSV
using DataFrames
using Plots

file_path = "/Users/sorenbasnet/Documents/Github/JULIA_HMM/data/data.txt"
data = CSV.read(file_path, DataFrame; delim=' ', ignorerepeated=true, missingstring="NA", header=1)
steps = collect(skipmissing(data.steps))

# 1. Start with the normalized histogram of your observed steps
p = histogram(
    steps,
    normalize = :pdf,
    bins = 30,
    alpha = 0.4,
    color = :gray,
    label = "Observed Steps",
    xlabel = "Step length",
    ylabel = "Probability Density",
    title = "Step Lengths with Multiple Weibull Distributions"
)

# 2. Define your (λ, k) parameter pairs and optional state labels
params = [
    (λ = 0.9, k = 0.5, name = "Exploratory : shape 0.9, scale 0.5"),
     (λ = 0.8, k = 0.1, name = "Encamped : shape 0.8, scale 0.1")
]

x = range(0, maximum(steps), length=200)

# 3. Loop through and add each Weibull curve to the same plot
for param in params
    plot!(p, x, weibull_pdf.(x, param.λ, param.k),
        label = "$(param.name): λ=$(param.λ), k=$(param.k)",
        lw = 2.5
    )
end

display(p)

savefig("combined.png")
