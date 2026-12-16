
# new version of - baum_welch.jl

function baum_welch(hmm::BasicHMM, steps, turns; max_iter=1000, tol=1e-6)

    previous_ll = -Inf
    final_ll = -Inf
    converged = false

    for iter in 1:max_iter

        log_B = log_emission_likelihood(hmm, steps, turns)
        log_Gamma = log.(hmm.transition_matrix)
        log_alpha = log_forward(hmm, steps, turns)
        log_beta = log_backward(hmm, steps, turns)

        state_prob, transition_prob, loglik = e_step(
            log_alpha,
            log_beta,
            log_Gamma,
            log_B
        )
        final_ll = loglik

        println("Iteration: $iter | Log-likelihood: $loglik")

        if iter > 1 && abs(loglik - previous_ll) < tol * (1 + abs(previous_ll))
            println("Baum-Welch converged at iteration $iter")
            converged = true
            break
        end

        δ_new, Gamma_new, states_new = m_step(
            state_prob,
            transition_prob,
            steps,
            turns,
            hmm.states
        )

        hmm.initial_probability .= δ_new
        hmm.transition_matrix .= Gamma_new
        hmm.states .= states_new
        previous_ll = loglik
    end

    if !converged
        println("Maximum iterations reached")
    end

    return hmm, final_ll
end
