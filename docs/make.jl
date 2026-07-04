using Documenter
using FytcPlotRegistries

const DOCS_ROOT = normpath(joinpath(@__DIR__, ".."))
const ON_CI = get(ENV, "CI", "false") == "true"

makedocs(
    sitename = "FytcPlotRegistries.jl",
    modules = [FytcPlotRegistries],
    root = DOCS_ROOT,
    source = "docs/src",
    build = "docs/build",
    format = Documenter.HTML(
        prettyurls = ON_CI,
        edit_link = "main",
    ),
)

if ON_CI
    deploydocs(
        repo = "github.com/Fenyutanchan/FytcPlotRegistries.jl.git",
    )
end
