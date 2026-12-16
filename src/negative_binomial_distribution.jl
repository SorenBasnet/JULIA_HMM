# negative binomial distribution
#

function nbinomial(n, r, p)
    # binomial(n-1
    #          r-1) can be implemented as following

    nu = factorial(n-1)
    de = factorial(r-1) * factorial(n-r)
    bi = nu / de

    return bi * p^r * (1-p)^(n-r)

end
