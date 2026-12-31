# # Comparing integrators for ability estimation

using Makie
using CSV
using DataFrames
using AdaptiveTestPlots
using AdaptiveTestPlots: LabelledToggleGrid

@automakie()

# Each point is one recorded benchmark run. Points closer to the lower left
# took less time and had smaller errors. These measurements come from a saved
# experiment, so they do not measure performance on your machine.

data = joinpath(dirname(Base.active_project()), "data", "integrator_benchmark_results.csv")
df = CSV.read(data, DataFrame);

# Compare runs with the same number of ability dimensions. In an interactive
# session, use the toggles to isolate individual integration methods.

function compare_integrators(df)
    fig = Figure(size = (1000, 650))
    methods = groupby(df, :integrator; sort = true)
    toggles = LabelledToggleGrid(fig[1:2, 3],
        ((label = first(group.integrator), active = true) for group in methods)...)
    for (i, dim) in enumerate(sort(unique(df.dim)))
        row, col = fldmod1(i, 2)
        ax = Axis(fig[row, col]; title = "Dimensions = $dim",
            xlabel = "Time (seconds)", ylabel = "Error", xscale = log10, yscale = log10)
        for (j, group) in enumerate(methods)
            rows = group.dim .== dim
            any(rows) || continue
            scatter!(ax, group.time[rows], group.err[rows]; markersize = 6,
                color = Cycled(j), visible = toggles.toggles[j].active)
            toggles.labels[j].color = Makie.wong_colors()[j]
        end
    end
    fig
end

compare_integrators(df)
