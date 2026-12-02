using Statistics
# directional mean from HMM for TS Zucchini book

function directioanl_mean(X)
    return aran(mean(sin.(X)), mean(cos.(X)))
end
