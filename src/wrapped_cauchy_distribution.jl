#
# Implementation of wrapped cauchy distribution
#

function wrapped_cauchy_pdf(θ, μ, γ)
    return ((1/(2π)) * ( sinh / (cosh(γ) - cos(θ - μ))))
end


