
"""
Implement AIC value calculation for model selection and complexity comparison
"""

function aic(log_likelihood::Float64, p::Int)
    
    return (-2 * log_likelihood) + (2 * p)
end 
