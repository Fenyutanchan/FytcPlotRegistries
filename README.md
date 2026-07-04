# FytcPlotRegistries

[![CI](https://github.com/Fenyutanchan/FytcPlotRegistries.jl/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/Fenyutanchan/FytcPlotRegistries.jl/actions/workflows/ci.yml)
[![doc:latest](https://img.shields.io/badge/doc-latest-blue)](https://fytc.ac/FytcPlotRegistries.jl/)

A lightweight plot registry backed by a TOML file, for tracking plot artifacts
and the scripts that generate them.

## Install

This package is registered in the personal registry
[FytcJuliaRegistries](https://github.com/Fenyutanchan/FytcJuliaRegistries):

```julia
pkg> registry add https://github.com/Fenyutanchan/FytcJuliaRegistries
pkg> add FytcPlotRegistries
```

Or install directly from GitHub:

```julia
pkg> add https://github.com/Fenyutanchan/FytcPlotRegistries.jl
```

## Quick Start

```julia
using FytcPlotRegistries

# Create (or open) a registry
reg = PlotRegistry("plots/PlotRegistry.toml")

# Register a plot right after `save(...)`
plot_register!(reg, "fig1.pdf", @__FILE__; description="example")

# Or use the convenience macro (auto-captures source file)
@plot_register reg "fig1.pdf" "example"

# Query
lookup_plot(reg, "fig1.pdf")
list_plots(reg)

# Remove stale entries whose source scripts no longer exist
prune_plots!(reg)
```

## Documentation

Build locally:

```julia
julia --project=docs docs/make.jl
```

CI workflow: `.github/workflows/docs.yml`

## Test

```julia
julia --project=. -e 'using Pkg; Pkg.test()'
```

## Contributing

Contributions are welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for the
development workflow (setup, tests, docs, releases) and the commit message
convention.

## License

[MIT License](LICENSE.md)
