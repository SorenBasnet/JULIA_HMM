function first_order_bessel_function(z, n_terms=1000)

    I₁ = 0.0
    term = z / 2

    for k in 0:n_terms

        if k > 0
            term *= (z^2 / 4) / (k * (k + 1))
        end

        I₁ += term

        if abs(term) < 1e-15 * max(abs(I₁), 1e-300)
            break
        end

    end

    return I₁

end

# von mises distribution for circular data

function zero_order_bessel_function(z, n_terms=1000)
    I₀ = 1.0
    term = 1.0

    for k in 1:n_terms
        term *= (z^2 / 4) / (k^2)

        I₀ += term

        if abs(term) < 1e-15 * abs(I₀)
            break
        end

    end

    return I₀

end



function von_mises(x, μ, κ)

    I₀ = zero_order_bessel_function(κ)
    c = 1/(2π*I₀)
    fₓ = c * exp(κ*cos(x - μ))

    return fₓ

end


function log_von_mises(x, μ, κ)

    log_I₀ = log(zero_order_bessel_function(κ))

    return κ * cos(x - μ) - log(2π) - log_I₀

end

function estimate_kappa(R)

    R = clamp(R, 0.0, 1.0 - 1e-12)

    if R < 1e-12
        return 0.0
    end

    lower = 0.0
    upper = 1.0

    while upper < 500.0

        ratio = first_order_bessel_function(upper) /
                zero_order_bessel_function(upper)

        if ratio >= R
            break
        end

        upper *= 2
    end

    upper = min(upper, 500.0)

    for iteration in 1:100

        middle = (lower + upper) / 2

        ratio = first_order_bessel_function(middle) /
                zero_order_bessel_function(middle)

        if ratio < R
            lower = middle
        else
            upper = middle
        end

        if abs(upper - lower) < 1e-10
            break
        end

    end

    return (lower + upper) / 2

end


