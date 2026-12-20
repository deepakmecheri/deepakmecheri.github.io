// #let filePath = sys.inputs.at("filePath")
// #let parts = filePath.split("/")
// #let directories = parts.slice(0, -1)
// #html.elem("nav")[
//   #link("/")[Home]
//   #for (i, dir) in directories.enumerate() [
//     > #link("/" + directories.slice(0, i+1).join("/") + "/")[#dir]
//   ]
//   > #parts.at(-1).split(".").at(0)
// ]

#html.elem("details", [
  #html.elem("summary", [Show source code])
  #html.elem("pre", html.elem("code", text(read("writing-in-typst.typ"))))
])

= Introduction
In this report, we will explore the
various factors that influence _fluid
dynamics_ in glaciers and how they
contribute to the formation and
behaviour of these natural structures.

+ The climate
  - Temperature
  - Precipitation
+ The topography
+ The geology
