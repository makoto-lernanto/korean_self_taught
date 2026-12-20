// =============================
// Paĝaj Agordoj (Page Settings)
// =============================
#let page-all = (
  width: 210mm, // Larĝo de la paĝo (A4)
  height: 297mm, // Alto de la pao (A4)
  mar-t: 16mm, // Supra marĝeno
  mar-b: 16mm, // Suba marĝeno
  mar-x: 20mm, // Flankaj marenoj (maldekstra kaj dekstra)
)

// =========================================================================
// Agordoj por la antaŭparolaj paĝoj (sen ĉapitraj indeksoj, kun paĝnumeroj)
// =========================================================================
#let page-pre = (
  index: false, // Ne montri ĉapitran indekson
  pagenum: true, // Montri paĝnumerojn
  outline: false, // Ne inkluzivi en la enhavtabelo
  header: false, // Ne montri kaplinion
)

// ================================================================
// Lingvaj kaj Tipografiaj Agordoj (Language & Typography Settings)
// ================================================================
#let lans = (
  chapter-sty: "1.", // Stilo de ĉapitroj (arabaj ciferoj)
  appendix-sty: "A.", // Stilo de apendicoj (majusklaj literoj)
  equation: auto, // Aŭtomata numerado de ekvacioj
  image: auto, // Aŭtomata numerado de bildoj
  table: auto, // Aŭtomata numerado de tabeloj
  raw: auto, // Etikedo por kodaj blokoj (anstataŭ "Listing")
)

// ===============
// Tiparaj Agordoj
// ===============
#let serif-font = (
  // Serifa tiparo por la efa teksto
  "Noto Serif",
  "Noto Serif TC",
  "Noto Serif KR",
)
#let sans-font = (
  // Senserifa tiparo por titoloj
  "Noto Sans",
  "Noto Sans TC",
  "Noto Sans KR",
)

#let raw-font = (
  "Noto Sans Mono",
)

#let ipa-font = (
  "Charis SIL",
)

// Agordoj de la ĉefa teksto
#let main-text = (
  size: 10pt, // Grandeco de la tiparo
  font: serif-font, // Uzi la serifan tiparon
  ligatures: true, // Ebligi ligaturojn (ekz. fi, fl)
)

// =======================================
// Paragrafaj Agordoj (Paragraph Settings)
// =======================================
#let paras = (
  lstind: 1em, // Unulinia krommarĝeno (indent)
  ispace: main-text.size, // Spaco inter linioj
  bspace: main-text.size, // Spaco inter paragrafoj (bloka spaco)
)

// ==========================================
// Stilaj Agordoj de Titoloj (Heading Styles)
// ==========================================

// Titolo de Nivelo 1 (Ĉapitro)
#let heading1-sty = (
  upspace: page-all.height * 0.07, // Supra spaco (relativa al paĝa alto)
  downspace: 0.6em, // Suba spaco
  image: true, // Ebligi bildojn en la titolo
  index: false, // Ne montri en la ĉapitra indekso
  text: (
    size: 20pt, // Grandeco de la teksto
    font: sans-font, // Senserifa tiparo
  ),
)

// Titolo de Nivelo 2 (Sekcio)
#let heading2-sty = (
  upspace: 1em,
  downspace: 0.4em,
  mark: "", // Marko (nuna estas malplena)
  mark-gutter: 2mm, // Interspaco de la marko
  text: (
    size: 15pt,
    font: sans-font,
  ),
)

// Titolo de Nivelo 3 (Subsekcio)
#let heading3-sty = (
  upspace: 1em,
  downspace: 0.4em,
  mark: "",
  mark-gutter: 2mm,
  text: (
    size: 13pt,
    font: sans-font,
  ),
)

// Titolo de Nivelo 4 (Sub-subsekcio)
#let heading4-sty = (
  upspace: 1em,
  downspace: 0.4em,
  mark: "",
  mark-gutter: 2mm,
  text: (
    size: 11pt,
    font: sans-font,
  ),
)

