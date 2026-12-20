#import "@preview/cetz:0.5.3": *

#set page(width: 30cm, height: 20cm, margin: 0cm, fill: white)

#canvas(length: 5 / 12 * 1cm, {
  import draw: *

  rect((-36, -24), (36, 24), fill: white, stroke: none)

  circle((0, 0), radius: 12, fill: rgb("#cd2e3a"), stroke: none)

  let rotate-point(p, angle) = {
    let c = calc.cos(angle)
    let s = calc.sin(angle)
    (p.at(0) * c - p.at(1) * s, p.at(0) * s + p.at(1) * c)
  }

  let flag-point(p, angle) = {
    let rotated = rotate-point(p, angle)
    (rotated.at(0), -rotated.at(1))
  }

  let blue-edge = ()
  for i in range(91) {
    let a = (-90 - 2 * i) * 1deg
    blue-edge.push(flag-point((6 * calc.cos(a), -6 + 6 * calc.sin(a)), -56.31deg))
  }
  for i in range(91) {
    let a = (-90 + 2 * i) * 1deg
    blue-edge.push(flag-point((6 * calc.cos(a), 6 + 6 * calc.sin(a)), -56.31deg))
  }
  for i in range(91) {
    let a = (90 + 2 * i) * 1deg
    blue-edge.push(flag-point((12 * calc.cos(a), 12 * calc.sin(a)), -56.31deg))
  }
  line(..blue-edge, closed: true, fill: rgb("#0047a0"), stroke: none)

  let draw-trigrams(angle) = {
    for y in (-25, -22, -19, 19, 22, 25) {
      line(
        flag-point((-6, y), angle),
        flag-point((6, y), angle),
        stroke: (paint: black, thickness: 2 * 5 / 12 * 1cm),
      )
    }
  }

  draw-trigrams(-56.31deg)
  draw-trigrams(-123.69deg)

  line(
    flag-point((0, 17), -56.31deg),
    flag-point((0, 27), -56.31deg),
    stroke: (paint: white, thickness: 2 * 5 / 12 * 1cm),
  )
  for (start, stop) in ((-23.5, -20.5), (17, 20.5), (23.5, 26.5)) {
    line(
      flag-point((0, start), -123.69deg),
      flag-point((0, stop), -123.69deg),
      stroke: (paint: white, thickness: 2 * 5 / 12 * 1cm),
    )
  }
})
