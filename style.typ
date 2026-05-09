#import "fontawesome.typ": *

#let chiline() = {
  v(-8pt)
  line(length: 100%, stroke: gray)
  v(-8pt)
}

#let iconlink(
  uri,
  label: "",
  icon: link-icon,
) = {
  if label != "" {
    link(uri)[#text[#fa[#icon]] #label]
  } else {
    link(uri)[#text[#fa[#icon]]]
  }
}

#let ghrepo(
  user_repo,
  add_link: true,
  icon: true,
) = {
  if add_link {
    let (user, repo) = user_repo.split("/")
    let label = [#text(fill: rgb(70, 70, 70))[#user]/#text(weight: "semibold")[#repo]]
    if icon {
      iconlink("https://github.com/" + user_repo, label: label, icon: github)
    } else {
      link("https://github.com/" + user_repo)[#label]
    }
  } else {
    [#fa[#icon] #user_repo]
  }
}

#let cventry(
  tl: lorem(2),
  tr: "",
  bl: "",
  br: "",
  content,
) = {
  block(
    inset: (bottom: 0.2em),
    text(weight: "bold", size: 1.16em)[#tl]
      + h(1fr)
      + tr
      + linebreak()
      + if bl != "" or br != "" {
        bl + h(1fr) + br + linebreak()
      }
      + content,
  )
}

// 技术栈高亮：深蓝色，从正文中跳脱
#let tech(body) = text(font: "Palatino Linotype", fill: rgb("#1e5a85"), weight: "bold")[#body]

// 成果高亮：加粗
#let res(body) = text(weight: "extrabold")[#body]

// 灰色注释：降低视觉干扰
#let note(body) = text(fill: gray, size: 0.9em)[#body]

#let style(show_page_number: false, body) = {
  let fonts = (
    "Noto Serif CJK SC",
    "Noto Serif",
    "Noto Sans CJK SC",
    "Times New Roman",
  )
  show heading.where(
    level: 1,
  ): set text(
    size: 20pt,
    font: fonts,
    weight: "bold",
  )

  show heading.where(
    level: 2,
  ): it => text(
    size: 12pt,
    font: fonts,
    weight: "bold",
    block(
      v(0.2em) + chiline() + v(0.14em) + it + v(0.2em),
    ),
  )
  set list(marker: ([•], [‣]), spacing: 0.95em)

  show link: it => underline(offset: 1.8pt, it)
  set page(
    margin: (x: 0.6cm, y: 1cm),
    numbering: if show_page_number { "1 / 1" } else { none },
  )
  set par(justify: true, leading: 0.86em)
  set text(font: fonts, size: 10pt)

  body
}