// =======================================
// Stilo de la Enhavtabelo (Outline Style)
// =======================================
#let outline-sty = (
  depth: 3, // Profundeco de la enhavtabelo (3 niveloj)
  level1-text: (
    // Stilo de la 1-a nivelo
    size: 10pt,
    font: serif-font,
  ),
  level2-text: (
    // Stilo de la 2-a nivelo
    size: 10pt,
    font: serif-font,
  ),
  level3-text: (
    // Stilo de la 3-a nivelo
    size: 10pt,
    font: serif-font,
  ),
  other-text: (
    // Stilo de aliaj niveloj
    size: 10pt,
    font: serif-font,
  ),
  fill: ".", // Pleniga signo inter titolo kaj paĝnumero (punktoj)
)

// Aldoni la grandecon de la kaplinia skatolo al la enhavtabelaj agordoj
#outline-sty.insert("headbox-size", outline-sty.level1-text.size * 5)

// ===========================================
// Agordoj de Helpaj Tekstoj (Header & Footer)
// ===========================================
#let aux-text = (
  header-text: (
    // Stilo de la kaplinia teksto
    size: 7.5pt,
    font: serif-font,
  ),
  footer-text: (
    // Stilo de la piedlinia teksto
    size: 7.5pt,
    font: serif-font,
  ),
)

// =========================
// Kolora Temo (Color Theme)
// =========================
#let color = (
  theme: black, // Ĉefa koloro de la temo
  sect: black, // Koloro de sekcioj/titoloj
  cite: green, // Koloro de citaĵoj
  link: red, // Koloro de ligiloj
)


// Ne rompu vorton ĉe spaceto (uzata en tabeloj kaj IPA).
#let nobr(s) = box(s.replace(" ", "\u{00A0}"))

#let scene(title, rows) = block(
  width: 100%,
  fill: luma(248),
  stroke: (left: 2pt + luma(170)),
  inset: (left: 12pt, right: 12pt, top: 8pt, bottom: 9pt),
  radius: 2pt,
  breakable: true,
)[
  #set par(first-line-indent: 0em, justify: false, leading: 0.55em)
  #text(size: 9pt, weight: 700, fill: luma(70))[情境對話｜#title]
  #v(1em)
  #for (who, ko, ipa, zh) in rows {
    block(above: 0pt, below: 5pt, breakable: false)[
      #set par(first-line-indent: 0em, justify: false, leading: 0.55em)
      #grid(
        columns: (4.5em, 1fr),
        column-gutter: 8pt,
        text(font: sans-font, weight: 700, size: 9pt)[#who],
        [
          #text(size: 10pt)[#ko] #h(0.45em) #text(size: 8.5pt, fill: luma(90))[#ipa] \
          #text(size: 8.5pt, fill: luma(90))[#zh]
        ],
      )
    ]
  }
]

// ==========================================
// Kalkuliloj kaj statoj (nomoj en Esperanto)
// ==========================================

#let ĉapitro-komputilo = counter("ĉapitro-komputilo")       // Kalkulilo de ĉapitroj
#let ĉapitro-titolo = state("ĉapitro-titolo", none)         // Nomo de ĉapitro
#let sekcio-titolo = state("sekcio-titolo", none)           // Nomo de subĉapitro
#let apendico-judilo = state("apendico-judilo", false)      // Indikilo pri apendica medio
#let apendico-komputilo = counter("apendico-komputilo")     // Kalkulilo de apendicaj ĉapitroj
#let ĉapitro-bildo = state("ĉapitro-bildo", none)           // Kapbilda medio
#let agordi-ĉapitro-bildon(bildo) = { ĉapitro-bildo.update(bildo) } // Ĝisdatigi la kapbildon

#let mark-display(switch, mark, inset, width) = {
  if switch == none { return }
  place(dx: -width)[
    #block(width: width)[
      #align(right, mark + h(inset))
    ]
  ]
}

#let remark(it) = context {
  set par(
    first-line-indent: 0em,
    justify: true,
    linebreaks: "optimized",
  )
  let body = {
    box(baseline: 0.15em, image("flag.svg", width: 1.5em)) + h(0.5em) + it
  }
  block(
    fill: luma(240),
    inset: 8pt,
    radius: 2pt,
    width: 100%,
    body,
  )
}

