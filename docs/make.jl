using Mandelbrot
using CairoMakie
using BrotViz
using Documenter
using DocumenterCitations
using DocumenterMermaid

DocMeta.setdocmeta!(Mandelbrot, :DocTestSetup, :(using Mandelbrot); recursive = true)

bib = CitationBibliography(joinpath(@__DIR__, "src", "refs.bib"))

makedocs(;
    modules = [Mandelbrot],
    authors = "Jeffrey Wack <jeffwack111@gmail.com> and contributors",
    sitename = "Mandelbrot.jl",
    format = Documenter.HTML(;
        canonical = "https://jeffwack.github.io/Mandelbrot.jl",
        edit_link = "main",
        assets = String[],
    ),
    plugins = [bib],
    pages = [
        "Home" => "index.md",
        "Guide" => [
            "Introduction" => "introduction.md",
            "Kneading Sequences" => "kneadingsequence.md",
            "Spider Algorithm" => "spider.md",
            "Internal Addresses" => "angledaddress.md",
            "Hubbard Trees" => "hubbardtrees.md",
            "Dynamic Rays" => "juliasets.md",
        ],
        "Gallery" => "treeplots.md",
        "Reference" => [
            "API" => "api.md",
            "Bibliography" => "bibliography.md",
        ],
    ],
)

deploydocs(;
    repo = "github.com/jeffwack/Mandelbrot.jl",
    devbranch = "main",
)
