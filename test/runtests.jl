#!/usr/bin/env julia
 
using Test
 
# write your own tests here
@test 1 == 1

using CORBITS

function test_corbits()
  #@compat is_windows() ? error("# CORBITS won't work on windows") : nothing
  a =  Cdouble[0.05, 0.15]
  r_star = convert(Cdouble,0.005)
  r = Cdouble[0.0001,0.0001]
  ecc = Cdouble[0.02, 0.1]
  Omega = Cdouble[0.0, 0.0]
  omega = Cdouble[ 0.0, 0.5]
  inc = Cdouble[pi/2, pi/2]
  use_pl = Cint[1,1]
  prob_of_transits_approx(a, r_star, r, ecc, Omega, omega, inc, use_pl)
end

isapprox(test_corbits(), 0.03367003367003367, atol= 0.0001)

# orbit pole within 2e-9 of the z axis (0 < inc < 0.0036 deg):
# a single circular planet must still transit with probability r_star / a
function test_near_polar_pole()
  [prob_of_transits_approx(Cdouble[1.0], convert(Cdouble,0.05), Cdouble[0.0], Cdouble[0.0],
                           Cdouble[0.7], Cdouble[0.0], Cdouble[deg2rad(inc)], Cint[1])
   for inc in (0.0, 0.001, 0.003, 0.004, 1.0)]
end

@test all(isapprox.(test_near_polar_pole(), 0.05, atol=1e-12))