#let cover-environment(
  title: [],
  author: (),
  cover-image: none,
) = {
  set document(title: title, author: author, date: datetime.today()) // Agordi la titolon, aŭtoron kaj daton por la metadatumoj de PDF
  set page(
    width: page-all.width,
    height: page-all.height,
    margin: 0mm,
  )

  // Rendumi la kovrilon
  grid(
    rows: (60%, 10%, 8%, 8%),
    {
      set image(width: 100%)
      cover-image
    },
    [],
    [
      #align(
        center,
        text(
          font: sans-font,
          size: 28pt,
          [*#title*],
        ),
      )
      #v(9pt)
    ],
    [],
    grid(
      columns: (50%, 50%),
      [],
      [
        #align(
          right,
          text(font: serif-font, size: 12pt, fill: black)[*作者：#author* #h(80pt)], // Aŭtoro
        )
      ],
    ),
  )
}

// ============================================
// Ĝenerala stilo de paĝo, paragrafo kaj titolo
// ============================================

#let overall(body) = {
  // Paĝa stilo kaj kaplinio

  set page(
    width: page-all.width,
    height: page-all.height,
    margin: (
      top: page-all.mar-t,
      bottom: page-all.mar-b,
      left: page-all.mar-x,
      right: page-all.mar-x,
    ),
    header: {
      context {
        set text(..aux-text.header-text)
        let page-num = here().page()
        let chap-page = query(heading.where(level: 1))
        if chap-page.any(it => it.location().page() == page-num) {
          return
        }

        let section = none
        let chapters-before = chap-page.filter(it => it.location().page() < page-num)
        if chapters-before.len() > 0 {
          let chapter-page = chapters-before.last().location().page()
          let sections = query(heading.where(level: 2)).filter(it => {
            let p = it.location().page()
            p >= chapter-page and p <= page-num
          })
          // Montri sekcion nur se ĝi komenciĝas ĉe la supro de la paĝo;
          // alie montri la sekcion kiu estis malfermita ĉe la antaŭa paĝo.
          let top-limit = page-all.mar-t + 30pt
          let at-top = sections.find(it => {
            let loc = it.location()
            loc.page() == page-num and loc.position().y < top-limit
          })
          let chosen = if at-top != none {
            at-top
          } else {
            let prev = sections.filter(it => it.location().page() < page-num)
            if prev.len() > 0 { prev.last() }
          }
          if chosen != none {
            section = if chosen.numbering != none {
              [#numbering(chosen.numbering, ..counter(heading).at(chosen.location())) #h(0.3em) #chosen.body]
            } else {
              chosen.body
            }
          }
        }

        if ĉapitro-titolo.get() != none and section != none {
          set par(leading: 1em)
          box(width: 100%, inset: (bottom: 0.5em), stroke: (bottom: 0.5pt))[
            #grid(
              columns: (1fr, 1fr),
              h(1em) + box(ĉapitro-titolo.get()), h(1fr) + box(section) + h(1em),
            )
          ]
        }
      }
      counter(footnote).update(0) // Nuligi la piednotan kalkulilon por ĉiu paĝo (rekomenci numeradon)
    },
  )

  // Stilo de tekstaj paragrafoj
  set text(
    lang: "zh",
    region: "tw",
    ..main-text,
    weight: 450,
  )
  set par(
    leading: 1em,
    spacing: 1em,
    first-line-indent: (amount: 2em, all: true),
    justify: true,
    linebreaks: "optimized",
  )

  show raw: set text(font: raw-font, weight: 700)
  show regex("\\[[^\\[\\]\\n]+\\]"): it => box(text(font: ipa-font, weight: 400, it))

  // Tabeloj: griza kapvico, sen kadroj, kaj ne ĵusigu ĉelojn.
  set table(
    fill: (x, y) => (
      if y == 0 {
        luma(240)
      }
    ),
    stroke: none,
  )
  show table: set par(justify: false)

  show link: set text(fill: color.link) // Stilo de ligiloj
  set block(spacing: paras.bspace, breakable: true) // Stilo de bloko

  set enum(
    indent: paras.lstind,
    numbering: "1.a.i.",
    number-align: center,
  ) // Stilo de ordigitaj listoj (tri niveloj)

  set list(indent: paras.lstind, marker: ([•], [-], [\~])) // Stilo de neordigitaj listoj (tri niveloj)
  set terms(indent: 1em) // Stilo de difinaj listoj

  // Stilo de citaĵoj
  set cite(style: "ieee")
  show cite: it => text(color.cite, it)

  // Medio de bildoj kaj tabeloj
  show figure.where(kind: image).or(figure.where(kind: table)).or(figure.where(kind: raw)): set figure()
  show figure.where(kind: image).or(figure.where(kind: table)).or(figure.where(kind: raw)): it => align(center)[
    #if (it.placement == top) {
      it
      v(paras.ispace)
    } else if (it.placement == bottom) {
      v(paras.ispace)
      it
    } else {
      v(paras.ispace)
      it
      v(paras.ispace)
    }
  ]
  // Dependas de lans.image kaj lans.table en parameter.typ
  show figure.where(kind: image): set figure(supplement: lans.image)
  show figure.where(kind: table): set figure(supplement: lans.table)
  show figure.where(kind: raw): set figure(supplement: lans.raw)

  // Stilo de titoloj
  set heading(hanging-indent: 0em)

  body
}

