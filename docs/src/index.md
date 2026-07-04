# FytcPlotRegistries

`FytcPlotRegistries` provides a lightweight plot registry backed by a TOML file,
for tracking plot artifacts and the scripts that generate them.

```@docs
FytcPlotRegistries
```

## Exported APIs

```@docs
FytcPlotRegistries.PlotRegistry
FytcPlotRegistries.plot_register!
FytcPlotRegistries.plot_unregister!
FytcPlotRegistries.lookup_plot
FytcPlotRegistries.list_plots
FytcPlotRegistries.prune_plots!
FytcPlotRegistries.@plot_register
FytcPlotRegistries.@plot_unregister
```
