#
# Test file to test the results from src/weibull_pdf.jl
#

include("../src/weibull_pdf.jl")
using Distributions
using Test

@testset "Weibull PDF Tests" begin

    dist = Weibull(2.0, 3.0)

    @testset "Result equivalency" begin
        custom_result = weibull_pdf(2.0, 3.0, 2.0)
        stand_lib_result = pdf(dist, 2.0)

        @test custom_result ≈ stand_lib_result
    end

end
