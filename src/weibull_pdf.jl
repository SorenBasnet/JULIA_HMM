# weibull pdf

function weibull_pdf(x, λ, k)

    if x >= 0
        return (k/λ) * (x/λ)^(k-1) * exp(-((x/λ)^k))
    end

    return 0.0

end


# weibull log pdf

function log_weibull_pdf(x, λ, k)

    if x > 0
        return log(k) - log(λ) + (k-1)*(log(x) - log(λ)) - (x / λ)^k
    end

    return -Inf

end


