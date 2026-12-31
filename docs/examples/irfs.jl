# # Item response functions

using Makie
using Distributions: Normal, cdf
using PsychometricsBazaarBase.ConstDistributions: normal_scaled_logistic
using AdaptiveTestPlots

@automakie()

# Compare the probability of a correct answer under a normal and a scaled
# logistic model. The curves almost coincide near the item difficulty (zero).
# Look at the tails to see how the models differ.

xs = -8:0.05:8
fig = Figure()
ax = Axis(fig[1, 1]; xlabel = "Ability", ylabel = "Probability of a correct answer")
lines!(ax, xs, cdf.(Normal(), xs); label = "Normal")
lines!(ax, xs, cdf.(normal_scaled_logistic, xs); label = "Scaled logistic", linestyle = :dash)
axislegend(ax; position = :lt)
fig
