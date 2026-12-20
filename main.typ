#import "template/lib.typ": back-matter, cover-environment, front-matter, main-matter, overall

#cover-environment(
  title: "現代韓語入門",
  author: "Makoto Lernanto",
  cover-image: image("assets/kovrilo.webp"),
)

#show: overall

#front-matter([
  #include "src/front/preface.typ"
  #outline()
])

#show: main-matter
#include "src/main/chapter_1.typ"
#include "src/main/chapter_2.typ"
#include "src/main/chapter_3.typ"
#include "src/main/chapter_4.typ"

#back-matter([
  #bibliography("src/appendix/biblio.yml")
])
