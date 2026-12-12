#import "./lib.typ": book, fix-continuation-indent, font-kai, font-sans

#show: book

#{
  set par(first-line-indent: 0pt)
  include "cover.typ"
  include "title-page.typ"
  include "colophon.typ"
}

#include "chapters/intro.typ"

#outline(title: text(font: font-sans)[目录])

#counter(page).update(0)
#set page(
  header: counter(footnote).update(0),
  footer: context align(right, counter(page).display("– 1 –")),
)

#for i in range(1, 15) {
  fix-continuation-indent(include "chapters/chapter-" + str(i) + ".typ")
}
