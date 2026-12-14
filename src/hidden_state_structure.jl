
Base.@kwdef struct HiddenState

    state_name::String

    #Weibull parameters
    shape::Float64 = NaN
    scale::Float64 = NaN

    #Cauchy
    #μ::Float64 = NaN
    #γ::Float64 = NaN
    #

    # von mises
    μ::Float64 = NaN
    κ::Float64 = NaN


    # add emission parameters
    #step_mean::Float64 = NaN
    #step_sd::Float64 = NaN

    ## turning angle parameters
    #turn_mu::Float64 = NaN
    #turn_kappa::Float64 = NaN

    ## duration parameters
    #duration_mean::Float64 = NaN
    #duration_sd::Float64 = NaN

end


struct HSMM

    states::Vector{HiddenState}
    initial::Vector{Float64}
    ω::Matrix{Float64} # conditional state transition probability matrix


end



struct DMC
    states::Vector{HiddenState}
    observations::Vector{Float64}
    initial::Vector{Float64}
    ω::Matrix{Float64} # transition probability
    emission_matrix::Matrix{Float64}
end


