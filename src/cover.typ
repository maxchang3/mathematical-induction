#import "./lib.typ": cream, font-serif, gold, red

#set page(
  margin: 0pt,
  fill: gold,
  background: place(
    bottom + right,
    dx: -.5cm,
    dy: -.5cm,
    rotate(-6deg)[
      #let stamp-red = rgb("#a82c24").transparentize(95%)
      #rect(
        stroke: 1.5pt + stamp-red,
        radius: 2pt,
        inset: 5pt,
      )[
        #set text(
          font: font-serif,
          size: 13pt,
          weight: "bold",
          fill: stamp-red,
        )
        #grid(
          columns: 2,
          gutter: 4pt,
          align: center + horizon,
          [麦], [张],
          [印], [其],
        )
      ]
    ],
  ),
)

#let cover-text = text.with(
  font: font-serif,
  fill: red,
  weight: "bold",
  tracking: 1em,
)

#let cover-bars(
  width: 100%,
  height: 95%,
  margin-left: 0.036,
  bar-ratio: 0.066,
  gap-ratio: 0.025,
  depth-left: 0.78,
  depth-right: 0.665,
  stroke-ratio: 0.0055,
  color: cream,
) = box(width: width, height: height, clip: true)[
  #layout(size => {
    let width = size.width
    let height = size.height
    let start-x = width * margin-left
    let bar-width = width * bar-ratio
    let bar-step = width * (bar-ratio + gap-ratio)
    let stroke-width = width * stroke-ratio
    let bar-depth-at(x) = height * (depth-left + (depth-right - depth-left) * (x / width))
    let bar-count = calc.ceil((width - start-x) / bar-step)

    place(top + left, curve(
      stroke: (
        paint: color,
        thickness: stroke-width,
        join: "miter",
        cap: "butt",
      ),
      ..range(bar-count)
        .map(i => {
          let x-left = start-x + i * bar-step
          let x-right = x-left + bar-width
          (
            curve.move((x-left, 0pt)),
            curve.line((x-left, bar-depth-at(x-left))),
            curve.line((x-right, bar-depth-at(x-right))),
            curve.line((x-right, 0pt)),
          )
        })
        .flatten(),
    ))
  })
]

#cover-bars()

#place(
  top + left,
  dx: 5%,
  dy: 5%,
  image("assets/series.svg", width: 30%),
)

#place(
  bottom + right,
  dx: -5%,
  dy: -15%,
  image("assets/title.svg", width: 75%),
)


#place(bottom + right, dx: -35%, dy: -15%, cover-text(size: 15pt)[华罗庚])

#place(bottom + center, dy: -3%, cover-text(size: 10pt)[上海教育出版社])

#pagebreak(weak: true)
