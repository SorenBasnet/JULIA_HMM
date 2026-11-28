
function weibull_pdf(x, λ, k)

    if x >= 0
        return (k/λ) * (x/λ)^(k-1) * exp(-((x/λ)^k))
    end

    return 0.0

end



