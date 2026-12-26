#let source = sys.inputs.at("source")
#let parts = source.split("/")
#let directories = parts.slice(0, -1)
#html.elem("nav", attrs: ("aria-label": "Breadcrumb"))[
  #link("/")[Home]
  #for (i, dir) in directories.enumerate() [
    > #link("/" + directories.slice(0, i+1).join("/") + "/")[#dir]
  ]
  > #parts.at(-1).split(".").at(0)
]

#let sitemap = {
  read("/_deps/sitemap.txt")
    .split("\n")
    .filter(site => site != "")
}
#html.elem("nav", attrs: ("aria-label": "Sitemap"))[
  #html.elem("details")[
    #html.elem("summary")[Sitemap]
    #for site in sitemap [
      - #link(site)[#site]
    ]
  ]
]

#html.elem("details", [
  #html.elem("summary", [Show source code])
  #html.elem("pre", html.elem("code", text(read(source))))
])

#include ("/" + source)
