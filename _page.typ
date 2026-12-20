#let source = sys.inputs.at("source")
#let parts = source.split("/")
#let directories = parts.slice(0, -1)
#html.elem("nav")[
  #link("/")[Home]
  #for (i, dir) in directories.enumerate() [
    > #link("/" + directories.slice(0, i+1).join("/") + "/")[#dir]
  ]
  > #parts.at(-1).split(".").at(0)
]

#include ("/" + source)