// ==============
// Antaŭa materio
// ==============
#let front-matter(body) = {
  // Titoloj
  set heading(
    numbering: (..nums) => {
      if page-pre.index { numbering("I.1", ..nums) } else {
        if nums.pos().len() >= 2 { numbering("I.1", ..nums) }
      }
    },
    bookmarked: true,
    outlined: false,
  )
  show heading: set text(size: main-text.size)
  show heading.where(level: 1): set align(center)

  show heading.where(level: 1): it => {
    pagebreak()
    set text(..heading1-sty.text)
    set par(leading: 1em)
    counter(image).update(0)
    counter(table).update(0)
    counter(raw).update(0)
    context {
      let img = ĉapitro-bildo.get()
      if heading1-sty.image and img != none {
        set image(width: page-all.width, height: page-all.height * 0.3)
        place(dx: -page-all.mar-x, dy: -page-all.mar-t, img)
        place(
          dx: -page-all.mar-x,
          dy: -page-all.mar-t,
          block(
            width: page-all.width,
            height: page-all.height * 0.3,
          )[
            #align(left + bottom)[
              #v(3fr)
              #block(
                width: 65%,
                stroke: (0.7mm + color.theme),
                radius: 3.5mm,
                inset: 0.7em,
                fill: rgb("#FFFFFFAA"),
                it,
              )
              #v(1fr)
            ]
          ],
        )
        v(page-all.height * 0.3 - page-all.mar-t + 2em)
      } else {
        v(heading1-sty.upspace)
        it
        v(heading1-sty.downspace)
      }
    }
    if page-pre.header {
      ĉapitro-titolo.update(it)
      sekcio-titolo.update(none)
    }
    agordi-ĉapitro-bildon(none)
  }

  show heading.where(level: 2): it => {
    if page-pre.header { sekcio-titolo.update(it) }
    set text(..heading2-sty.text)
    v(heading2-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading2-sty.mark,
        heading2-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading2-sty.downspace)
  }

  show heading.where(level: 3): it => {
    set text(..heading3-sty.text)
    v(heading3-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading3-sty.mark,
        heading3-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading3-sty.downspace)
  }

  show heading.where(level: 4): it => {
    set text(..heading4-sty.text)
    v(heading4-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading4-sty.mark,
        heading4-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading4-sty.downspace)
  }

  // Paĝnumeroj
  set page(
    numbering: "i",
    footer: {
      set text(..aux-text.footer-text)
      context align(center, counter(page).display("- i -"))
    },
  )

  // Stilo de numerado por bildoj kaj tabeloj
  show figure.where(kind: image).or(figure.where(kind: table)).or(figure.where(kind: raw)): set figure(
    numbering: num => numbering("1.1", counter(heading).get().first(), num),
  )

  // Rekomenci la numeradon de paĝoj kaj ĉapitroj, kaj modifi la formulan etikedon
  counter(heading).update(0)
  counter(page).update(1)

  body
}

