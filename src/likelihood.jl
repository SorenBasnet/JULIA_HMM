
"""
Calculate likelihood. 
Change the calculation based on the method of the likelihood
If likelihood = nothing, just return likelihood, but log likelihood 
will return log likelihood
"""

function likelihood(sequence::AbstractMatrix, method::String = "Default")

    if method == "Default"
        return sum(sequence[:, end])
    elseif method=="Log"
        return log(sum(sequence[:, end]))
    else 
        throw(ArgumentError("Method $method not recognized"))

    end 

end 

