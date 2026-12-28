using DocumenterVitepress
using Documenter

include("genmkds.jl") # examples/*.jl -> docs/src/examples/*.md

makedocs(; sitename="gnuplot-examples", authors="Lazaro Alonso",
    clean=true,
    checkdocs=:all,
    format=DocumenterVitepress.MarkdownVitepress(;
        repo="github.com/lazarusA/gnuplot-examples",
        devbranch="master",
        devurl="", # serve from the site root, not /dev
    ),
    draft=false,
    source="src", build="build"
    )