// ============
// Ĉefa materio
// ============
#let main-matter(body) = {
  // Titoloj
  set heading(
    numbering: "1.1",
    outlined: true,
  )
  show heading: set text(size: main-text.size)
  show heading.where(level: 1): set align(center)

  show heading.where(level: 1): set heading(
    numbering: lans.chapter-sty,
  )

  show heading.where(level: 1): it => {
    pagebreak()
    set text(..heading1-sty.text)
    set par(leading: 1em)
    counter(image).update(0)
    counter(table).update(0)
    counter(raw).update(0)
    context {
      let img = ĉapitro-bildo.get()
      if heading1-sty.image and img != none {
        set image(width: page-all.width, height: page-all.height * 0.3)
        place(dx: -page-all.mar-x, dy: -page-all.mar-t, img)
        place(
          dx: -page-all.mar-x,
          dy: -page-all.mar-t,
          block(
            width: page-all.width,
            height: page-all.height * 0.3,
          )[
            #align(left + bottom)[
              #v(3fr)
              #block(
                width: 65%,
                stroke: (0.7mm + color.theme),
                radius: 3.5mm,
                inset: 0.7em,
                fill: rgb("#FFFFFFAA"),
                it,
              )
              #v(1fr)
            ]
          ],
        )
        v(page-all.height * 0.3 - page-all.mar-t + 2em)
      } else {
        v(heading1-sty.upspace)
        it
        v(heading1-sty.downspace)
      }
    }
    ĉapitro-komputilo.step() // Kalkulilo de ĉapitroj +1
    ĉapitro-titolo.update(it)
    sekcio-titolo.update(none)
    agordi-ĉapitro-bildon(none)
  }

  show heading.where(level: 2): it => {
    sekcio-titolo.update(it)
    set text(..heading2-sty.text)
    v(heading2-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading2-sty.mark,
        heading2-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading2-sty.downspace)
  }

  show heading.where(level: 3): it => {
    set text(..heading3-sty.text)
    v(heading3-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading3-sty.mark,
        heading3-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading3-sty.downspace)
  }

  show heading.where(level: 4): it => {
    set text(..heading4-sty.text)
    v(heading4-sty.upspace)
    block[
      #mark-display(
        it.numbering,
        heading4-sty.mark,
        heading4-sty.mark-gutter,
        page-all.mar-x,
      )
      #it
    ]
    v(heading4-sty.downspace)
  }

  // Paĝnumeroj
  set page(
    numbering: "1",
    footer: {
      set text(..aux-text.footer-text)
      context {
        context align(center, counter(page).display("- 1 -"))
      }
    },
  )

  // Rekomenci la numeradon de paĝoj kaj ĉapitroj
  counter(heading).update(0)
  counter(page).update(1)

  // Stilo de numerado por bildoj kaj tabeloj
  show figure.where(kind: image).or(figure.where(kind: table)).or(figure.where(kind: raw)): set figure(
    numbering: num => numbering("1.1", counter(heading).get().first(), num),
  )

  body
}

// ========
// Apendico
// ========
#let back-matter(body, affect-main: false, unify: true) = {
  show bibliography: set bibliography(
    full: false,
    style: "ieee",
  )
  // Stilo de titoloj
  apendico-judilo.update(true)

  set heading(
    numbering: "A.1",
    outlined: true,
  )
  show heading.where(level: 1): set align(center)

  show heading.where(level: 1): set heading(
    numbering: lans.appendix-sty,
  )

  show heading.where(level: 1): it => {
    it
    if unify {
      apendico-komputilo.step()
    }
    if not affect-main {
      ĉapitro-komputilo.update(x => x - 1)
    }
  }

  // Medio por aparta numerado de apendicaj titoloj
  if unify {
    context counter(heading).update(apendico-komputilo.get())
  } else {
    counter(heading).update(0)
  }

  // Stilo de numerado por bildoj kaj tabeloj
  show figure.where(kind: image).or(figure.where(kind: table)).or(figure.where(kind: raw)): set figure(
    numbering: num => numbering("A.1", counter(heading).get().first(), num),
  )

  // Diversaj agordoj por blokoj (skatoloj)

  body
  apendico-judilo.update(false)
  if not affect-main { context counter(heading).update(ĉapitro-komputilo.get()) } // Restarigi la numeradon de la ĉefaj titoloj
}
