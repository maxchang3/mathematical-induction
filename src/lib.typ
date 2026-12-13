#let is-ci = sys.inputs.at("ci", default: "false") == "true"
#let font-serif = if is-ci { "Noto Serif CJK SC" } else { "Noto Serif SC" }
#let font-sans = if is-ci { "Noto Sans CJK SC" } else { "Noto Sans SC" }
#let font-kai = "AR PL UKai"

#let gold = rgb("#e7c26e")
#let red = rgb("#a43e27")
#let cream = rgb("#f0eadbc3")

#let page-ref(target) = context link(target)[第 #counter(page).at(target).first() 页]

#let trim-ws(body) = {
  if type(body) != content or not body.has("children") { return body }
  let kids = body.children
  while kids.len() > 0 and kids.first() == [ ] { kids = kids.slice(1) }
  while kids.len() > 0 and kids.last() == [ ] { kids = kids.slice(0, -1) }
  kids.join()
}

// 避免公式、图表等块元素的下一行缩进
#let fix-continuation-indent(body) = {
  let is-inline-start(el) = (
    el.func() == text
      or (el.func() == math.equation and not el.block)
      or el.func() == ref
      or el.func() == strong
      or el.func() == emph
  )
  let walk(node) = {
    if type(node) != content { return node }
    if node.func() == enum {
      let fields = node.fields()
      let children = fields.remove("children").map(item => enum.item(item.at("number", default: auto), walk(item.body)))
      return enum(..fields, ..children)
    }
    if node.func() == enum.item {
      return enum.item(node.at("number", default: auto), walk(node.body))
    }
    if node.func() == list.item {
      return list.item(walk(node.body))
    }
    if not node.has("children") { return node }
    let immediately-after = false
    let out = ()
    for it in node.children {
      let cur = walk(it)
      if type(cur) != content {
        out.push(cur)
        continue
      }
      if immediately-after and is-inline-start(cur) {
        out.push(context h(-par.first-line-indent.amount))
      }
      out.push(cur)
      if cur != [ ] {
        immediately-after = false
      }
      if (
        (cur.func() == math.equation and cur.block)
          or cur.func() == enum
          or cur.func() == enum.item
          or cur.func() == list
          or cur.func() == list.item
      ) {
        immediately-after = true
      }
    }
    out.join(default: [])
  }
  walk(body)
}

#let correctly-indent-list-and-enum-items(doc) = {
  let first-line-indent() = if type(par.first-line-indent) == dictionary {
    par.first-line-indent.amount
  } else {
    par.first-line-indent
  }

  show list: li => {
    for (i, it) in li.children.enumerate() {
      let nesting = state("list-nesting", 0)
      let indent = context h((nesting.get() + 1) * li.indent)
      let marker = context {
        let n = nesting.get()
        if type(li.marker) == array {
          li.marker.at(calc.rem-euclid(n, li.marker.len()))
        } else if type(li.marker) == content {
          li.marker
        } else {
          li.marker(n)
        }
      }
      let body = {
        nesting.update(x => x + 1)
        it.body + parbreak()
        nesting.update(x => x - 1)
      }
      let content = {
        marker
        h(li.body-indent)
        body
      }
      context pad(left: int(nesting.get() != 0) * li.indent, content)
    }
  }

  show enum: en => {
    let start = if en.start == auto {
      if en.children.first().has("number") {
        if en.reversed { en.children.first().number } else { 1 }
      } else {
        if en.reversed { en.children.len() } else { 1 }
      }
    } else {
      en.start
    }
    let number = start
    for (i, it) in en.children.enumerate() {
      let item-num = it.at("number", default: auto)
      number = if type(item-num) == int { item-num } else { number }
      if en.reversed { number = start - i }
      let parents = state("enum-parents", ())
      let indent = context h((parents.get().len() + 1) * en.indent)
      let num = if en.full {
        context numbering(en.numbering, ..parents.get(), number)
      } else {
        numbering(en.numbering, number)
      }
      let max-num = if en.full {
        context numbering(en.numbering, ..parents.get(), en.children.len())
      } else {
        numbering(en.numbering, en.children.len())
      }
      num = context box(
        width: measure(max-num).width,
        align(right, text(overhang: false, num)),
      )
      let body = {
        parents.update(arr => arr + (number,))
        it.body + parbreak()
        parents.update(arr => arr.slice(0, -1))
      }
      if not en.reversed { number += 1 }
      let content = {
        num
        h(en.body-indent)
        body
      }
      context pad(left: int(parents.get().len() != 0) * en.indent, content)
    }
  }
  doc
}

