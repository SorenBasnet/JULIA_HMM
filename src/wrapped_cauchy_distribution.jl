
# wrapped cauchy pdf

function wrapped_cauchy_pdf(θ, μ, γ)
    return ((1/(2π)) * ( sinh(γ) / (cosh(γ) - cos(θ - μ))))
end


# wrapped cauchy log pdf

function log_wrapped_cauchy_pdf(θ, μ, γ)
    ρ = exp(-γ)
    return -log(2π) + log1p(-ρ^2) - log(1.0 + ρ^2 - 2.0 * ρ * cos(θ - μ))
end


