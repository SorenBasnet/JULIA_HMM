using Optim

function estimate_emission(steps, turns, weights, state)

    # ---------------
    # weibull
    # ---------------

    valid_steps = [
        (steps[t], weights[t])
        for t in eachindex(steps)
        if !ismissing(steps[t]) &&
           steps[t] > 0 &&
           isfinite(steps[t]) &&
           weights[t] > 0
    ]

    λ = state.scale
    k = state.shape

    if !isempty(valid_steps)

        weibull_objective(par) = begin
            scale = exp(par[1])
            shape = exp(par[2])

            -sum(
                w * (
                    log(shape) - log(scale) +
                    (shape - 1) * (log(x) - log(scale)) -
                    (x / scale)^shape
                )
                for (x, w) in valid_steps
            )
        end

        initial = [log(state.scale), log(state.shape)]

        result = optimize(
            weibull_objective,
            initial,
            NelderMead()
        )

        λ = exp(Optim.minimizer(result)[1])
        k = exp(Optim.minimizer(result)[2])
    end

    # ------------
    # wrapped Cauchy
    # ------------

    valid_turns = [
        (turns[t], weights[t])
        for t in eachindex(turns)
        if !ismissing(turns[t]) &&
           isfinite(turns[t]) &&
           weights[t] > 0
    ]

    μ = state.μ
    γ = state.γ

    if !isempty(valid_turns)

        wrapped_objective(par) = -sum(
            w * log_wrapped_cauchy_pdf(theta, par[1], exp(par[2]))
            for (theta, w) in valid_turns
        )

        initial = [state.μ, log(state.γ)]

        result = optimize(
            wrapped_objective,
            initial,
            NelderMead()
        )

        μ = Optim.minimizer(result)[1]
        γ = exp(Optim.minimizer(result)[2])
        μ = mod(μ + π, 2π) - π
    end

    return λ, k, μ, γ
end





#function estimate_emission(steps, turns, weights, state)
#
#
#    valid_steps = [
#        (steps[t], weights[t])
#        for t in eachindex(steps)
#        if !ismissing(steps[t]) &&
#           steps[t] > 0 &&
#           isfinite(steps[t]) &&
#           weights[t] > 0
#    ]
#
#    λ = state.scale
#    γ = state.shape
#
#    if !isempty(valid_steps)
#
#        weibull_objective(par) = begin
#
#            scale = exp(par[1])
#            shape = exp(par[2])
#
#            -sum(
#                w * (
#                    log(shape) - log(scale) +
#                    (shape - 1) * (log(x) - log(scale)) -
#                    (x / scale)^shape
#                )
#                for (x, w) in valid_steps
#            )
#
#        end
#
#        initial = [log(state.scale), log(state.shape)]
#
#        result = optimize(
#            weibull_objective,
#            initial,
#            NelderMead()
#        )
#
#        λ = exp(Optim.minimizer(result)[1])
#        γ = exp(Optim.minimizer(result)[2])
#
#    end
#
#    # Von Mises
#
#    valid_turns = [
#        (turns[t], weights[t])
#        for t in eachindex(turns)
#        if !ismissing(turns[t]) &&
#           isfinite(turns[t]) &&
#           weights[t] > 0
#    ]
#
#    μ = state.μ
#
#    γ= state.γ
#
#    if !isempty(valid_turns)
#
#        # Weighted sine and cosine
#        C = sum(w * cos(theta) for (theta, w) in valid_turns)
#
#        S = sum(w * sin(theta) for (theta, w) in valid_turns)
#
#        W = sum(w for (theta, w) in valid_turns)
#
#        # Directional mean
#        μ = atan(S, C)
#
#        # Mean resultant length
#        R = sqrt(C^2 + S^2) / W
#
#        # Concentration parameter
#        γ = estimate_kappa(R)
#
#        # Normalize directional mean to [-π, π)
#        μ = mod(μ + π, 2π) - π
#
#    end
#
#    return λ, k, μ, gamma
#
#end

