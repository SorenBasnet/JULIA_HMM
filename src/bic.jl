
"""
Implement BIC value calculation for model selection and complexity comparison
"""

function bic(log_likelihood::Float64, p, n)
    return (-2 * log_likelihood) + (p * log(n))
end