#let example(title: none, numbered: true, body) = figure(
  kind: "example",
  supplement: [例],
  numbering: if numbered { "1" } else { none },
  caption: if title != none { title } else { none },
  body,
)

#let theorem(title: none, body) = figure(
  kind: "theorem",
  supplement: [定理],
  numbering: "1",
  caption: if title != none { title } else { none },
  body,
)

#let lead-block(title, title-font: font-sans, body-font: none, above: 1.2em, body) = block(
  width: 100%,
  breakable: true,
  above: above,
  below: 1.2em,
)[#parbreak()#text(font: title-font, weight: "bold")[#title]#h(0.8em)#if body-font != none {
    text(font: body-font)[#fix-continuation-indent(trim-ws(body))]
  } else {
    fix-continuation-indent(trim-ws(body))
  }]

#let proof(title: "证明", body) = lead-block(title, title-font: font-serif, above: 1.2em, body)

#let remark(title: "注", body) = lead-block(title, body-font: font-kai, above: 1.3em, body)

#let exercise(title: "思考题", body) = lead-block(title, above: 1.4em, body)

#let figure-title(it) = text(font: font-sans, weight: "bold")[#it.supplement#if (
    it.numbering != none
  ) [ #it.counter.display(it.numbering)]#if it.caption != none [（#it.caption.body）]]

#let book(doc) = {
  set document(title: "数学归纳法", author: "华罗庚")

  set page(
    width: 130mm,
    height: 184mm,
    margin: (x: 15mm, y: 18mm),
  )

  set text(
    font: font-serif,
    size: 10pt,
    lang: "zh",
    top-edge: "ascender",
    bottom-edge: "descender",
  )

  set par(first-line-indent: (amount: 2em, all: true), justify: true)

  set heading(numbering: "一 ")

  show heading: it => {
    if it.level == 1 {
      pagebreak(weak: true)
      counter(math.equation).update(0)
      counter(figure.where(kind: "example")).update(0)
      counter(figure.where(kind: "theorem")).update(0)
    }
    set align(center)
    set text(font: font-kai)
    v(1em)
    it
    v(1em)
  }

  // 带标签的 display 公式才显示编号
  show: body => context {
    let labels = query(math.equation.where(block: true)).filter(eq => eq.has("label")).map(eq => eq.label).dedup()
    if labels.len() > 0 {
      show selector.or(..labels): set math.equation(numbering: "(1)")
      body
    } else {
      body
    }
  }

  // 公式与例题/定理引用，支持自定义前缀
  show ref.where(form: "normal"): it => {
    let el = it.element
    if el != none and el.func() == math.equation and el.numbering != none {
      let num = numbering("1", ..counter(math.equation).at(el.location()))
      if it.supplement == auto or it.supplement == none {
        link(el.location())[（#num）式]
      } else {
        link(el.location())[#it.supplement（#num）]
      }
    } else if el != none and el.func() == figure and el.kind in ("example", "theorem") {
      let num = numbering("1", ..el.counter.at(el.location()))
      link(el.location())[#el.supplement#num]
    } else {
      it
    }
  }

  // 长推导允许跨页断行
  show math.equation.where(block: true): set block(breakable: true)

  // 让列表排版和段落一样
  show: correctly-indent-list-and-enum-items

  set enum(numbering: "（1）", indent: 2em, body-indent: 0.1em)

  // 例题与定理样式
  show figure.where(kind: "example"): it => block(
    width: 100%,
    breakable: true,
    above: 1.5em,
    below: 1.2em,
  )[
    #align(left)[#figure-title(it)#h(0.8em)#fix-continuation-indent(trim-ws(it.body))]
  ]

  show figure.where(kind: "theorem"): it => block(
    width: 100%,
    breakable: false,
    above: 1.5em,
    below: 1.2em,
  )[
    #align(left)[#figure-title(it)#h(0.8em)#text(font: font-kai)[#fix-continuation-indent(trim-ws(it.body))]]
  ]

  set footnote(numbering: "①")
  show footnote.entry: it => {
    let loc = it.note.location()
    set par(first-line-indent: 0em)
    show math.equation.where(block: true): set align(left)
    show math.equation.where(block: true): set block(breakable: false, above: 0.2em, below: 0.2em)
    block(
      width: 100%,
      breakable: false,
      grid(
        columns: (auto, 1fr),
        column-gutter: 0.4em,
        numbering("①", ..counter(footnote).at(loc)), it.note.body,
      ),
    )
  }

  doc
}
