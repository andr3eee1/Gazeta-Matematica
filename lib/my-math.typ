// ============================================================================
// my-math: sablonul folosit in toate rezolvarile din acest repo
//
//   #import "../lib/my-math.typ": *
//   #show: project.with(title: "...", author: "...", date: "...")
//   #problem(29486, author: "...")[enunt]
//   #proof[rezolvare]
// ============================================================================

// ---------------------------------------------------------------------------
// Notatii matematice
// ---------------------------------------------------------------------------

// Partea intreaga: floor(x) se scrie [x], ca in manualele romanesti
#let floor(body) = $lr([#body])$

// Partea fractionara: frp(x) se scrie {x}
#let frp(body) = $lr({#body})$

// Arc de cerc: arc(A B)
#let arc(body) = $accent(#body, "⏜")$

// ---------------------------------------------------------------------------
// Document
// ---------------------------------------------------------------------------

#let first-problem = state("my-math-first-problem", true)

#let project(title: "", author: "", date: none, body) = {
  set document(title: title, author: author)
  set page(paper: "a4", margin: (x: 2cm, y: 2.5cm), numbering: "1")
  set text(font: "New Computer Modern", size: 13pt, lang: "ro")

  align(center, {
    block(below: 1.82em, text(size: 1.75em, weight: "bold", title))
    block(below: 1.32em, text(size: 1.1em, author))
    if date != none { block(below: 1.2em, emph(date)) }
  })
  block(below: 0pt, line(length: 100%, stroke: 0.5pt + luma(170)))
  v(2.2em)

  body
}

// Enuntul, in chenar gri. Fiecare problema incepe pe pagina noua.
#let problem(number, author: none, body) = {
  context if not first-problem.get() { pagebreak(weak: true) }
  first-problem.update(false)
  v(1em)
  block(
    width: 100%,
    inset: 12pt,
    radius: 4pt,
    fill: luma(245),
    stroke: (left: 2.5pt),
    above: 0pt,
    below: 1.7em,
    {
      [*Problem #number*]
      parbreak()
      body
      if author != none {
        v(0.5em)
        align(right, emph[— #author])
      }
    },
  )
}

// Rezolvarea, incheiata cu patratel la dreapta
#let proof(body) = pad(left: 1em)[*Proof.* #body #h(1fr) $square$]
