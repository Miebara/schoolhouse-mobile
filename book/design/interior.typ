
#let author = "Miebara Rommel"
#set document(title: "Broken Wings. A History of Aviation Crises in Nigeria", author: author)
#let ink = luma(0)
#let serif = "Source Serif 4"
#let disp = "Libre Caslon Display"
#let sans = "Barlow"
#let label(b, size: 8.2pt) = text(font: sans, size: size, weight: 500, tracking: .12em, upper(b))
#let running = state("running", none)
#set text(font: serif, size: 10.15pt, lang: "en", region: "gb", stretch: 75%, fill: ink, hyphenate: true)
#set smartquote(enabled: false)
#set par(justify: true, leading: .66em, spacing: .66em, first-line-indent: 1.25em)
#let nh(b) = text(hyphenate: false, b)
#let isopen(p) = query(<open>).any(m => m.location().page() == p)
#let isblank(p) = {
  let ends = query(<end>).filter(m => m.location().page() < p)
  if ends.len() == 0 { return false }
  if p > query(<fin>).first().location().page() { return true }
  let e = ends.last().location().page()
  let o = query(<open>).filter(m => m.location().page() > e)
  o.len() > 0 and o.first().location().page() > p
}
#set page(width: 6in, height: 9in, margin: (inside: .88in, outside: .67in, top: .88in, bottom: .92in),
  header-ascent: 38%, footer-descent: 38%, numbering: "i",
  header: context {
    let p = here().page()
    if p < 7 or isopen(p) or isblank(p) { return }
    if calc.even(p) { align(left, label[Broken Wings]) } else { align(right, label(running.get())) }
  },
  footer: context {
    let p = here().page()
    if p < 7 or isblank(p) or query(<nofolio>).any(m => m.location().page() == p) { return }
    let n = counter(page).display()
    align(if calc.even(p) { left } else { right }, text(font: sans, size: 9.5pt, weight: 500, n))
  })
#let nt(b) = h(0pt, weak: true) + super(typographic: false, size: .62em, baseline: -.46em, text(font: serif, b))
#let lead(b) = text(size: .84em, tracking: .07em, b)
#let flushp(b) = par(first-line-indent: 0pt, b)
#let turn(to) = { [#metadata(none)<end>]; pagebreak(weak: false, to: to) }
#let mainmatter() = { turn("odd"); counter(page).update(1); [#metadata(none)<main>] }
#let fresh = state("fresh", false)
#let part(n, t) = {
  turn("odd"); running.update(t)
  [#metadata(none)<open>#metadata(none)<nofolio>]
  [#metadata((kind: "part", n: n, t: t))<toc>]
  v(2.05in)
  align(center, { label(size: 10pt)[Part #n]; v(.16in); line(length: .5in, stroke: .6pt); v(.12in)
    par(justify: false, leading: 13pt, text(font: disp, size: 33pt, hyphenate: false, t)) })
}
#let chapter(n, t, kicker: [], first: false, compact: false) = {
  if not first { turn("odd") }
  running.update(t)
  [#metadata(none)<open>]
  [#metadata((kind: "ch", n: n, t: t, k: kicker))<toc>]
  if not compact { v(.62in) }
  if n != [] { text(font: disp, size: 46pt, n); v(.02in) } else if kicker != [] { label(size: 10pt, kicker); v(.08in) }
  line(length: .5in, stroke: .6pt); v(.1in)
  par(justify: false, first-line-indent: 0pt, leading: 10pt, text(font: disp, size: 25pt, hyphenate: false, t))
  v(if compact { .12in } else { .42in })
}
#let section(t) = block(above: 1.75em, below: .85em, sticky: true, breakable: false,
  par(justify: false, first-line-indent: 0pt, text(font: serif, size: 11pt, weight: 600, hyphenate: false, t)))
#let fig(file, cap, short, n, pos: auto) = {
  let b = block(width: 100%, breakable: false, align(left, { [#metadata((n: n, t: short))<fig>]
    align(center, image("figures/" + file, width: if n == 1 { 95% } else { 100% })); v(.55em)
    par(justify: false, first-line-indent: 0pt, leading: .5em, text(font: sans, size: 9pt, hyphenate: false, [#text(weight: 600)[Figure #n.] #cap])) }))
  if pos == none { b } else { place(pos, float: true, clearance: 1.5em, b) }
}
#let photo(file, cap, credit, w) = place(auto, float: true, clearance: 1.5em, block(width: 100%, breakable: false, align(left, { [#metadata(none)<photo>]
  align(center, image(file, width: w)); v(.5em)
  align(if w < 3.6in { center } else { left }, block(width: calc.max(w, 3.4in), align(left, { par(justify: false, first-line-indent: 0pt, leading: .5em, text(font: sans, size: 9pt, hyphenate: false, cap)); v(.35em)
    par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 7.6pt, fill: luma(30%), hyphenate: false, credit)) }))) })))
#let cell(b, w: 400) = block(breakable: false, par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 9pt, weight: w, hyphenate: false, b)))
#let tbl4(..c) = { v(.6em); table(columns: (1.05fr, 1.25fr, 1.35fr, 1.1fr), inset: (x: 4pt, y: 5pt), stroke: none, align: left + top,
  table.hline(stroke: .8pt), table.header(..c.pos().slice(0, 4).map(b => cell(b, w: 600))), table.hline(stroke: .5pt),
  ..c.pos().slice(4).chunks(4).map(r => (cell(r.at(0), w: 600), ..r.slice(1).map(cell), table.hline(stroke: .3pt + luma(55%)))).flatten()); v(.6em) }
#let tbl2(..c) = table(columns: (1.15in, 1fr), inset: (x: 0pt, y: 3.6pt), column-gutter: 9pt, stroke: none, align: left + top,
  ..c.pos().slice(2).chunks(2).map(r => (par(justify: false, first-line-indent: 0pt, leading: .45em, text(font: sans, size: 9.4pt, weight: 600, hyphenate: false, r.at(0))),
    par(justify: false, first-line-indent: 0pt, leading: .52em, text(size: 9.2pt, r.at(1))))).flatten())
#let entry(b) = block(below: .75em, breakable: false, par(justify: false, first-line-indent: 0pt, hanging-indent: 1em, leading: .56em, text(size: 9.6pt, b)))
#let srcs(b) = b
#let srchead(t) = block(above: 1.6em, below: .7em, sticky: true, text(font: serif, size: 9.6pt, weight: 600, t))
#let url(u) = link(u, text(size: .96em, u.replace(regex("([/?&=._%-])"), m => m.captures.at(0) + "\u{200B}")))
#let src(n, b) = block(below: .36em, breakable: true, grid(columns: (1.75em, 1fr), text(font: sans, size: 7.9pt, weight: 500, str(n)),
  par(justify: false, first-line-indent: 0pt, leading: .42em, text(font: serif, size: 7.5pt, hyphenate: false, b))))

// ---------- preliminaries
#set par(first-line-indent: 0pt)
#v(2.3in)
#align(center, text(font: disp, size: 23pt)[Broken Wings])
#pagebreak() #pagebreak()
#v(1.35in)
#align(center)[
  #par(leading: 24pt, text(font: disp, size: 60pt)[Broken \ Wings])
  #v(.2in) #line(length: .5in, stroke: .6pt) #v(.16in)
  #text(size: 13pt, style: "italic")[A History of Aviation Crises in Nigeria]
  #v(2.35in)
  #text(font: sans, size: 14pt, weight: 500, tracking: .12em, upper(author))
]
#pagebreak()
#v(1fr)
#[#set text(size: 8.4pt); #set par(justify: false, leading: .55em, spacing: 1em)
Copyright © 2026 #author

All rights reserved. No part of this book may be reproduced, stored or transmitted in any form or by any means without the written permission of the author, except for brief quotations in reviews and in scholarly work.

First edition

ISBN 978-0-00-000000-2

The charts and diagrams were drawn for this book. Map outlines are from Natural Earth, which is in the public domain.

The photographs belong to the people and archives named beside them, or are in the public domain. They are listed at the back with the terms on which they are used. The Creative Commons photographs are printed here in black and white and keep their own licences.

This book reports on accidents, inquiries and court cases from published sources, which are listed at the back. An allegation or a charge is not a finding of guilt.

Set in Source Serif, Libre Caslon Display and Barlow Condensed.]
#pagebreak()
#v(2.2in)
#align(center, block(width: 3.1in, par(justify: false, leading: .75em, text(size: 11.5pt, style: "italic", hyphenate: false)[For the passengers, the crews and the people on the ground, and for the families who are still asking.])))
#[#metadata(none)<end>] #pagebreak() #pagebreak()
#[#metadata(none)<open>]
#v(.1in)
#text(font: disp, size: 25pt)[Contents]
#v(.12in)
#context {
  let row(l, m, size: 10pt, ind: 0pt) = block(above: .53em, below: .53em, link(m.location(), grid(columns: (1fr, auto), column-gutter: 10pt, l,
    text(font: sans, size: 10pt, weight: 500, numbering(m.location().page-numbering(), ..counter(page).at(m.location()))))))
  for m in query(<toc>) {
    let e = m.value
    if e.kind == "part" { block(above: 1.35em, below: .75em, sticky: true, breakable: false, label(size: 8.6pt)[Part #e.n. #e.t]) }
    else if e.n != [] { row(grid(columns: (1.9em, 1fr), text(font: sans, weight: 500, e.n), e.t), m) }
    else { row(if e.k != [] and e.k != [] [#e.k. #e.t] else [#e.t], m) }
  }
  pagebreak()
  block(above: 1.35em, below: .75em, sticky: true, label(size: 8.6pt)[Maps, charts and diagrams])
  for m in query(<fig>) { row(par(justify: false, leading: .45em, text(size: 8.8pt)[#m.value.t]), m) }
}
#set par(first-line-indent: 1.25em)
#chapter([], [A Note from the Author], kicker: [])

#flushp[#lead[THIS BOOK IS BUILT] from accident reports, court rulings, laws, diplomatic cables, medical papers and the work of newspaper reporters who were there. #nh[Every] fact that matters carries a small number, and the number leads to a source at the back of the book with an address where the reader can go and look.]

#nh[Because] I did not interview anyone for it, where a survivor or a widow or a minister speaks in these pages, the words were spoken to somebody else, in public, and the note says to whom. #nh[Where] a cockpit speaks, the words come from a recording that investigators transcribed. #nh[Nobody] has been invented, and no scene has been filled in with weather or feelings that the record does not contain.

Only words already spoken in public could be used under that rule, and some of the people I would most like to have heard from left none that I could find. Some reports have never been released either. The clearest case is the #nh[Hercules] transport of the #nh[Nigerian] Air #nh[Force], numbered NAF 911, that crashed into a swamp at #nh[Ejigbo], on the edge of #nh[Lagos], on 26 #nh[September] 1992. I know of no crash of a #nh[Nigerian] military aircraft that killed more people. The government of the day counted 163 dead, and its report is still closed to the public.#nt[1,2] #nh[Chapter] 5 tells what is known. When the trail stops there, or anywhere else in the book, the text says that it stops.

#nh[Where] the sources disagree, the text gives the official or best supported figure, and says so when the disagreement matters. When I say what I think, I use the word I, so that a reader can tell an opinion from a finding.

#nh[Investigators] write reports to prevent the next accident and not to settle guilt, and a finding is not a conviction. #nh[Several] living people are named here in connection with allegations or charges, among them the former aviation minister Hadi #nh[Sirika]. #nh[Where] they have denied them the denial is in the text, and where a court has not ruled I have said so. For every person accused of something here I looked for a published reply, and where I found none the text usually says that too.

#nh[While] I was putting the finishing touches to this book, in #nh[October] 2026, there was another accident. On #nh[Monday] 5 #nh[October] an ATR 42 of the #nh[Nigerian] Air #nh[Force], on its way from #nh[Benin] City to #nh[Lagos], crashed into a swamp near the naval base at #nh[Igbokoda], on the coast of Ondo #nh[State]. All 25 people on board died.#nt[3,4,5] I postponed the publication of the book so that it could be brought up to date and they could be included. #nh[Chapter] 11 tells what is known of the crash and gives their names.

The book closes on 23 #nh[December] 2026. Some of the stories in it had not ended by that date. The two trials of Hadi #nh[Sirika], a former minister of aviation, were adjourned, one to 4 #nh[February] 2027 and the other to 23 #nh[March], and some former workers of #nh[Nigeria] #nh[Airways] had still not been paid.#nt[6,7,8]

#chapter([], [The Places in This Book], kicker: [], compact: true)

#fig("fig-10-map.pdf", [The twelve accidents told in this book, numbered in the order in which they happened. The table after Chapter 11 uses the same numbers. Crash positions are approximate and are set from the distances and place names in the accident reports. Outlines are from Natural Earth.], [The twelve accidents told in this book, numbered in the order in which they happened.], 1, pos: none)

#turn("odd")
#set page(numbering: "1")
#counter(page).update(1)
#[#metadata(none)<main>]

#chapter([], [Two Pieces of Paper], kicker: [Introduction], first: true)

#flushp[#lead[THE FIRST IS A] form filled in at #nh[Accra] in July 1991. A specialist had measured the tyres of an old DC\-8, hired from the #nh[Canadian] airline #nh[Nationair] to carry #nh[Nigerian] pilgrims home from #nh[Mecca]. He wrote down 160 for one tyre and 155 for another, in blue ink, and both were too low. Some time later another hand went over the numbers in black and made them look right. The investigators found no sign that anybody had put air in the tyres. Four days after the measurement, on 11 July, the aircraft took off from #nh[Jeddah] on them as #nh[Nigeria] #nh[Airways] flight 2120 and caught fire, and all 261 people on board died.#nt[9]]

The second piece of paper never went near an aircraft, and it surfaced in June 2026, when four elderly people who had worked for #nh[Nigeria] #nh[Airways] travelled to #nh[Abuja] to ask for money that they had been owed since the airline closed 23 years before. They were Ore #nh[Salako], #nh[Ayuba] #nh[Kyari], Prex #nh[Porbeni] and #nh[Chris] #nh[Aligbe]. #nh[Officials] at the finance ministry told them that nothing could be done, because the document that bore the approval of #nh[President] Bola #nh[Tinubu] could not be found.#nt[10,11] Two months later it was reported to have turned up.#nt[12]

The tyre record was false and the letter of approval went missing. #nh[Between] them lies the subject of this book, which is what happens when the people who fly, and the people who keep them flying, depend on records that nobody is made to answer for.

#section[What broke]

#flushp[#nh[People] who hear the title of this book sometimes expect a story about machines. #nh[There] are machines in it, and some of them failed, but in most of the crashes that were explained something had gone wrong before the crew were tested. In several of them, the #nh[Jeddah] fire above all, it had gone wrong on paper.]

Bad paper did not cause every crash. When ADC #nh[Flight] 086 fell into the lagoon at #nh[Ejirin] in 1996, the errors had been made in minutes, by a qualified crew and by a control service whose staff the report found short of training. When an EAS #nh[Airlines] jet fell on Kano in 2002, the investigators did not link the disorder in its logbooks to the fall. The loss of #nh[Bellview] #nh[Flight] 210 in #nh[October] 2005 was never explained at all. #nh[Slack] records were so common that most of the flights made under them landed safely. But they hid the faults that could have been caught, and after a crash they hid the reason.#nt[13,14]

In 2007 the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization], the #nh[United] #nh[Nations] agency that sets the rules for flying, compared the results of its audits in 53 countries with their accident rates. #nh[Where] a country was weak at licensing, at inspection and at following up known dangers, the relationship with accidents was “very strong”.#nt[15] In 2020 #nh[Khadijah] #nh[Abdullahi] #nh[Habib] and #nh[Cengiz] #nh[Turkoglu] published in the journal #nh[Aerospace] a study of 70 accident reports issued in #nh[Nigeria] for the years 2009 to 2019. #nh[Maintenance] had played a part in 11, and in those 11 the maintenance factors that contributed most were weak oversight by the operator and the regulator, poor inspection and failure to follow procedures.#nt[16]

I find that hopeful, because these are things a country can mend. #nh[Nigeria] has shown that some of it can be done. Its regulator, the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], won the highest #nh[American] safety grade in 2010. The grade did not prevent the crash of Dana Air flight 992 at #nh[Lagos] on 3 June 2012, 21 months later, but no scheduled passenger airliner is known to have had a fatal accident in the country since.#nt[17,18]

None of this covers the armed forces. The ATR 42 that crashed at #nh[Igbokoda] in #nh[October] 2026 belonged to the air force, and I have found no full report on any #nh[Nigerian] military crash that the public can read.#nt[3]

#section[The toll]

#flushp[The twelve accidents in the chart killed more than 1,400 people, by the lowest official or standard count for each. They are the ones told at length here and not a complete list. #nh[Sixty] of them were pupils of #nh[Loyola] #nh[Jesuit] #nh[College] in #nh[Abuja], who were on their way home for #nh[Christmas] when #nh[Sosoliso] #nh[Flight] 1145 crashed at Port #nh[Harcourt] in #nh[December] 2005.#nt[19] The figures are less solid than bars on a page make them look. At Kano in 2002 the official count may be too low, or the popular one too high, and #nh[Chapter] 7 sets out the reasons for preferring the lower.#nt[13,20] #nh[Nobody] can say how many officers were on the #nh[Hercules] at #nh[Ejigbo] in 1992, because by more than one account there was no list.#nt[21,22]]

#fig("fig-01-toll.pdf", [Twelve accidents told in this book and the people they killed, in the air and on the ground. Kano 2002 uses the official report, and the Red Cross counted 149. Ejigbo 1992 uses the figure in accident databases, and the government of the day said 163.], [Twelve accidents told in this book and the people they killed, in the air and on the ground.], 2, pos: auto)

#section[Why a passenger has to trust]

#flushp[A passenger who lands safely at #nh[Abuja] has learned nothing about the tyres. He may have been carried by a careful company or by a lucky one, and the ticket looks the same. #nh[Economists] have a name for goods like this, whose quality the customer cannot judge even after using them. They call them credence goods, because all he can do is believe.#nt[23] The buyer of a bad used car, the subject of a famous paper by #nh[George] #nh[Akerlof] in 1970, at least finds out.#nt[24] So he relies on strangers. Some of them work for insurers, leasing companies and manufacturers, who have their own money at risk but do not answer to him, and the rest work for the state. An inspector looks at the form because he cannot. An investigator explains the last crash so that the next captain will know about it. Each of them holds something in trust for a person they will never meet. When the inspector stamps what he has not read, he tells the passenger that somebody has looked, when nobody has.]

#section[How the book runs]

#flushp[A few pages before #nh[Chapter] 1 explain how an aircraft flies and who keeps it safe, for readers who have never been told. Part One goes from the polo ground at Kano in 1925 to the slow failure of #nh[Nigeria] #nh[Airways] and the people it left unpaid. Part Two takes the great crashes in order, from #nh[Jeddah] to #nh[Lagos], gives a chapter to the aircraft of the armed forces and the people who died in them, and ends with twelve accidents set side by side. Part #nh[Three] looks across them for what repeats, in the office of the regulator, in the private airlines that closed, in the cost of maintenance, and in silence. Part Four goes to #nh[South] #nh[Korea], #nh[Indonesia], #nh[Ghana] and #nh[Ethiopia], which faced the same problem, and follows the attempts to build a new national airline.]

#chapter([], [How an Aircraft Stays Up], kicker: [Before Takeoff])

#flushp[#lead[MOST PEOPLE WHO FLY] have never been told why an aircraft leaves the ground, or who decided that it could. The accidents in this book are hard to judge without knowing. So these few pages take one ordinary flight from #nh[Lagos] to #nh[Abuja], in good weather, and follow it from one airport to the other. The flight is an example and not a real one. #nh[Anything] that belongs to a particular crash is explained in the chapter about that crash.]

#section[Before the passengers]

#flushp[#nh[Before] anyone boards, somebody opens a book. It is the technical log, kept in the cockpit, in which the last crew wrote down whatever they noticed that was not right. An engineer reads it. Some faults have to be repaired before the aircraft moves. #nh[Others] may wait, but only if they are on an approved list. When maintenance has been done, someone whom the rules allow to do so must approve the aircraft for return to service. In #nh[Nigeria] that is usually a licensed engineer or an approved workshop.#nt[25]]

#nh[Behind] that signature stands the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], which sets the rules, and it licenses the people and the companies that work under them.#nt[26] It cannot look at every aircraft every morning. What it can do is make sure that the person who does look is qualified and that the record is true.

#section[The wing]

#flushp[Of the four forces that act on an aircraft in the air, two run along its path and two run up and down. The engines push it forwards, which is called thrust, and the air holds it back, which is called drag. #nh[Weight] pulls it down and lift holds it up. In level flight at a steady speed, each pair is in balance.#nt[27]]

#fig("fig-11-forces.pdf", [The four forces on an aircraft in level flight. When the speed and height are steady, lift balances weight and thrust balances drag.], [The four forces on an aircraft in level flight.], 3, pos: auto)

It is the wing, and not the engines, that makes the lift. A wing is shaped and tilted so that it turns the air downwards as it passes, and the air pushes back. The air moving over the curved top also speeds up, and its pressure falls.#nt[28] What the engines do is drive the wing through the air. The faster it moves, the more lift it can make.#nt[27]

Two things follow, and they come up again and again in this book. The first is that loss of speed is dangerous, and most dangerous when the aircraft is near the ground. The second is that an aircraft whose engines stop does not drop like a stone. It can glide, because on the way down it is pulled along by its own weight.#nt[27] #nh[Height] is therefore a kind of reserve. A pilot who has plenty of it has time to think.

#section[The takeoff]

#flushp[#nh[There] are two pilots, and they do different jobs. One flies. The other watches the instruments and calls out the speeds as they come.#nt[29]]

The most important call is the decision speed, which pilots call V1. The crew work it out before every flight from the weight of the aircraft, the length of the runway, the heat, the wind and the state of the surface. #nh[Below] that speed, if something serious goes wrong, they stop. #nh[There] is enough runway left to do it. Once they have passed it they go, even if an engine has failed, because the aircraft has been designed to climb away on what is left and there may no longer be room to stop.#nt[29] The choice is made in advance so that nobody has to reason it out in the second when it matters.

A moment later the pilot raises the nose, the wing meets the air at a steeper angle, and the aircraft leaves the ground.

#section[The journey]

#flushp[The wheels fold away, and so do the flaps, the panels at the back of the wing that help it fly slowly but also hold it back.#nt[30] #nh[Controllers] on the ground now have the job of keeping this aircraft apart from all the others.#nt[31]]

The long middle of the flight is when passengers sleep, and they are right to. #nh[Boeing] counts accidents to commercial jets all over the world. In the ten years to 2025 cruising took up more than half the time of a typical flight and accounted for 10 percent of the fatal accidents. #nh[Landing] took up 1 percent of the time and accounted for 35 percent of them.#nt[32]

#section[The landing]

#flushp[#nh[Coming] down is harder than it looks, because the pilot has to lose height and speed together and run out of both at the right place. #nh[Airlines] teach their crews to be settled early, with the wheels down, the flaps set, the speed steady and the engines at a constant setting, all the way to the edge of the runway. Jet engines are slow to answer when power is called for, so an aircraft that is badly placed near the ground is hard to rescue.#nt[29]]

If the approach is not right, the crew climb away and try again. This is called a go around.#nt[30] It costs fuel and time and it may alarm the passengers, and it is exactly what a careful pilot is supposed to do.

At #nh[Abuja] the passengers collect their bags. The pilots write down anything that was not right, an engineer reads it, and the aircraft is made ready to do it all again.

#part[I][Before the Crashes]

#chapter([1], [The Runways of Empire])

#flushp[#lead[A VERY LARGE CROWD] stood on a polo ground outside the walls of Kano and waited for something that many of them did not believe would come. It was the first day of #nh[November] 1925.#nt[1]]

#nh[Three] aircraft of the #nh[Royal] Air #nh[Force] had left #nh[Helwan], near #nh[Cairo], on 27 #nh[October] and were due at about ten in the morning.#nt[2] When the hour passed with an empty sky, the #nh[British] #nh[Resident] told the crowd that the machines would now arrive at about five in the afternoon, a rash promise that he had no way of keeping.#nt[2] Many people went home. #nh[Squadron] #nh[Leader] #nh[Arthur] #nh[Coningham], who led the flight, wrote in his report that “the great majority of the people were doubters, and went away convinced that the white man was simply telling a tale”.#nt[1]

What the crowd could not know was that the delay came down to one faulty carburettor. The day before, #nh[Coningham] had flown over the landing strip at Fort Lamy, in what is now Chad, with the plan of pressing on to #nh[Maiduguri]. He noticed more smoke than usual behind the aircraft of #nh[Flight] #nh[Lieutenant] #nh[Herbert] #nh[Rowley] and turned back, and on the ground they found that #nh[Rowley] had lost most of his fuel. Had they kept going, he would have come down in thick forest twenty miles further on.#nt[2]

At ten past five the three biplanes came down on the polo ground. #nh[Doubters] or not, at least 20,000 people had to be held back by troops, and the #nh[Royal] Air #nh[Force] later put the crowd at between 20,000 and 30,000. The #nh[Resident] told #nh[Coningham] that the airmen had saved #nh[British] prestige.#nt[2,1]

Kano has been remembered ever since as the place where aviation reached #nh[Nigeria]. In strict fact Kano came second. #nh[Earlier] the same day the three aircraft had landed at #nh[Maiduguri], so that #nh[Coningham] could apologise for not having come the night before. They sank into soft yellow earth and it took forty five minutes of engine power and human muscle to get them out.#nt[2] The historian #nh[Tunde] #nh[Decker], who went through the competing accounts, found #nh[Nigerian] writers still divided over which town came first.#nt[3]

#section[What the flight was for]

#flushp[The Air #nh[Ministry] in #nh[London] had said in advance what it wanted. The flight was to gain experience of long journeys over tropical countries with few facilities on the ground, “with the object of allowing #nh[Nigeria] to see the capabilities of #nh[British] aircraft”.#nt[4] It was a survey and it was a demonstration, and the ministry admitted both.]

In a version that has circulated in #nh[Nigeria] for years, the aircraft were sent to watch over a riot in Kano. #nh[Decker] set the claim beside the other evidence and concluded that the real mission was to prepare air routes.#nt[3] The published notice supports him. The #nh[London] correspondent of the #nh[Evening] Post, a newspaper in #nh[Wellington], New #nh[Zealand], had described the plan and its refuelling stops in a letter dated 7 #nh[October], more than three weeks before anyone landed.#nt[4]

#nh[During] the eleven days of their stay the airmen flew on to #nh[Kaduna], where a grandstand had been built for the occasion, and gave rides. #nh[Coningham] took up the Emir of #nh[Zaria], and #nh[Rowley] a sergeant major of police who looked thoughtful as he climbed in. “Once in the air he broke into a great smile,” #nh[Rowley] wrote, “and then sang at the top of his deep voice until we landed”.#nt[2] On 19 #nh[November] they were back at #nh[Helwan]. The Air #nh[Ministry] announced the first crossing of #nh[Africa] from east to west by air and the first appearance of aircraft in #nh[Nigeria].#nt[2] The New #nh[Zealand] #nh[Herald] gave the return journey a few lines from #nh[Cairo].#nt[5]

#section[The trumpet at the runway]

#flushp[For ten years very little followed that an ordinary resident would have noticed. The #nh[Royal] Air #nh[Force] came back about once a year, by the account of #nh[Decker], and carried some mail. In 1930 a delegation from the Air #nh[Ministry] toured #nh[Nigeria] to choose landing grounds.#nt[3]]

#photo("../figures/photos/kano-1930-emir.jpg", [Abdullahi Bayero, the Emir of Kano, steps down after a flight in the last days of 1930. The aircraft was the Fokker of the Swiss pilot Walter Mittelholzer, who had stopped at Kano on his way to Lake Chad.], [Walter Mittelholzer. ETH Library, Zurich. Public domain.], 4.45in)

The first scheduled commercial flight is dated to 1936, although some sources put the start of regular service in 1935. The aircraft was a de #nh[Havilland] DH86 of #nh[Imperial] #nh[Airways], the company that carried the mails of the #nh[British] #nh[Empire]. The Emir of Kano met it with a durbar of four hundred men.#nt[3] A passenger from #nh[London] in those years flew to #nh[Paris], took a train to #nh[Brindisi] in #nh[Italy], crossed to #nh[Alexandria] by flying boat, flew up the Nile to #nh[Khartoum] and changed there for the smaller aircraft that crossed the #nh[Sudan] to Kano and #nh[Lagos].#nt[3]

#photo("../figures/photos/kano-1930-emirs.jpg", [The Emir of Kano, second from left, and Muhammadu Dikko, the Emir of Katsina, with the other tall staff, after their first flight. Behind them is the side of the Fokker.], [Walter Mittelholzer. ETH Library, Zurich. Public domain.], 4.45in)

On the ground the new thing had to be fitted into an old city. #nh[People] were used to walking across the open land where the runway now lay, and one man was struck and killed by an aircraft. #nh[After] a second death the #nh[British] divisional officer went to the Emir. #nh[Decker] names neither the dead nor the officer. The Emir stationed a herald beside the field. When an aircraft was sighted the herald mounted his camel, rode to the parking area and blew a trumpet six feet long to warn people off, the same signal that had once announced the caravans from across the #nh[Sahara]. The herald was given a hut and a salary, and the upkeep of the camel went into the budget. When the animal died in 1958 public money was approved for another.#nt[3]

#section[The road to Cairo]

#flushp[In June 1940 #nh[Italy] entered the war and the #nh[Mediterranean] became too dangerous for #nh[British] supply ships. The other sea route, around the Cape of Good Hope, took three to four months.#nt[6] So the #nh[Royal] Air #nh[Force] turned to the line that #nh[Coningham] had flown.]

On 5 #nh[September] 1940 the first crated #nh[Hurricanes] and #nh[Blenheims] reached #nh[Takoradi] in the Gold #nh[Coast], now #nh[Ghana]. They were unpacked, bolted together and flown to #nh[Cairo] in stages, and the first batch left on 20 #nh[September]. The journey took about six days, with a stop at #nh[Lagos], and some pilots steered by the burned wrecks of aircraft that had gone before them.#nt[6] An anniversary statement by the #nh[Royal] Air #nh[Force], issued in about 1950, said that more than 5,000 aircraft had used the route.#nt[1]

From 1941 the #nh[Americans] came too, when Pan #nh[American] #nh[Airways] was contracted to run a transport line across #nh[Africa], with stations at #nh[Lagos], Kano and #nh[Maiduguri]. Kano became the scheduled overnight stop between #nh[Khartoum] and #nh[Accra]. The company put up staff houses, a diesel power plant and a camp for 500 soldiers there.#nt[3] By the end of the war the main #nh[Nigerian] aerodromes had longer runways and better radio, none of it built for #nh[Nigerians] and all of it useful afterwards.#nt[3]

In the first years of the war the #nh[Royal] Air #nh[Force] recruited 10,000 West #nh[Africans] across the four #nh[British] colonies for duties on the ground.#nt[6] Very few were allowed to fly, because early in the war it was policy to steer black volunteers towards the army.#nt[7] One who got through was #nh[Emanuel] #nh[Peter] John #nh[Adeniyi] #nh[Thomas], born in #nh[Lagos] in 1914. On 17 #nh[September] 1942 he was commissioned as an officer and qualified as a pilot, the first West #nh[African] to do so. He died in an air crash on 12 #nh[January] 1945.#nt[8]

#section[Four governments and one airline]

#flushp[The runways were there before the airline was. On 15 May 1946 an order was signed in #nh[London] that created a joint air authority for the four colonies, and from it came the West #nh[African] #nh[Airways] #nh[Corporation]. #nh[Nigeria] held 68 percent of the corporation, the Gold #nh[Coast] 29.5 percent, #nh[Sierra] #nh[Leone] 2 percent and the #nh[Gambia] the rest.#nt[9] The first aircraft, a small de #nh[Havilland] Dove, arrived in #nh[September] 1947, and the first scheduled service flew from #nh[Lagos] to #nh[Calabar] the next month.#nt[9] On the side of each aircraft was a green elephant with wings, whose name was #nh[Skypower].#nt[9]]

What the new corporation did, and the empire routes had not done, was to connect #nh[Nigerian] towns to one another. In 1951 a cheap service from #nh[Lagos] to Kano took four hours, against almost two days by rail, and cost three pounds less than the train.#nt[9] The airline carried 13,813 passengers in its year to 1949 and 73,473 in its year to 1958.#nt[3]

The figures cover all four colonies and do not say who the passengers were, so they cannot show how many #nh[Nigerians] flew. They do show that the airline was more than a feeder for the route to #nh[London].

#section[The wing in the forest]

#flushp[At four minutes past ten on the morning of 5 #nh[February] 1955 a #nh[Bristol] #nh[Freighter] of the corporation was at about 4,000 feet on its way from #nh[Enugu] to #nh[Calabar] when it went into a steep dive and struck a wooded hillside. All nine passengers and four crew died.#nt[10,11]]

Five days later, on 10 #nh[February], the government of the #nh[Federation] of #nh[Nigeria] convened a board of inquiry that included the #nh[Director] of #nh[Civil] #nh[Aviation] in West #nh[Africa], an officer from the accidents branch in #nh[London] and a surveyor of the #nh[British] Air #nh[Registration] #nh[Board], the body that certified aircraft as fit to fly.#nt[12] The left wing was found three quarters of a mile from the rest of the wreck. #nh[Rivets] inside it had failed, then a main beam, and the wing had come off in the air.#nt[11]

#photo("../figures/photos/calabar-1955-wing.jpg", [Men recover the left wing of the Bristol Freighter from the forest north of Calabar, in a plate from the report that the government published in 1955.], [Government of the Federation of Nigeria, 1955. Public domain.], 2.44in)

On 3 May the #nh[Colonial] #nh[Secretary], Alan #nh[Lennox]\-Boyd, answered a question in the #nh[House] of #nh[Commons]. The board had found that neither the airline nor the crew were in any way to blame. #nh[Every] aircraft of the same type in the fleet had been withdrawn until it was modified, and the failed parts had gone to the #nh[Royal] #nh[Aircraft] #nh[Establishment] at #nh[Farnborough]. The government in #nh[Nigeria], he added, “has decided to publish the #nh[Report] of the #nh[Board] of #nh[Investigation], and this will be done as soon as possible”.#nt[12]

It was published within months.#nt[11] Few of the crashes in the rest of this book were explained so openly.

#nh[Openness] did not mean that every request was granted. When on 24 June 1956 an #nh[Argonaut] of the #nh[British] #nh[Overseas] #nh[Airways] #nh[Corporation] took off from Kano beside a thunderstorm, the wind reversed at about 250 feet, the aircraft lost its speed and it came down among trees. Of the 45 people on board 32 were killed. The #nh[Nigerian] board asked for an international committee to study the danger of taking off and landing near thunderstorms. #nh[London] answered that a great deal was known already and that “the real problem is to apply the known lessons”. It promised instead to revise its own circular on thunderstorms, and to issue another on the dangers that the crash at Kano had shown, and #nh[Nigeria] agreed.#nt[13]

#photo("../figures/photos/argonaut-1954.jpg", [An Argonaut of the British Overseas Airways Corporation at London in 1954. The aircraft lost at Kano two years later was of this type.], [RuthAS. Creative Commons BY 3.0.], 2.50in)

The answer in the #nh[Commons] also showed what the system rested on. For eight years, #nh[Lennox]\-Boyd said, a surveyor of the #nh[British] board had been employed in #nh[Lagos] to make sure the aircraft were kept to the standards of the #nh[United] #nh[Kingdom].#nt[12]

#section[Five men go to Hamble]

#flushp[In 1952 members of the legislature in #nh[Lagos] argued that #nh[Africans] should be taught to fly the aircraft that now crossed their skies. #nh[Hundreds] applied for the scholarships that followed. An interview board of four #nh[Nigerians] and four #nh[Britons] cut the list, and the medical examination cut it again.#nt[3]]

On 12 #nh[August] 1953 #nh[Samuel] #nh[Ohiomah], #nh[Robert] #nh[Hayes] and #nh[Joseph] #nh[Ajaikaiye] flew out of #nh[Lagos]. Two men from the Gold #nh[Coast] joined them at Kano. #nh[Their] school was at #nh[Hamble], near #nh[Southampton], and what is known of it comes from #nh[Ohiomah], who left a memoir and was interviewed by #nh[Decker]. The instructors began with junior arithmetic. #nh[After] two weeks one of them remarked that he was wasting his time, because he had discovered that all five held school certificates.#nt[3] #nh[Another] #nh[Nigerian], #nh[Rufus] #nh[Orimoloye], came later and passed the instrument flying test at #nh[Stansted] at his first attempt, something the students were told nobody had done before.#nt[3]

By the account of #nh[Ohiomah] the harder test came at home, where the new pilots were made to repeat examinations they had already passed. No official housing was provided for them, and although they had been trained to fly they were put to work as radio officers in a room by a staircase at #nh[Airways] #nh[House]. The airline printed one rule book for #nh[Africans] and another for #nh[Europeans]. “#nh[There] was no single #nh[African] holding the rank of a senior staff,” he wrote. They had been told by deeds and actions “that we #nh[African] pilots were not wanted”.#nt[3]

#section[What independence inherited]

#flushp[#nh[Ghana], independent since 1957, set up its own carrier in 1958 and withdrew its share in the regional airline on 30 #nh[September]. The corporation was dissolved the same day.#nt[3,9] On 1 #nh[October] 1958 a new company began to fly in its place, with the #nh[Nigerian] government holding 51 percent and #nh[British] shipping and airline interests the rest.#nt[14]]

So by 1 #nh[October] 1960 a good deal was already in #nh[Nigerian] hands or close to it. #nh[There] were two major airports, at #nh[Lagos] and Kano, and twenty six other aerodromes of consequence. #nh[Ikeja] had a school for air traffic control assistants and another for airport firemen, opened in 1951.#nt[3] The airline carried tens of thousands of people a year. #nh[There] was a working example of how to investigate a crash.

But until the late 1950s, #nh[Decker] found, no #nh[Nigerian] had held any administrative or professional post in aviation.#nt[3] A federal flying school opened in #nh[Lagos] in 1961 with one instructor, who was #nh[British]. #nh[Nineteen] candidates took its aptitude test and seven passed.#nt[3] #nh[Regulation] belonged to a department inside a ministry and would stay there until 1990.#nt[15] The #nh[British] surveyor who had certified the fleet since the 1940s answered to #nh[London].#nt[12]

It was not yet settled who would keep up these runways, schools and inspections, and who would have the authority to ground an aircraft that was not fit. In 1961 the government bought out its #nh[British] partners and owned the airline outright.#nt[3] The body that would have to say no to that airline was a department of the same government.#nt[15]

#chapter([2], [A Flag in the Sky])

#flushp[#lead[AT HALF PAST SEVEN] on the morning of 20 #nh[November] 1969 the control tower at #nh[Lagos] had a small decision to make. A DC\-9 was waiting to take off. A #nh[Vickers] VC10 of #nh[Nigeria] #nh[Airways], flight 925 from #nh[London], was expected from the north. If the VC10 was still far enough out, the smaller jet could go first. So the tower called and asked for its distance. #nh[There] was no reply.#nt[1]]

The VC10 had worn the colours of the airline for only weeks or months. The history kept at vc10.net and the published fleet histories do not agree on the date of its delivery.#nt[1,2] It had taken eleven years to get it there.

#section[The elephant changes hands]

#flushp[When #nh[Ghana] left the regional airline in 1958 the #nh[Nigerian] government decided to carry on alone, with a #nh[British] airline and a #nh[British] shipping line as partners. The winged elephant stayed on the aircraft.#nt[2,3]]

The minister who pushed hardest for full ownership was #nh[Samuel] #nh[Ladoke] #nh[Akintola], who had held the aviation and communications portfolio before he became premier of the #nh[Western] #nh[Region]. #nh[Decker] writes that he was moved by the example of #nh[Kwame] #nh[Nkrumah] in #nh[Ghana]. On 1 May 1961 the government bought the remaining shares, and according to #nh[Decker] the name #nh[Nigeria] #nh[Airways] dates from then. The #nh[Guardian] of #nh[Nigeria] and other later histories say that the formal change of name came only in 1971.#nt[3,2]

The early growth was cautious. The jets to #nh[London] belonged to the #nh[British] #nh[Overseas] #nh[Airways] #nh[Corporation], known as BOAC, and were flown on behalf of the #nh[Nigerian] company.#nt[2]

#photo("../figures/photos/cabin-crew-1962.jpg", [Three Nigerian flight attendants at Schiphol, the airport of Amsterdam, on 25 October 1962. A Dutch press agency gave their names as Miss Emdin, O Koro and Miss Fynch, and said they were the first African cabin crew seen there.], [Jac. de Nijs, Anefo. National Archives of the Netherlands. CC0.], 4.23in)

#section[The school at Zaria]

#flushp[The country also built a school. #nh[Talks] with the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization] had begun in 1959, and in 1964 the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Training] #nh[Centre] opened at #nh[Zaria] as a joint venture of the federal government, that agency and the #nh[United] #nh[Nations] #nh[Development] #nh[Programme].#nt[3]]

It trained pilots, aircraft engineers, air traffic controllers and the technicians who looked after radios and beacons, for #nh[Nigeria] and for other countries. The international support ended in #nh[December] 1974, and after that the federal government paid for everything. By the count #nh[Decker] gives, the school turned out more than 3,000 people over the years, about 400 of them pilots.#nt[3]

#section[Pilots who had been left on the ground]

#flushp[The trainees of the 1950s, who had come home from #nh[Hamble] to desks in a radio room, waited years for the cockpit. The civil war opened the door. When fighting began in 1967 the #nh[British] pilots of the airline refused to fly to the war front and many withdrew their services. The government turned to the #nh[Nigerians] it had neglected. #nh[Others] of the same generation flew for #nh[Biafra], and at least four of them were killed.#nt[3]]

#nh[Captain] #nh[Samuel] #nh[Ohiomah] found himself flying the #nh[British] #nh[Prime] #nh[Minister], #nh[Harold] #nh[Wilson], who asked to be shown Uli, the strip of road on which the #nh[Biafran] enclave received its supplies at night. #nh[Ohiomah] told the officer in charge, #nh[Major] #nh[General] #nh[Hassan] #nh[Katsina], that unless the federal troops below were warned they would take the aircraft for a trick and fire on it. #nh[Katsina] thought about it, told #nh[Wilson] it was too risky and had the aircraft turned back to #nh[Lagos].#nt[3]

The flights that came in to Uli at night became one of the great efforts in the history of civil aviation. An alliance of churches flew 5,314 missions and carried 60,000 tons of food and medicine into #nh[Biafra], in what has been described as the largest civilian airlift ever attempted, and 25 of its aircrew died.#nt[4,5] On 5 June 1969 a #nh[Nigerian] fighter shot down a DC\-7 of the Red #nh[Cross] on its way in with relief.#nt[6]

#section[The runway that Orimoloye refused]

#flushp[By 1968 #nh[Rufus] #nh[Orimoloye] was in the left seat of a VC10. On 30 July that year he flew from #nh[London] on a BOAC service, under the eye of a #nh[British] captain, as the last stage of qualifying for command. Near #nh[Lagos] the next morning he met storms. He tried an approach, could not see enough and went back to Kano. On the second attempt he sighted the runway late, found it awash and climbed away again, and when one engine began to run rough he took the aircraft to #nh[Accra] and landed there. On the way #nh[Lagos] radioed that another jet had just slid off the end of the runway he had refused.#nt[1] The #nh[British] captain reported that he had passed.#nt[1]]

#nh[Sixteen] months later a different crew came to the same runway.

#section[Flight 925]

#flushp[The captain was #nh[Valentine] #nh[Moore], a 56 year old New #nh[Zealander] who had flown bombers in the war and then two decades of airliners. He had joined #nh[Nigeria] #nh[Airways] a month before, with 15,173 hours in the air, more than 3,300 of them in command of VC10s. A check that May had called him “unorthodox but competent”. The first officer, John #nh[Wallis], had joined a few days before the flight.#nt[1]]

They left #nh[London] on the evening of 19 #nh[November] and flew through the night by way of Rome and Kano. At Kano #nh[Moore] heard of disturbances near #nh[Lagos] airport the day before, and he took on an extra 30,000 kilograms of fuel so that he could return if he had to. They took off at 6.24 in the morning.#nt[1]

The weather report for #nh[Lagos] gave visibility of five kilometres in mist. #nh[Shortly] before 7.18 the crew of a #nh[Fokker] going the other way saw the VC10 pass. #nh[Moore] asked to come straight in to runway 19 and was cleared. At 7.29 he reported again and was told to call at eight miles. A minute later came the question about distance that nobody answered. At 7.35 the tower raised the alarm. The DC\-9 that had been waiting was asked to look for the missing aircraft after it took off, and saw only cloud, and it was past nine before rescue parties set out.#nt[1]

#nh[Although] the airfield itself was clear, the fog began a mile to the north of it and lay from the treetops to at least 1,000 feet. #nh[Inside] it the VC10, wheels down, had struck a tree about thirteen kilometres short of the runway while descending at 1,800 feet a minute. All 76 passengers and 11 crew died. Some had survived the impact and were killed by the fire that followed.#nt[1,7]

#nh[Three] automatic weapons had been found in the wreck, there was a war on, and rumours started at once. #nh[People] said that a prisoner and his guards had fought on the flight deck. An expert examined the guns and found that none had been fired recently.#nt[1] The engines had delivered power to the end and the structure had been whole.

In a report of fourteen pages, numbered CA\/04\/151\/C, the investigators said that they could not be sure of the cause.#nt[1,7] The accident was “most probably due to the #nh[Commander] being unaware” of his actual height on the final approach, and had let the aircraft come below a safe height when he could not see the ground.#nt[7] They had little to go on, because there was no usable flight recorder. The history at vc10.net and the accounts drawn from #nh[Flight] #nh[International] do not agree on the reason. One says that none was fitted, the other that it did not work.#nt[1,8]

#section[The money arrives]

#flushp[In #nh[March] 1970 the airline had 2,191 employees and owned eight aircraft, none of them a jet.#nt[2] Then came the oil years. By July 1980 it had 26 aircraft of seven different types, from a light twin to two large McDonnell #nh[Douglas] DC\-10s that had been bought for cash.#nt[2] The pilgrim flights to #nh[Saudi] #nh[Arabia] had their own 300 seat jet.#nt[2]]

#photo("../figures/photos/calabar-1981.jpg", [Passengers walk out to a Boeing 737 of Nigeria Airways at Calabar on 8 November 1981.], [RuthAS. Creative Commons BY\-SA 3.0.], 4.45in)

On 15 #nh[March] 1979 the head of state, #nh[General] #nh[Olusegun] #nh[Obasanjo], opened a new international terminal at #nh[Lagos], built by the #nh[Dutch], modelled on #nh[Schiphol] at #nh[Amsterdam] and named after the murdered head of state #nh[Murtala] #nh[Muhammed].#nt[9,3] It had cost 300 million naira, which at the official rate of that year was about 500 million dollars.#nt[3,10]

#nh[Through] the 1970s, #nh[Decker] writes, the transport ministry controlled the airline directly. #nh[Aircraft] were bought on ministry decisions, sometimes against the advice of technical experts. #nh[Services] had to run to every airport in the country whether or not there were passengers, pay followed the civil service, and boards and chief executives were chosen with an eye to politics.#nt[3]

In the mid 1970s, in what is the clearest case, the government promised newly independent #nh[Angola] a direct air service. Joe #nh[Garba], the foreign minister of the time, later described the result without embarrassment. “The aircraft flew almost empty every time,” he wrote. The airline begged for permission to pick up traffic in #nh[Zambia] on the way back, #nh[Angola] refused, and the flights went on losing money until the government let them stop in 1978.#nt[3] One may think that a debt of solidarity was worth paying, but nobody wrote it down as a cost of foreign policy. It went into the books as a loss of the airline.

#section[Monday at Kano]

#flushp[The worst day of the decade had come early in it.]

The pilgrims were coming home on #nh[Monday] 22 #nh[January] 1973. #nh[Nigeria] #nh[Airways] had hired aircraft from abroad to help carry the 30,000 or so #nh[Nigerians] who had gone to #nh[Mecca] that season. One was a #nh[Boeing] 707, two years old, owned by the #nh[Royal] #nh[Jordanian] airline Alia. It left #nh[Jeddah] with 202 people on board, bound for #nh[Lagos].#nt[11,12]

#photo("../figures/photos/alia-707.jpg", [The Boeing 707 that burned at Kano, JY\-ADO of the airline Alia, at London in August 1971, seventeen months before.], [RuthAS. Creative Commons BY 3.0.], 4.45in)

At Kano airport there was already a large crowd, because word had gone round that eighty pilgrims had died during the season in #nh[Saudi] #nh[Arabia], and none had been named. #nh[Hundreds] of soldiers and policemen were there to manage the relatives and friends who had come to wait.#nt[11]

The weather at #nh[Lagos] was bad, so the 707 turned for Kano,#nt[12] where the harmattan was blowing, the dry wind that carries dust off the #nh[Sahara] and can hide a runway. The captain was John #nh[Waterman], 53, an #nh[American] from #nh[Fresno] with a family in #nh[Beirut] who had flown in the #nh[Middle] East for twenty years. His first approach failed. He came round again.#nt[13,11]

The nose wheel hit first and hard, with the main wheels barely touching. It collapsed, and the rest of the landing gear broke and pierced the wings, where the fuel was. The aircraft spun round and burned.#nt[12,14] The crowd of relatives saw it happen. #nh[People] jumped from the emergency exits and were caught in the flames around them. “It was a pathetic, ghastly sight,” an airport worker told the New York #nh[Times].#nt[11]

The toll in the accident databases is 176 dead and 26 saved,#nt[12] although a report from #nh[Lagos] in 1975 said 157.#nt[15] The crash of #nh[Aeroflot] #nh[Flight] 217 near #nh[Moscow] in #nh[October] 1972, three months before, had killed 174.#nt[16] So for just over thirteen months, until #nh[Turkish] #nh[Airlines] #nh[Flight] 981 crashed near #nh[Paris] in #nh[March] 1974, the landing at Kano was the deadliest accident in the history of aviation.#nt[17] The dead were buried in a common grave.#nt[13]

#section[The runway or the pilot]

#flushp[#nh[Before] that day was over there were two explanations.]

The government of #nh[Jordan] announced that the runway had collapsed under the aircraft.#nt[11] Its version was that a depression in the surface had snapped the landing gear. #nh[Nigerian] officials denied it, and said that #nh[Waterman] had ignored an order from the tower not to land. #nh[Experts] consulted by Time suggested a combination of factors, among them a heavy load of extra fuel, although the aircraft was thought to be under its limit for landing.#nt[13]

The #nh[Nigerian] government set up a tribunal, which took more than two and a half years. Its findings, made public in #nh[Lagos] on 17 #nh[September] 1975, were carried around the world by #nh[Reuters]. The aircraft, the tribunal said, had been flown in a manner that was tantamount to recklessness. It recommended that #nh[Waterman] be prosecuted for culpable homicide and banned from ever flying into #nh[Nigeria] again. The government accepted the findings.#nt[15]

I have found no record that he was ever tried, and a tribunal is not a criminal court. The report itself is not in the public archives, and the #nh[Bureau] of #nh[Aircraft] #nh[Accidents] #nh[Archives] in #nh[Geneva] still lists the exact cause as unclear.#nt[14] A later study by the #nh[Civil] #nh[Aviation] #nh[Authority] of the #nh[United] #nh[Kingdom], published in 2002, looked at something else. It recorded an assessment that the fire, and not the impact, had killed everyone who died, after a prolonged pause before people began to leave the cabin.#nt[17]

The tribunal had found a man to blame, but other questions are not answered in anything I have read. Why was a flight with 202 people aboard sent into the harmattan, what state was the runway in, and who in #nh[Nigeria] was responsible for approving the foreign aircraft that carried its pilgrims? Two days after the crash a chartered jet of #nh[Ethiopian] #nh[Airlines] clipped the top of a tree on its way in to land at #nh[Lagos].#nt[13]

#section[The other airline]

#flushp[Two thousand miles to the east, #nh[Ethiopia] had found another way to run an airline. In 1953 #nh[Ethiopian] #nh[Airlines] signed a contract with its #nh[American] managers that bound them to train their own replacements, and #nh[Chapter] 16 tells how that turned out.#nt[18]]

#nh[Nigeria] tried something similar, late and fast, when in #nh[September] 1979 it hired the #nh[Dutch] airline KLM to manage #nh[Nigeria] #nh[Airways] for two years and train its people. #nh[Opinion] about the result is divided. #nh[Several] published histories of the airline place its best days just before the #nh[Dutch] departed.#nt[2] #nh[Decker] records that the debt stood at 5 million naira when they arrived and 22 million when they left, or roughly 8 million dollars and 36 million.#nt[3,10] #nh[Decker] himself puts the second figure at 44 million dollars.#nt[3]

By 1981 #nh[Nigeria] #nh[Airways] had been through thirteen chief executives in twenty one years. #nh[Eleven] of them were foreigners, and the two #nh[Nigerians] had held the post for a combined three years.#nt[3]

#chapter([3], [The Long Descent Begins])

#flushp[#lead[BESIDE THE RUNWAY AT] Port #nh[Harcourt], about a metre from the paving, somebody had dug a trench a metre deep. On the evening of 8 #nh[September] 1987 an #nh[Airbus] A310 of #nh[Nigeria] #nh[Airways] came down towards it through heavy rain with 109 people on board. It was a short trip from #nh[Lagos], the sixth flight of the day for that aircraft. #nh[Captain] John #nh[Idoko] could see the airfield and flew the last part by eye.#nt[1]]

In the final minute the approach went out of shape, and the #nh[Airbus] touched down 82 feet to the left of the centre of the runway, with its nose turned slightly further left, and ran off the edge. The left wheels went into the trench and were torn off, and the aircraft came to rest on its wing. #nh[Everybody] lived.#nt[1] “It killed the aeroplane,” the investigators wrote of the trench. The probable cause, they said, was that the captain had not broken off the approach and gone round. But they also blamed the airline. He was overdue for refresher training, his employer knew it, and it had let him fly.#nt[1]

Then they made a list, and the list is the best picture I know of a #nh[Nigerian] airport in the 1980s. The radar was shut down. The main radio beacon that guides aircraft in was unserviceable, and so were one of the devices that tell a pilot his distance and the part of the landing system that shows the correct slope down to the runway. The tape recorder in the control tower had been out of order for seventeen months. The approach lights and several other aids did work. The fire station, which was meant to have 120 men and had 46, was without an ambulance, a fast rescue vehicle or a radio.#nt[1]

The accident could be survived, the report said, “only because there was no fire outbreak”.#nt[1]

The report went to the minister on 16 #nh[February] 1988.#nt[1] I do not know whether anybody at the airport was sent a copy. #nh[Eighteen] years after the crash, on 10 #nh[December] 2005, a DC\-9 of #nh[Sosoliso] #nh[Airlines] would come down in the rain beside the same runway, and this time there would be a fire. That is told in #nh[Chapter] 8.

#section[A company paid in the wrong money]

#flushp[An airline earns in one currency and spends in another. Fuel abroad, spare parts, leases and insurance are paid in dollars. On 26 #nh[September] 1986, as part of a programme of economic reform, the government put its foreign currency up for auction. At the first sale the naira fell from 1.33 to the dollar to 4.60.#nt[2] By 1990 it averaged 8.04.#nt[3]]

Most customers of #nh[Nigeria] #nh[Airways] bought their tickets in naira, and the airline could no longer find enough foreign currency for its bills.#nt[4] #nh[Early] in 1987 the #nh[International] Air #nh[Transport] #nh[Association] suspended it from the clearing house through which airlines settle what they owe one another. That year its debts were put at about 250 million dollars.#nt[5]

It would be easy to stop there and blame the exchange rate, but the trouble was older. #nh[Nigeria] lived on oil. #nh[Between] 1980 and 1983 the value of its exports fell from about 26 billion dollars to about 10 billion, and by 1986 it was about 5 billion.#nt[6] Any airline that sold its tickets in naira and bought its fuel and spare parts in dollars would have been badly hurt. A military government took power on the last day of 1983 and sent in #nh[Group] #nh[Captain] #nh[Bernard] #nh[Banfa], who found about 10,000 staff.#nt[4,5] In #nh[March] 1985 the fleet numbered 22 aircraft.#nt[5] #nh[Banfa] cut hard. #nh[Among] those he dismissed was the president of the pilots and engineers association, #nh[Captain] #nh[Augustine] Okon, who went away and founded a private airline called ADC.#nt[4]

Air Vice #nh[Marshal] #nh[Anthony] #nh[Okpere], who followed, spoke of ticket fraud, hoarded boarding passes and delays staged so that frightened passengers would pay bribes. “I felt like closing down the place,” he said.#nt[4] In #nh[December] 1988 another 3,000 people were dismissed, a third of the workforce.#nt[5] Four of the seven chief executives who came after 1983 lasted about a year each.#nt[4]

#nh[Aircraft] were lost as well as chief executives. On 1 #nh[March] 1978 a #nh[Fokker] jet of the airline and a fighter trainer of the air force collided as they came in to Kano, and all 18 people in the two aircraft were killed.#nt[7] On 28 #nh[November] 1983 a #nh[Fokker] of the airline went on down through fog at #nh[Enugu], below the height at which it should have turned away, with the landing aid reported out of service. Of the 72 people on board 53 died. In #nh[January] 1987 a DC\-10 on a training flight ran off the end of the runway at #nh[Ilorin] and burned. The nine crew got out. The report blamed the solidly built supports of the approach lights for the fire and spoke of the “shoddy performance of the airport fire services”. On 13 #nh[November] 1995 a #nh[Boeing] 737 landed far down the runway at #nh[Kaduna], skidded and burned, and eleven were killed.#nt[8]

#section[The private airlines]

#flushp[#nh[Private] carriers filled the gap, and they came earlier than is often claimed. Kabo Air began in 1981 and #nh[Okada] Air, owned by the #nh[Benin] businessman #nh[Gabriel] #nh[Igbinedion], in 1983, before the reforms of 1986.#nt[9] What changed in the later 1980s was the number. #nh[About] twenty five operators were licensed in those years. By 1995 the number of licensed air operators of every kind had reached 144.#nt[4] They were wanted. By 1989 private airlines carried about three quarters of domestic passengers. A study in 1993 credited #nh[Okada] with 32 aircraft, more than the national airline had left.#nt[9]]

The office that was supposed to watch them was taken apart and put together again in the same years. #nh[Until] 1990 it was a department of the ministry, and in that year it became the #nh[Federal] #nh[Civil] #nh[Aviation] #nh[Authority]. At the end of 1995 the authority was scrapped and its safety work returned to the ministry, and a new regulator, the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], began work only on 1 #nh[January] 2000.#nt[10] #nh[Chris] #nh[Aligbe], a former spokesman of #nh[Nigeria] #nh[Airways] who has written about that period, says that ministers took decisions on airworthiness, which is the question of whether an aircraft still matches its approved design and is safe to fly,#nt[11] without asking their own inspectors.#nt[12] His is one account and some of those he criticises may dispute it. In the busiest ten years private aviation had yet seen, #nh[Nigeria] changed its regulator three times.

#section[One radar in six]

#flushp[Of the six radar stations in the country, says #nh[Decker], who drew on industry sources, all but the one at #nh[Lagos] were out of action between 1980 and the late 1990s, and #nh[Lagos] worked in fits, with three of its display screens faulty. In 1992 the distance and direction beacons at #nh[Lagos] were out too.#nt[4]]

In #nh[November] 1996 the #nh[International] #nh[Federation] of Air Line #nh[Pilots] #nh[Associations] warned publicly about the skies over #nh[Africa]. The #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization] agreed that air traffic control was critically deficient in all but seven states on the continent, and #nh[Nigeria] was not among the seven.#nt[13]

#section[The women in the cockpit]

#flushp[On #nh[Fridays] the flying school at #nh[Zaria] handed brown envelopes to the students it had dismissed, and #nh[Chinyere] #nh[Onyenucheya] watched for hers every week. #nh[Until] she applied she had never been inside an aircraft.#nt[14] On 6 June 1978 she was sent up alone for the first time. Her instructor sent her off with the words “go, if you like, kill yourself”. She remembers that once she was in the air, with him no longer shouting beside her, she relaxed and sang.#nt[15]]

In 1981 she became the first #nh[Nigerian] woman to hold a commercial licence.#nt[16] #nh[Known] since her marriage as #nh[Chinyere] Kalu, she chose to stay at #nh[Zaria] as an instructor, because an airline roster would have kept her from her children.#nt[14] She has spoken of being sent away for fourteen months without pay, and more than once.#nt[15] In 2006 an engine lost power while she was up with three students. She took the controls and everyone walked away.#nt[15,17] In #nh[October] 2011 she was made rector of the college.#nt[16]

By then the college had been through a long drought. In the 1990s its training of pilots stopped, and courses that survived were stretched out for want of equipment.#nt[4]

#nh[Hadiza] #nh[Lantana] Oboh, who stayed with the national airline, was flying as a first officer on its #nh[Boeing] 737s by 1984 and is remembered as the only woman pilot the airline ever employed. She was murdered at her home in #nh[Lagos] on 8 #nh[February] 1998, and no conviction has been reported. Four suspects were brought to court that June, and those who were given bail are said to have fled.#nt[18,19]

#section[Flight 470]

#flushp[On #nh[Monday] 25 #nh[October] 1993 the #nh[Nigeria] #nh[Airways] morning flight to #nh[Abuja] was sixteen minutes from landing when a young man walked forward from the economy cabin with a brown envelope in his hand.#nt[20]]

#nh[Richard] #nh[Ogunderu], who was 19 and had just finished secondary school, had wanted to study aeronautical engineering in #nh[Canada]. #nh[Three] others were with him, #nh[Kabir] #nh[Adenuga], #nh[Kenny] #nh[Rasaq] #nh[Lawal] and #nh[Benneth] #nh[Oluwadaisi], aged between 22 and 24.#nt[21,20] The envelope held a statement for the pilot. By his own account #nh[Ogunderu] sprayed tear gas into the cockpit while a companion pointed a pistol. He said that the pistol was a toy, although the crew had no way to know that.#nt[20] The petrol was real. They had brought it aboard in kegs hidden in raffia bags. The metal detector at the domestic terminal in #nh[Lagos] had broken down in 1987 and had never been repaired.#nt[21]

Less than eleven weeks earlier, on 11 #nh[August], the #nh[United] #nh[States] had stopped direct flights to and from #nh[Lagos] because the airport did not meet its standards of security.#nt[22]

A voice that was not the captain spoke to the cabin. “#nh[Ladies] and gentlemen, this plane has been taken over by the #nh[Movement] for the #nh[Advancement] of #nh[Democracy],” it said. “#nh[Remain] calm, we will not harm you.”#nt[21] The hijackers splashed petrol through the aircraft, on themselves and on some of the passengers.#nt[21]

It was a grievance that millions shared. On 12 June #nh[Nigerians] had voted for a president and #nh[Moshood] #nh[Abiola], a businessman who had owned an airline himself, had been winning.#nt[23] The military ruler, #nh[General] #nh[Ibrahim] #nh[Babangida], cancelled the result, stepped down in #nh[August] and left an unelected civilian, #nh[Ernest] #nh[Shonekan], in his place.#nt[21,24] The man behind the hijack, #nh[Jerry] #nh[Yusuf], a cocoa trader, had introduced himself and his movement to the #nh[Nigerian] #nh[Tribune] a week before. The interview appeared two days before the flight.#nt[21]

They wanted #nh[Frankfurt], where the press would be, but #nh[Captain] #nh[Anthony] #nh[Makpo], a former air force pilot, told them he did not have the fuel.#nt[20,25] Chad refused to let them land. By the account of Archivi.ng, #nh[Gabon] and #nh[Ghana] refused as well. The #nh[Airbus] came down at #nh[Niamey], the capital of #nh[Niger], and stopped there.#nt[24,21]

#photo("../figures/photos/a310-auh.jpg", [The hijacked Airbus, 5N\-AUH, photographed in 1994, the year after it was stormed at Niamey.], [Pedro Aragão. Creative Commons BY\-SA 3.0.], 4.45in)

On board, by choice or by luck, were senior #nh[Nigerian] officials and Rong #nh[Yiren], the vice president of #nh[China]. #nh[Within] hours the hijackers let him go with most of the others. The #nh[Associated] #nh[Press] at the time put 159 people on the aircraft at the start and 34 still held that night. The database of the #nh[Aviation] #nh[Safety] #nh[Network] says 149 were aboard.#nt[24,26]

By radio from the tarmac they listed what they wanted. The interim government must resign and #nh[Abiola] be named president. The murder of the editor Dele Giwa by a parcel bomb in 1986 must be explained. So must the crash of the air force #nh[Hercules] at #nh[Ejigbo] in #nh[September] 1992, which had killed about 160 people, most of them officers, and which is the subject of #nh[Chapter] 5. If nothing was done within 72 hours they would set the aircraft on fire.#nt[21,27] #nh[Abiola] himself denounced the hijack.#nt[24] #nh[Tuesday] passed. The hijackers asked for breakfast and released a passenger who was ill.#nt[28] By #nh[Wednesday] night they held twenty passengers and three crew. #nh[People] on board had just eaten and had begun to joke with their captors when, at about midnight, commandos of the #nh[Niger] army broke in through the rear hatch with tear gas and gunfire.#nt[27]

“They were caught completely by surprise,” a passenger, Obi #nh[Ozoemena], said of the hijackers. He also said he had seen a male flight attendant killed by shots fired inside the aircraft.#nt[27] That was the assistant purser, #nh[Ethelbert] #nh[Nwanze] Igwe. He was the only person to die.#nt[21,26] Five were hurt, among them #nh[Ogunderu]. The foreign minister of #nh[Niger] called the raid a great success.#nt[27]

The four served nine years and four months in #nh[Niger] by one account, although another says that they left prison in 2002.#nt[29,20] #nh[Three] weeks after the raid #nh[General] Sani #nh[Abacha] pushed #nh[Shonekan] aside and #nh[Nigeria] was under a soldier again.#nt[21] #nh[Captain] #nh[Makpo] said, in words published by the website #nh[Aviationline], that he had been promised a cash reward and a national honour. He died on 18 #nh[March] 2024, aged 84, and by his own account had received neither.#nt[25]

#section[The last aircraft]

#flushp[The rest of the story of #nh[Nigeria] #nh[Airways] can be told in numbers of aircraft. The figure usually quoted for 1984 is 32. By #nh[October] 2000 there were three, and in May 2003 one #nh[Boeing] 737 was fit to fly.#nt[5]]

#photo("../figures/photos/dublin-1993.jpg", [A Boeing 707 of Nigeria Airways outside a hangar at Dublin in February 1993.], [Ardfern. Creative Commons BY\-SA 3.0.], 4.45in)

In #nh[January] 2002 the airline announced the dismissal of 1,000 of its 2,300 employees and promised that they would have their money within three months.#nt[30] In May 2003 the federal cabinet met for the last time before a new term. The information minister, #nh[Jerry] Gana, came out and told reporters what it had decided. “#nh[Nigeria] #nh[Airways] is hereby liquidated,” he said. #nh[Workers] had obtained a court order against it, and the government went ahead. #nh[President] #nh[Olusegun] #nh[Obasanjo] met union leaders afterwards and promised that labour matters would be sorted out.#nt[31] The #nh[Daily] #nh[Independent] dates the formal end to #nh[September] 2004.#nt[32]

In #nh[November] 2003 the government published the findings of a judicial commission on the airline under military rule from 1983 to 1999. More than 400 million dollars should be recovered, it said, from companies and former officials. Two former ministers of aviation were named, #nh[Alabo] #nh[Graham]\-#nh[Douglas] and the retired admiral #nh[Patrick] #nh[Koshoni]. The #nh[London] headquarters had reportedly been sold for half its value. Some of the people in the report had gone to court to stop its publication, although the news agency that said so did not give their names.#nt[33,34] #nh[These] were the findings of a commission, and it convicted nobody.

#nh[Premium] #nh[Times] later reported that the cabinet had approved a draft white paper on the report in #nh[December] 2002, and had ordered prosecutions, and that nothing came of it.#nt[35] In #nh[October] 2018 the #nh[House] of #nh[Representatives] resolved to find out why.#nt[36] #nh[Other] signs point the other way. On 31 #nh[December] 2003 a #nh[Nigerian] press report carried by allAfrica said that the federal government had itself rejected the report of the commission.#nt[37] I could read only the opening of that story. I have not found a published reply from either former minister, and neither can give one now, since #nh[Koshoni] died in #nh[January] 2020 and #nh[Graham]\-#nh[Douglas] in #nh[April] 2022.#nt[38,39] One former managing director named by the commission, #nh[Mohammed] Joji, told #nh[Premium] #nh[Times] in 2013 that the charges against him were a witch hunt, that the white paper had never been gazetted, and that he had not been charged.#nt[35] Even the size of the debt was unclear. The BBC gave 60 million dollars. The #nh[Guardian] of #nh[Nigeria] gave 528 million.#nt[33,40]

#section[The people who were owed]

#flushp[At the end the airline had 6,731 people on its books by the count of the #nh[Daily] #nh[Independent], some still at work and some already on pension.#nt[41] They were pilots and engineers, drivers, cabin crew, clerks. #nh[Colleagues] in #nh[Europe] and #nh[America] were paid off almost at once, while in #nh[Nigeria] nothing came.#nt[42]]

In 2008 the government paid some of them pension arrears worth five years.#nt[40] Then there was silence again. In #nh[December] 2013 #nh[Josephine] #nh[Iwasomi], who had worked in communications for the airline, told #nh[Vanguard] that she had not been paid her gratuity. “I don’t have money to feed or sponsor my children’s university education; I had to borrow,” she said.#nt[43] The unions had negotiated a single final payment for each worker, calculated on twenty five years of salary, and put the total at 78 billion naira.#nt[44] In 2016 the #nh[Presidential] #nh[Initiative] on #nh[Continuous] #nh[Audit], an office of the finance ministry, examined the claims and arrived at almost the same total.#nt[40,45] In #nh[September] 2017 the cabinet approved 45 billion.#nt[46] Most of the arguments since then have been about that gap.

In #nh[October] 2017 the former staff had begun to count their dead, and the chairman of their #nh[Elders] #nh[Forum], #nh[Godwin] #nh[Jibodu], gave reporters the names of colleagues who had died within a week. One was a #nh[Captain] #nh[Akintaju].#nt[47] A #nh[Captain] #nh[Akintaju] had been in the first class of the federal flying school in 1961, one of seven chosen from nineteen.#nt[4] They may be the same man.

When the approved money did not come either, pensioners blocked the road to #nh[Lagos] airport for hours on 6 #nh[February] 2018. One of their colleagues had died that morning before the march began. The chairman of the pensioners, Sam #nh[Nzene], said over 900 had died, and those were only the ones reported to him.#nt[47] On 28 July of that year #nh[Bello] Da U, a former company secretary of the airline, died in a hospital in Kano after his family could not raise the money for his bill.#nt[41]

On 24 #nh[September] 2018 #nh[President] #nh[Muhammadu] #nh[Buhari] approved 22.68 billion naira, half of the 45 billion. The new finance minister, #nh[Zainab] #nh[Ahmed], said that such a situation “cannot be allowed under a responsible administration”.#nt[45] In #nh[October] the old staff queued at the airport in batches of up to 600 a day with their letters of appointment, confirmation, promotion and retirement. Some were brought in wheelchairs, and #nh[Captain] #nh[Sheriff] #nh[Mohammed] #nh[Badamasi], himself retired from the airline, said that people from far away had slept there for three days. #nh[Eunice] #nh[Nwanosike] was 89. She came with a walking stick, her letter of employment and her identity card. She had joined on 1 #nh[September] 1956, she said. That was two years before #nh[Nigeria] #nh[Airways] existed, when the flying was done by the West #nh[African] #nh[Airways] #nh[Corporation]. She had been put in charge of the printing press, and had retired in 1984. “I thank God for sparing my life to collect my money,” she told the reporter from #nh[Aviation] #nh[Metric].#nt[48]

#nh[Relatives] of the dead came too. Seun #nh[Wright], whose mother had been an engineer with the airline, said that more than 150 names had been left off the list.#nt[49]

In May 2019 the president approved the second half.#nt[50] #nh[Money] began to arrive around the end of that year, but it did not reach everyone, and in June 2021 a last group of about 1,000 people was still waiting.#nt[51,52] That #nh[September] the government side declared the matter closed, and #nh[Nzene] agreed. “We have been cleared,” he said.#nt[53] Many of those he spoke for did not agree. #nh[Seven] months later a group of them asked the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] to refuse a licence to #nh[Nigeria] Air, the proposed new national airline, until they were paid the 33 billion that lay between the 78 billion they had claimed and the 45 billion the cabinet had approved.#nt[42]

In June 2025 #nh[President] Bola #nh[Tinubu] approved a final 36 billion naira.#nt[44] The reports explain the figure in different ways. The #nh[Guardian] called it half of an approved 72 billion, and The Sun called it the balance of the 78 billion.#nt[54,44] A year went by. #nh[Between] 16 and 18 June 2026 four elderly former employees, Ore #nh[Salako], #nh[Ayuba] #nh[Kyari], Prex #nh[Porbeni] and #nh[Chris] #nh[Aligbe], travelled to #nh[Abuja] to ask why nobody had been paid. #nh[Officials] at the finance ministry told them that the file could not be processed, because the document bearing the approval of the president was missing.#nt[54,55] In late #nh[August] it was reported to have been found.#nt[56]

On 11 #nh[September] 2026 the finance minister, #nh[Taiwo] #nh[Oyedele], called the press together in #nh[Abuja]. The government had paid 2,100 former workers and cleared another 600, at a total of 18 billion naira, half of what the president had approved. “Some have grown old waiting,” he said. It was an entitlement and not a favour, he told them, and he apologised.#nt[57,58] Then he was asked about inflation. The sums would be paid as documented, he said, with nothing added for the years.#nt[57] The Rio #nh[Times], a newspaper in #nh[Brazil], valued the whole payment at 13.6 million dollars.#nt[59] By then the delay had eaten most of what the money was worth. Half of the 45 billion was worth about 74 million dollars at the official rate of 2017. At the rate of #nh[September] 2026 the same number of naira was worth about 17 million.#nt[60]

By 19 #nh[October] the number paid had reached 3,300.#nt[61,62] The former workers have put the number still waiting at anything from 4,000 to more than 6,000. BusinessDay asked the government to publish a figure.#nt[63,54,64] Nor does anyone agree on the dead. Over the years the former workers have given totals from about 600 to more than 2,000, and in #nh[September] 2026 a union chairman, #nh[Ibekwe] #nh[Festus] #nh[Ezeala], said over 3,000.#nt[44,40,42,65] #nh[There] is no official count.

At the end of #nh[October] 2026 families of the dead still stood in line at #nh[Lagos] airport to prove who they were.#nt[63] A month later #nh[Omolola] #nh[Oloworaran], the head of the #nh[National] #nh[Pension] #nh[Commission], promised to look into complaints from people who had still received nothing.#nt[66]

#part[II][The Crashes]

#chapter([4], [Fire Over Jeddah])

#flushp[#lead[THE FAX FROM JEDDAH] that was headed “TOP URGENT” was addressed to the mechanics of a DC\-8 jet from #nh[Montreal] that had landed at #nh[Accra], in #nh[Ghana], at ten minutes to five on the morning of 10 July 1991. It came from the project manager, the man who ran the schedule, and it asked them to do everything possible to bring the aircraft back by 11 that morning, #nh[Jeddah] time. “#nh[Situation] with #nh[Nigerian] #nh[Airways] critical,” it said. #nh[Passengers] had been given to other carriers because of the delay. Then came the instruction. “Do not let maint change wheels in Acc.”#nt[1]]

To change wheels was exactly what they had planned, for the aircraft was due to stay on the ground for four hours, and in that time two mechanics who had waited for it at the airport meant to change both nose wheels and three of the eight main wheels, numbers 1, 2 and 4. The job had gone badly from the start. The spare wheels were in locked storage and the mechanics could not get at them, and by the time the wheels were brought out the fax had arrived.#nt[1]

The mechanics, the flight engineers and the aircrew talked it over. #nh[Witnesses] later said that everyone agreed the change could wait. The spare wheels were loaded into the hold, and the aircraft left at 7.30.#nt[1]

At least some of them knew something that nobody had told the managers in #nh[Canada]. #nh[Three] days before, in the same city, a specialist had put a gauge on those tyres, and two of them were low.#nt[1]

#section[The gauge]

#flushp[The aircraft was 23 years old and had flown more than 49,000 hours. It was operated by #nh[Nationair], a charter airline based near #nh[Montreal].#nt[1] It had left #nh[Canada] on 2 July with three full crews, three maintenance men and the project manager, to carry pilgrims home from #nh[Jeddah] to West #nh[Africa] in the season after the Hajj.#nt[1]]

#photo("../figures/photos/nationair-dc8.jpg", [The DC\-8 that was lost at Jeddah, C\-GMXQ of Nationair, at Gatwick, near London, on 9 April 1989.], [Lewis Grant. Creative Commons BY\-SA 4.0.], 4.45in)

The gauge reading had come about through another delay, when on 6 July the weather radar failed and the aircraft was stuck in #nh[Accra] for 34 hours. An avionics specialist used the time to begin a routine inspection early, and it included the tyres. The company standard was 180 pounds per square inch. On number 2 he found 160, and on number 4 he found 155. He wrote the figures on the form in blue ink, put a mark in the margin beside each, and did not sign for them. He said afterwards that he had told the lead mechanic and a flight engineer.#nt[1]

#nh[Saudi] investigators recovered most of the form from the wreck and sent it for forensic examination, which showed that at some later point it had been changed. #nh[Under] the figure of 180 for tyre number 2 the examiners found the original 160. Tyre number 4 had been altered as well, probably to 185. The new figures were in black ink, over the initials of a second mechanic who had not been in #nh[Accra] when the readings were taken. He acknowledged his initials, but he could not say when or why he had made them. The investigators found no evidence that anyone added gas to any tyre at any time during the whole deployment.#nt[1]

They did not claim to know the motive. #nh[Their] best guess was that the men simply did not understand what a low tyre could do, and knew that new wheels would come soon anyway.#nt[1]

When the investigators asked a cross section of airline staff about soft tyres, they found that most people had got the danger wrong. They heard about uneven wear and shorter life. Most of them also believed that a low tyre could be spotted by eye. So the investigators took a DC\-8 and let the air out of tyre number 2 in steps, with a photograph taken at each one. At the level where the danger begins there was no difference to see, and even at 40 pounds there was no clear visual sign.#nt[1]

The wheels sit in pairs on an axle, and what happens between them is hidden from view. When one tyre goes soft, its partner takes the extra load and bends further than it was made to. The bending makes heat inside the rubber. A shortfall of about 15 percent in one tyre can be enough to bring its partner to a critical temperature.#nt[1]

#section[Forget it]

#flushp[The DC\-8 reached #nh[Jeddah] at two in the afternoon of 10 July. It should have left again that day with a load of pilgrims for #nh[Sokoto], but the passengers took too long to process and the flight was put back to the morning. The mechanics worked on the aircraft for about three hours and went to the hotel. They fixed several small faults, none of which they entered in the log. One of them said later that he had reminded the lead mechanic that the tyre pressures must be checked before the next flight.#nt[1]]

At three in the morning the crew were woken. They were #nh[William] #nh[Allan], the captain, Kent #nh[Davidge], the first officer, and #nh[Victor] Fehr, the flight engineer.#nt[2] #nh[Allan], who was 47, had spent 21 years as a military pilot in #nh[Canada], and Fehr had 24 years in the military behind him.#nt[1] Kay #nh[Smith] led the cabin crew.#nt[3]

The pilgrims boarded, 247 of them. A little before eight, with every seat filled and about half an hour left on the ground, the lead mechanic told a coordinator at the ramp that he needed nitrogen for a tyre. A supervisor drove him to a workshop that served other airlines, where the bottles were empty. The only other supply was with #nh[Saudia], the #nh[Saudi] national carrier, and a request to it would take time.#nt[1]

They drove back, and the lead mechanic told the project manager. The coordinator stood near enough to hear the answer, and he repeated it to the investigators. The project manager, he said, consulted nobody. What he said was, “#nh[Forget] it.”#nt[1] #nh[Those] words rest on one memory. The coordinator also remembered the soft tyre as number 6, and the investigators found nothing to support that.#nt[1]

The official report leaves out the names of the two men, and this book will follow it. By the account of the investigators neither had been prepared for the choice that fell to him that morning. The project manager had come from passenger services and had only recently joined the planning department. The vice president he worked for told investigators that he had recognised the lack of operational experience, and had arranged for an experienced captain to be sent out as well, although that captain was given no authority over anyone. The lead mechanic did not yet hold a #nh[Canadian] maintenance licence.#nt[1]

#nh[Under] #nh[Canadian] rules the flight engineers were the only people on the team who could sign the aircraft as fit to fly. They signed, but took no part in the maintenance. Fehr had signed that morning at 5.40, more than two hours before anyone went looking for nitrogen. The investigators found no evidence that he or either pilot was ever told about the tyre. The cockpit recorder, which ran on through the taxi and the takeoff, contains no mention of one.#nt[1]

Then the project manager and the lead mechanic climbed aboard with everyone else. They are both on the list of the dead.#nt[3]

#section[Ten minutes]

#flushp[The DC\-8 pushed back at about ten past eight and taxied for 11 minutes, just over five kilometres, on the soft tyre and its overloaded partner.#nt[1] At two minutes to 8.30 #nh[Davidge], who had the controls, released the brakes.#nt[4]]

By the record left on the runway, tyre number 1 began to shed patches of rubber 160 metres from the start. By 290 metres it was gone and the bare rim was on the concrete. Then number 2 began to fail.#nt[1]

In the cockpit, about 15 seconds into the roll, there was a flapping noise. Fehr asked what it was. “We gotta flat tyre, you figure?” said #nh[Davidge]. #nh[Allan] asked whether he was leaning on the brakes. #nh[Davidge] said he was not.#nt[1] The aircraft had reached around 50 knots when the noise began, and it would not reach the speed at which a pilot is committed to fly until 45 seconds after brake release.#nt[1] #nh[There] was still room to stop, though the crew did not know that they had a reason to. #nh[Nobody] suggested it. #nh[Davidge] remarked on “sort of a shimmy”. Six seconds after the commitment speed, #nh[Allan] called for the nose to come up.#nt[1]

#nh[Witnesses] beside the runway saw sparks and flame around the left main wheels. Then the wheels folded into the belly and the flames disappeared from view.#nt[1] They had not gone out. The burning rubber was now in a closed space with the hydraulic lines and the wiring, with the centre fuel tank just in front and the floor of the cabin directly above. The DC\-8 had no fire detector there and nothing to put a fire out.#nt[1]

#nh[Hydraulic] lines carry fluid that is kept under pressure by pumps, and on a large jet it is this fluid that works the flaps, the surfaces that steer the aircraft, and the spoilers, which are the panels on the wings that help to slow it down. The cabin overhead depends on pressure of another kind. Air is pumped into it because the air outside is too thin to breathe safely at the heights where jets fly, and a loss of cabin pressure means that this air is getting out.#nt[5]

The pilots had only a series of small puzzles to go on. Two minutes and 16 seconds after the brakes came off, Fehr reported low pressure lights. #nh[Twelve] seconds later he reported a loss of cabin pressure. Then came a warning light for the spoilers, then a landing gear light, and then the hydraulics.#nt[1]

When #nh[Allan] called the tower and asked to level off, the call sign of his flight was #nh[Nigerian] 2120, but he gave the name of his own airline and said “#nh[Nationair] Two One Two Zero”. The controller asked him to confirm who he was. No reply came. By chance a #nh[Saudi] airliner was on its way back to the same airport with a pressure problem of its own, and the controller took the voice for that one. For about three minutes the two men talked past each other. #nh[Allan] told him that the hydraulics had begun to go and that he believed he had blown tyres, and he declared an emergency. The controller offered him a runway that suited the other aircraft.#nt[1]

Five minutes into the flight Kay #nh[Smith] came through the cockpit door. Her words are only partly clear on the tape. “#nh[Smoke] in the back,” she said, “real bad.” The investigators believed that this was the first the pilots knew of a fire. #nh[Allan] told her they would go back. Soon afterwards #nh[Davidge] reported that he had lost the ailerons, the surfaces that bank the wings. #nh[Allan] answered that he had it. The cockpit recorder stopped there.#nt[1] On the tapes from the tower, which went on, the controller, who still thought he had two separate problems, told #nh[Nigerian] 2120 to climb. “OK sir I cannot climb, I cannot climb,” said #nh[Allan]. “We are at two thousand feet now declaring an emergency, we have flight control problems.”#nt[1]

Only then did the controller realise which aircraft was in trouble. He began to steer it home.#nt[1]

#nh[About] 11 miles from the airport, where a pilot would normally lower the wheels, the first of the bodies fell. The investigators later gave what they thought the best explanation. The fire had burned through the floor above the wheel wells. The wheels were probably lowered at that point, and the air that rushed in destroyed more of the floor.#nt[1]

By now #nh[Allan] apparently both flew the aircraft and worked the radio. #nh[Three] times the controller called and got no answer. Then the voice came back. “#nh[Nigeria] Two One Two Zero declaring an emergency, we are on fire, we are on fire, we are returning to base immediately.”#nt[1] He asked for emergency vehicles, and said they would be evacuating on the ground. #nh[About] 40 seconds before the end he said that they were lined up with the centre runway. The controller cleared him to land on any runway he liked.#nt[1]

The DC\-8 came down at 8.38, some 2,875 metres short. #nh[Witnesses] saw it pitch forward and break. All 261 people on board died.#nt[1,4]

#section[Whose fault]

#flushp[The #nh[Presidency] of #nh[Civil] #nh[Aviation] of #nh[Saudi] #nh[Arabia] led the inquiry and issued its report in June 1993.#nt[4] It was blunt about what had been done on the ground. The aircraft had left the ramp unfit to fly. The mechanics had known of the low tyres and had not dealt with them, and the only record of the true pressures had been altered. The project manager knew that a tyre was low, was not qualified to judge what that meant, and “directed that the aircraft depart without servicing the tyre”. The lead mechanic, who did know that the tyre needed attention, did not overrule him.#nt[1]]

#nh[Elsewhere] in the report the investigators called the project manager “a totally unqualified person in terms of aircraft safety” who had been allowed to take technical decisions.#nt[1] #nh[There] was no written structure for the deployment, no single person in charge of it, and a planning team that had been given four days to prepare. The mechanics reported to one company office, the operations officer to another and the project manager to a third. Head office was told by telephone that all was well.#nt[1]

On the pilots, the #nh[Saudi] and #nh[American] investigators disagreed. The #nh[Saudi] report found that the captain had not been given enough warning to justify stopping, and noted that his airline had never trained him to stop for a tyre. The #nh[National] #nh[Transportation] #nh[Safety] #nh[Board] of the #nh[United] #nh[States] read the report before it was issued and objected. The crew had suspected a flat tyre at low speed with plenty of runway left, it wrote, and the captain had not reacted. Had they left the wheels down after takeoff, “the accident might have been averted”. The #nh[American] worry was that the report would send the wrong message to other crews.#nt[4]

The #nh[Saudi] report recommended that every public transport aircraft carry fire detectors in the wheel wells and pressure sensors on the tyres, that crews be trained in how tyres fail, and that anyone taking a decision about airworthiness be qualified to take it.#nt[1]

#section[The chain of contracts]

#flushp[#nh[Behind] #nh[Flight] 2120 lay a pile of paper, and the report sets the contracts out one by one. The #nh[Nigerian] #nh[Pilgrim] #nh[Board] hired a #nh[Nigerian] company, #nh[Holdtrade], to carry its pilgrims. #nh[Holdtrade] hired a #nh[Saudi] company, Al #nh[Rajhi], to find aircraft. Al #nh[Rajhi] went to a broker, and the broker went to the parent company of #nh[Nationair]. One term of the deal was that flights would be operated “under the auspices of #nh[Nigerian] #nh[Airways]”, which supplied its name and flight number, permission to cross borders and support on the ground. The ground handling it passed to another firm in #nh[Jeddah].#nt[1]]

So the pilgrims flew under a national name with a crew the national airline had not chosen, on an aircraft it had not hired. #nh[Officials] of #nh[Nigeria] #nh[Airways], whom the #nh[Deseret] News quoted without their names, said that week that they were angry about how this had come to be. Two years earlier the government had ended the monopoly of the airline on pilgrim traffic, on the ground that it could not cope with the numbers.#nt[6]

#nh[Canada], which had licensed the operator, did not know the operation existed. Its transport department examined foreign charters only if they lasted more than 21 days, and this one was for 20. #nh[Nobody] had to tell the inspectors, and nobody did.#nt[1]

#nh[Nothing] in the report suggests that the contract was cut to 20 days in order to avoid attention.#nt[1] A review of papers in #nh[Canada] might never have reached the tyres in any case.

#section[Two countries afterwards]

#flushp[#nh[Nigerian] state radio carried the news late in the afternoon, hours after the crash. In #nh[Sokoto] hundreds of people went to the offices of #nh[Nigeria] #nh[Airways] and #nh[Holdtrade]. The airport in #nh[Lagos] was overrun. #nh[Officials] had no list of names to give, and since around 10,000 #nh[Nigerians] had made the pilgrimage that year, any of their families might have been waiting for someone on that aircraft. #nh[President] #nh[Ibrahim] #nh[Babangida] declared a day of national mourning, and the radio asked people to go to the mosques and pray.#nt[7,6]]

At the crash site it was so hot that the remains were collected at once, without a plan of where each had lain. Nine of the crew were identified. #nh[About] the pilgrims the report has one sentence. “No attempt was made to identify the passengers.”#nt[1] I have not been able to name one of them either. The crew can be named because their colleagues kept a page for them, and I found no such page for the 247.

The #nh[Nigerian] magazine #nh[Newswatch] asked in its issue of 29 July whether the civil aviation authority had ever certified the DC\-8 to operate in #nh[Nigeria], and reported that a team led by the head of that authority, Ado #nh[Dahiru], had begun an investigation.#nt[8] No report from that team has come to light, and neither has any public record of what the families of the 247 were paid.

In #nh[Canada], where the story lasted longer but not by much, Lina #nh[Colacci] lost her sister #nh[Dolores], a flight attendant aged 23. She said later that #nh[Dolores] had kept a journal, had written that the safety of the airline frightened her, and had begun to prepare to quit. She said that relatives had brought a lawsuit which came to nothing when the company failed, and that #nh[Nationair] never sent “even an apology”.#nt[9]

Four months after the crash the airline locked out its cabin crew in a dispute that ran for more than a year. It went bankrupt in 1993 with more than 60 million dollars owed to the #nh[Canadian] government. Its founder, #nh[Robert] #nh[Obadia], who had always rejected claims that his airline was unsafe, later pleaded guilty to eight counts of fraud connected with the business and was ordered to pay 234,000 dollars to creditors. In 1998, seven years after the fire, the federal government declared that there had been deficiencies at #nh[Nationair], especially in maintenance.#nt[9,10,11,12]

The flight attendants of the #nh[Toronto] base raised money among themselves for a plaque and planted a cherry tree. It honours the crew and the pilgrims together.#nt[3,9]

The spare wheels that had waited behind a locked door in #nh[Accra] flew back to #nh[Jeddah] unused. The lead mechanic had thought of fitting them in #nh[Sokoto], at the end of the next flight. When the investigators sorted the wreckage they could tell the spares from the other tyres at once. The tread was still full.#nt[1]

#chapter([5], [The Swamp at Ejigbo])

#flushp[#lead[IF ANYONE IN LAGOS] should have known what had happened to the #nh[Hercules] from Jaji, it was #nh[Lieutenant] #nh[Colonel] #nh[Owoye] #nh[Azazi], who commanded an intelligence group in the garrison. At about eight in the evening of #nh[Saturday] 26 #nh[September] 1992 he took a long distance call from #nh[Lieutenant] #nh[Colonel] #nh[Kayode] Are, an instructor at the #nh[Command] and #nh[Staff] #nh[College] in Jaji, who wanted to know why the plane that should have brought his students home had not come. #nh[Azazi] had heard nothing.#nt[1]]

He rang other officers, who had heard nothing either, until in the end he reached the security chief of #nh[General] Sani #nh[Abacha], the #nh[Chief] of #nh[Defence] #nh[Staff], who told him that a plane with students from Jaji had crashed somewhere behind #nh[Festac], a district of the city. No orders came with the news.#nt[1] At about eleven #nh[Azazi] drove out to look. It was dark and there was nobody there. When he got home his own commander, who had also just heard, had telephoned to order that they both start looking at half past five in the morning.#nt[1]

By then the aircraft had been down for 12 hours. It lay in a swamp at #nh[Ejigbo], a few miles from the main air force base, two army cantonments and a naval barracks.#nt[1]

That account comes from Nowa #nh[Omoigui], a doctor and military historian who questioned air force contacts in 1992 and wrote it up ten years later, because the official report has never been released.#nt[1] #nh[Azazi] rose to be a general and the national security adviser. He died in a Navy helicopter that crashed in #nh[Bayelsa] #nh[State] on 15 #nh[December] 2012.#nt[2]

#section[The aircraft]

#flushp[The passengers were mostly majors and officers of equal rank from the navy and the air force. They were the senior class at Jaji, the fifteenth to take the course, and they had been in #nh[Lagos] to tour the navy.#nt[1,3] #nh[Among] them were five officers from #nh[Ghana] and one each from #nh[Tanzania], #nh[Zimbabwe] and #nh[Uganda].#nt[4] Such a course is where an army sends the people it expects to promote.]

They should have left on the #nh[Friday], but the #nh[Hercules] developed a fault and did not go,#nt[3] and on the #nh[Saturday] it was put off again. #nh[According] to #nh[Omoigui], word had come that the aircraft had suffered engine trouble on flights to other cities.#nt[1] Some officers gave up waiting and bought airline tickets, or went home. #nh[Others] climbed aboard who were not on the course at all.#nt[1]

The aircraft was a #nh[Lockheed] C\-130, a transport with four propeller engines, delivered to #nh[Nigeria] in the 1970s and numbered NAF 911. It was built to seat 92 soldiers. More than 150 people got in. #nh[Omoigui] wrote that most had no seat belts and that some of the luggage was loose.#nt[1] The two pilots were Wing #nh[Commanders] J. P. #nh[Alabesunu] and A. S. #nh[Mamadi].#nt[1,3] The website Archivi.ng, working from newspapers of the time, spells the surname of the first pilot #nh[Alaboson].#nt[5]

#photo("../figures/photos/c130.jpg", [A C\-130 of the Nigerian Air Force, the type that was lost at Ejigbo. The record of the picture does not say which aircraft of the fleet this is, or when it was taken.], [Bob Adams. Creative Commons BY\-SA 2.0.], 4.45in)

They took off late in the afternoon, and what happened next was over in about three minutes. One engine failed, and then a second. The pilots seem to have been trying to come down in the #nh[Ejigbo] canal when a third engine failed. The nose dropped and the aircraft went into a mangrove swamp.#nt[4] The air had been clear and visibility good.#nt[6]

#nh[Funke] #nh[Akanni], a resident of #nh[Ejigbo], was quoted as calling it one of the most dangerously low flights. Bola #nh[Arije], a resident of #nh[Okota], compared the noise of the impact to an earthquake. #nh[Their] words were collected later by a blog, which does not name the newspapers it took them from.#nt[7]

#section[Sunday]

#flushp[The control tower knew that something was wrong, but the accounts conflict on what was done about it. One says that a small air force plane went up before dark, another that it was a helicopter of the #nh[Bristow] company, and they differ on whether it found the wreck. Nowa #nh[Omoigui], who reported both, could not say which was right. A few civilians and airmen got close to the place that night and turned back, because it was too dark and the swamp too deep.#nt[1]]

The crash was not confirmed until #nh[Sunday] morning, when bodies were seen floating.#nt[8] #nh[Hundreds] of relatives had reached the swamp by then, and a reporter for the #nh[Associated] #nh[Press] heard the screams of women. #nh[Clothes], shoes and toiletries were spread over the surface.#nt[6] The nose and one wing were buried in the mud. An airline pilot who had come to look, and whom the agency did not name, was overheard as he told a general that he thought it was engine failure.#nt[6]

#nh[Local] people went at the wreck with iron bars, axes and cutlasses.#nt[5] #nh[There] was talk of a chain saw, but with aviation fuel so close nobody dared. The dead had been thrown forward into the front of the aircraft, under the water. #nh[Omoigui] wrote that they were taken out by canoe, two at a time.#nt[1]

By the account of #nh[Omoigui], an army intelligence officer in #nh[Lagos] spoke to the #nh[American] defence attache about heavy helicopters, and the high command of the army answered that national pride forbade it. He also repeated a published claim that #nh[Britain] and the #nh[United] #nh[States] had offered help within hours and been refused, and he said plainly that he had not been able to verify it.#nt[1] #nh[Westminster] #nh[Dredging], a foreign company with a base in #nh[Lagos], felled trees and laid a walkway across the swamp for the bodies to be carried over. That part is not in dispute. The last of them were lifted out in nets under helicopters.#nt[1]

#nh[Whether] anyone could have been saved is an old question. The newspapers of the time, as collected by the website Archivi.ng, and the historian #nh[Omoigui] agree that no organised rescue came when it might have mattered.#nt[5,1] It has been said ever since that some of them lived for a time after the impact.#nt[1,9] #nh[Omoigui] wrote of reports that notes had been scribbled inside the wreck.#nt[1] The magazine #nh[Newswatch] was told by its sources, according to a later summary of its story, that the official panel had put the deaths down to suffocation, after swamp water entered through a crack in the tail.#nt[10] I have found no official statement on it, so the families have had to live with the question.

#section[How many]

#flushp[The government announced 163 dead and aviation databases give 159, while the families who went before a national commission spoke for 186 officers.#nt[6,11,12] #nh[Babangida] gives 159 in his memoirs, with nine foreigners among them.#nt[13] By more than one account there was no passenger list.#nt[1,4]]

They were buried together in #nh[Abuja] on 5 #nh[October] with full military honours.#nt[1] The government had called off the celebrations for independence day.#nt[5] #nh[President] #nh[Babangida] told the mourners that the crash was “a calamity, shocking in its impact and devastating in its finality”.#nt[1]

#section[The Newswatch story]

#flushp[#nh[General] #nh[Abacha], who was also minister of defence, had ordered an inquiry within a day.#nt[6] A panel was set up under a rear admiral named #nh[Elegbede],#nt[1] and then nothing was heard.]

In its issue of 17 May 1993 the magazine #nh[Newswatch] told its readers that the findings had not been made public, and that its request to interview the head of the air force had not been granted.#nt[14,10] Its reporters therefore wrote down what military sources had told them.

I know the issue only through a detailed summary, posted on #nh[Facebook] on the anniversary in 2026, which sets out what it said. The panel had reported to the ruling military council. It put the crash down to the failure of engine number two, which was thought to be the best of the four, and on which engineers had worked that same day. The other engines had not given enough thrust. #nh[Maintenance] methods were poor and some of the manuals were out of date.#nt[10]

For about seven months, the summary goes on, the aircraft had been grounded, until roughly three weeks before the crash. Four days before the end it had been sent to move the official cars of the president, and at #nh[Abuja] it had needed up to three hours of repairs to a propeller. It was released for service on 25 #nh[September], the day before it fell.#nt[10]

The sources of the magazine did not think the aircraft was too heavy, but they did think it was badly packed. #nh[There] were more people than seats, some on the laps of others and some standing. When the engines failed, those people were thrown forward, and their weight went with them.#nt[10]

#nh[Every] aircraft has a greatest weight at which it may fly. #nh[Above] that it needs more runway, climbs badly and may not leave the ground at all. #nh[Badly] placed weight is a separate fault. An aircraft has a point at which it balances, as a plank does on a stone, and that point must stay between limits set by the manufacturer. If it is too far forward the nose is heavy, and if it is too far back the tail is heavy and the pilot may lose control. #nh[People] and baggage that move about in flight move the balance with them.#nt[15] #nh[Seats], belts and nets on cargo are there to keep the weight where it was put, and an aircraft can be well under its limit and still be dangerously loaded.

One technical hope came to nothing. The vice president had said that the flight recorder would be analysed in #nh[America], but the sources of the magazine said that military #nh[Hercules] aircraft did not carry one.#nt[10]

The sources were unnamed. The #nh[Bureau] of #nh[Aircraft] #nh[Accidents] #nh[Archives] in #nh[Geneva] offers a different cause altogether, that the fuel was contaminated with water and bacteria, and says only that this is what is believed.#nt[11]

#section[Asking]

#flushp[The four young men who hijacked a #nh[Nigeria] #nh[Airways] #nh[Airbus] in #nh[October] 1993, whose story is in #nh[Chapter] 3, had put the crash among their demands.#nt[16]]

The widows, many of them in their twenties, asked by letter.#nt[17] They told reporters over the years that they had been put out of their quarters soon after the burial, that some states gave them houses and others did not, and that they had been warned that if they remarried they would lose what they were owed.#nt[17,18] “They asked us not to marry another man, but they refused to cater for our family,” said #nh[Risikat] #nh[Mukoro], the widow of a major, in 2012.#nt[17]

#nh[After] the return of civilian rule in 1999 the new government set up a commission under a retired judge, #nh[Chukwudifu] #nh[Oputa], to hear complaints about the military years. Four people, #nh[Hadizar] #nh[Pindar], #nh[Doshima] Adaa, #nh[Franca] #nh[Odache] and #nh[Nwano] Eze\-#nh[Ukagha], came to it for the families of the C\-130. #nh[Promises] made at the graveside had not been kept, they said, and then they came to what the commission recorded as the most important matter. They “wondered why the report of the panel of inquiry that investigated the cause of the crash was not released and given to the families of the victims as promised”.#nt[12]

One other widow, #nh[Adebukunola] #nh[Oshodi], whose husband was a civilian official, filed a petition of her own. She suspected that the passengers had been deliberately ordered on to a faulty plane. She did not appear on the day and the commission struck the petition out without hearing it.#nt[12] No evidence of sabotage or of a plot has ever been made public, and #nh[Babangida] has put the talk of sabotage down to mischief makers and called the story of a plot a more wicked version of the rumour.#nt[13]

When the main petition was called, on 17 July 2001, the two sides asked for time to settle, and on 19 #nh[September] 2001 they signed. The #nh[Ministry] of #nh[Defence] promised school fees, pensions, gratuities, houses and cars. The fourth and last clause concerned the report. It would be given to the petitioners “as soon as it is received by the #nh[Chief] of Air #nh[Staff] from the manufacturers of the C\-130 #nh[Hercules] aircraft”.#nt[12]

That was nine years after the crash. If #nh[Newswatch] was right, a report had been in the hands of the ruling council since May 1993 or earlier. If the ministry was right, the air force was still waiting for #nh[Lockheed]. The commission recorded the promise without comment.#nt[12]

In 2021 the widows went to see the minister of defence, #nh[Bashir] #nh[Magashi], a retired major general. He asked them to bring him updated facts and figures.#nt[19] In #nh[January] 2024, at a ceremony in Port #nh[Harcourt] where #nh[Oghogho] Musa, the wife of the #nh[Chief] of #nh[Defence] #nh[Staff], had come to give out rice and noodles, the widow of a naval officer took the microphone. “We the women, have not been given our entitlements after 31 years,” said #nh[Folake] #nh[Lasisi].#nt[20]

#section[What the president knew]

#flushp[In the memoirs that he published in #nh[February] 2025 #nh[Babangida] gave the crash about two pages, and there he wrote down, as a settled matter, what the families had been asking for since 1992.#nt[13] #nh[There] had been two investigations, he said, one by the air force and one by the manufacturer. They “established that two significant factors caused the accident”.#nt[13] The first was poor maintenance. Age and shortage of money had led the air force to strip some of its transports for parts so that a few could fly. Most of those few were overdue for scheduled maintenance. NAF 911 was one that was still judged serviceable. The second, by his account, was weight.]

#nh[Three] engines, he wrote, failed soon after takeoff “as a result of both fatigue and excessive load”.#nt[13]

He went on to say that it was only when the investigators “disclosed the report” that it was established that the cause lay in technical faults and in “oversights by those responsible for ensuring that the fleet was airworthy”.#nt[13]

#nh[Babangida] and #nh[Newswatch] agree that the aircraft had not been properly looked after. They do not agree about the load. He counted it as a cause, and the people the magazine spoke to did not. If the report was disclosed, as he wrote, it was not disclosed to the families, whose government was still promising it to them eight years after he left office.#nt[12]

#nh[Losing] engines makes any fault in the load worse, because the power that goes is mostly the power the aircraft was using to climb.#nt[21] A #nh[Hercules] is built to survive the loss of one. By the account of the #nh[Aviation] #nh[Safety] #nh[Network] this one lost three.#nt[4]

My own view is that the silence did more lasting harm than any embarrassment it prevented. The finding that #nh[Babangida] described was ordinary. An air force without money had stripped its own aircraft and flown what was left.#nt[13] #nh[Published] in 1993, that finding would have embarrassed a military government in the year it annulled an election, which may be one reason it was not. #nh[Withheld], it left the field to rumours of murder, and he was among those they touched.

#section[Igbokoda]

#flushp[On 5 #nh[October] 2026, thirty four years after the burial in #nh[Abuja], another transport aircraft of the #nh[Nigerian] Air #nh[Force] came down in another swamp, at #nh[Igbokoda]. #nh[Chapter] 11 is about the people who were on it.#nt[22]]

#chapter([6], [Descent into the Lagoon])

#flushp[#lead[A MAN NAMED OGUNGBAMILA] had gone out to fish with his son in the lagoon near the village of #nh[Oriba], east of #nh[Lagos]. #nh[Aircraft] went over all the time and he paid no attention to the sound of one. It was the afternoon of 7 #nh[November] 1996. #nh[Without] any warning the water around him heaved and his canoe almost turned over, and as he fought to keep it upright he heard an explosion, and then another, from a point about a hundred yards away.#nt[1]]

#nh[After] a few seconds the water was calm again, with nothing on it, no wing and no tail. He told investigators that he suspected an aircraft had gone in, but that he could not be sure. He pushed some sticks into the bottom to mark the place, and when he had finished fishing he went home.#nt[1]

He was the nearest witness to the death of 144 people, and he had not seen it. #nh[Nobody] in the villages had. The #nh[Associated] #nh[Press] reported the next day that the crew of another aircraft had seen a ball of fire,#nt[2] although the investigators found no fire in the air.#nt[1] The man whose job was to watch was in a room at the airport in #nh[Lagos], 32 nautical miles away, where a radar controller watched a label with the number of the flight beside it. He said that it dropped off his screen.#nt[1]

#section[The best in the country]

#flushp[ADC #nh[Airlines] #nh[Flight] 086 had taken off from Port #nh[Harcourt] at 3.52 that afternoon.#nt[3] It was a #nh[Boeing] 727 built in 1969, with 134 passengers and a crew of ten.#nt[1] Port #nh[Harcourt] is the centre of the oil industry, and the route was popular with foreign oil staff. The #nh[British] government thought that six of its citizens were on board,#nt[2] though the spokesman of the airline later counted five foreigners in all.#nt[4]]

One of the #nh[Nigerians] was #nh[Claude] Ake, 57, a political scientist who had been engaged to teach that term at Yale. The year before, he had resigned from a study of the #nh[Niger] #nh[Delta] set up by #nh[Shell], in protest at the execution of the activist Ken Saro\-Wiwa. #nh[David] #nh[Apter], who chaired the #nh[Council] on #nh[African] #nh[Studies] at Yale, called him the leading political scientist in #nh[Africa] “and its most courageous”.#nt[5] #nh[Another] passenger was #nh[Feniobu] #nh[Ajumogobia], who had once been acting principal of the #nh[Kings] #nh[College] school in #nh[Lagos]. At 82, he was on his way to see his family.#nt[3]

In 1995 the airline had been rated the best in #nh[Nigeria], partly because nobody had ever died on it.#nt[2] Its former spokesman, #nh[Utibe] Ukim, wrote later that by #nh[October] 1996 it was carrying just over half of all domestic passengers.#nt[4] The investigators went through its records and found that the aircraft was airworthy and properly maintained, and that the crew were qualified and rested.#nt[1]

ADC had also bought something that the law did not ask for. The 727 carried a device called TCAS, which listens for the signals of other aircraft and warns the pilots when one is too close. No #nh[Nigerian] regulation required it.#nt[1] It works by itself, without any help from the ground.#nt[6]

Of the four men in the cockpit the captain was Dafe Sama, an instructor on the 727, and the first officer was #nh[Babajide] #nh[Afonja]. The man at the controls was #nh[Lawrence] Usen, a former air force pilot in the last part of his training. The flight engineer was Dapo #nh[Folorunsho].#nt[4,1] The voice recorder caught Sama teasing a colleague from the cabin, who had come to say that there was no juice left.#nt[1]

#section[The room]

#flushp[To keep two aircraft apart a controller can put one above the other, or he can keep them a safe distance from each other across the ground. Only one of the two is needed at any moment, but one of them must always be there. The usual international minimum today, at the heights where this story takes place, is 1,000 feet up and down. #nh[Where] there is radar it is about five nautical miles across, and less where the equipment is good enough.#nt[7] Two jets flying towards each other can use up five miles in well under a minute. So the work is done in advance, and a good controller arranges the traffic so that no two aircraft will want the same piece of sky. At #nh[Lagos] two sets of controllers handled arriving traffic. #nh[Approach] control worked by radio, from the positions that pilots reported. #nh[Radar] control worked from a screen and was responsible for everything within 65 nautical miles of the airport and below 14,500 feet.]

The two were supposed to pass aircraft to each other with care.#nt[1]

That evening the recorded weather broadcast kept breaking into the channels the controllers were using, and the transcripts are full of notes about it.#nt[1] #nh[Pilots] added to the trouble. A Kabo Air flight that followed ADC along the same route gave a position that was wrong. The panel of inquiry found that this was common. Most airline pilots, it said, were in the habit of giving false positions in order to get ahead of others in the queue.#nt[1]

At about two minutes to five the radar controller finished with another 727. This was #nh[Triax] #nh[Airlines] #nh[Flight] 185, which had just left for #nh[Enugu], and he told it that it was ten miles east of the field, that radar service was ended, and that it should call approach. The #nh[Triax] jet had not finished its climb, and was still well inside the area that he was supposed to watch. The panel found that he had let them go too early.#nt[1]

#nh[Triax] was outbound to the east and ADC inbound from the south east, in opposite directions, on tracks that were only 24 degrees apart.#nt[1]

Sama wanted to start down, but approach made him wait, because a small aircraft on the opposite course had to pass underneath. The equipment on the ADC jet had seen it already, and the crew told the controller that they had it on their display.#nt[1] But the delay meant that by the time he was allowed to descend, he was so close in that he would have to come down fast.#nt[1]

In the next minute the controller on the approach channel called one aircraft by the wrong number, called again, and got no answer. The pilot of the Kabo flight broke in to complain that the traffic had been muddled, and wanted to know how the crews could be sure that the right people had been given the right clearance.#nt[1]

A steep turn is harder on a wing than it looks. When an aircraft leans over, part of its lift is spent on pulling it round, and the wing has to make more to hold the aircraft up. In a level turn with the wings at 60 degrees it must carry twice the weight of the aircraft. At 80 degrees it must carry nearly six times the weight. The more it has to carry, the faster it must fly to avoid a stall.#nt[8]

#nh[Drivers] know a stall as the moment when the engine dies, but in the air the word is about the wing, and the engines may be running perfectly. It happens when the wing meets the air at so steep an angle that the air can no longer follow the curve of its upper surface. The flow breaks away and the lift falls sharply.#nt[8] In a hard turn a pilot pulls the wing towards that angle in order to hold the aircraft up, so a jet can stall at a speed that would be ample in straight flight.

#section[Seventy one seconds]

#flushp[At 5.00 and 39 seconds ADC 086 called the radar controller as it passed 21,000 feet on the way down. He asked for its signal and found it, at 5.01 and 57 seconds by the transcript, 41 miles out to the south east. He told the crew to steer 320 degrees, to go round other traffic, and to go down to 5,000 feet.#nt[1]]

To steer 320 the ADC jet had to turn right. #nh[Triax] was on the right.#nt[1]

The error took the panel one sentence to state. “The #nh[Radar] #nh[Controller] should have turned ADK 086 left on initial contact but he turned him right thereby setting up a possible midair collision situation with TIX 185.”#nt[1] ADK was the code for ADC. #nh[Going] left, or simply going straight on, would have been better.#nt[1] The gap in height between the two jets had also begun to close. The panel worked out that at the moment they crossed ADC would have been near 16,000 feet on the way down and #nh[Triax] near 15,000 on the way up, and that the distance between them would have shrunk to nothing.#nt[1]

The controller saw it, and at 5.02 and 41 seconds he asked the crew what their heading was at that moment. They were at 315, on their way to 320. “#nh[Maintain] heading 300, maintain heading 300,” he told them. The panel heard urgency in his voice.#nt[1] That would have taken them back to the left.

Six seconds later the machine in the cockpit spoke. “#nh[Traffic], #nh[Traffic].”#nt[1]

By the transcript of the voice recorder it was 5.02 and 58 seconds when Sama took the controls. “I have it,” he said. He had an instruction from the ground, and he had what he could see for himself, and he told the controller that he had the traffic, and that he would keep turning, to 330, to avoid it. The controller did not object, and said that was better.#nt[1]

Then the device gave its real order, which was to reduce the descent and climb.#nt[1] A system of this kind can only tell a crew to go up or down, and has no way to tell them to turn.#nt[6] In that second the 727 was in a turn, and the turn had begun to steepen.

Sama spoke for the last time at 5.03 and 8 seconds, 71 seconds after the flight was found on the radar.#nt[1]

For the first ten seconds or so, the data recorder shows, the turn was steady. Then the wings were at 43 degrees, and stayed there for about ten seconds. Then 65 degrees, then 68, then past 83, almost on edge. The panel concluded that it stalled at high speed and rolled over with its nose down.#nt[1] The 727 passed 490 knots. It pulled a load of 8.4 times the force of gravity on a frame with a limit of 2.5, enough to damage it before it reached the water. By the end the wings had come nearly level and the load had eased. The panel thought that the crew had begun to recover and had run out of height. The tape ends at 5.03 and 40 seconds.#nt[1]

The weather was not to blame. The official report for the hour gave a dust haze and visibility of eight kilometres.#nt[1]

#nh[Triax] flew on and landed safely at #nh[Enugu]. Its crew had never known that ADC was there.#nt[1]

#section[Where is 086]

#flushp[On the tapes from #nh[Lagos], which ran on for several minutes, the radar controller calls ADC 086 again and again. #nh[Approach] calls it. The tower calls it. #nh[Another] pilot asks why he has been stopped at a higher level, and is told that there is traffic somewhere below him whose position cannot be determined. A little later the same pilot asks whether the controller does not have the aircraft on his radar. The controller answers that he had it last at 32 miles.#nt[1]]

At the airline Ukim had a flight of his own to catch when #nh[Godwin] #nh[Aleoghene], an operations manager, ran in and grabbed the radio.#nt[4] It took about 24 hours to find the wreck. Six helicopters searched, most of them lent by oil companies. The #nh[Associated] #nh[Press] pointed out that #nh[Nigeria] had no agency for the job, and that people had demanded one ever since the air force #nh[Hercules] was lost for a night in the swamp at #nh[Ejigbo] in 1992.#nt[2]

What was brought up from the lagoon could not be matched to individuals, and the remains were buried together beside the road at #nh[Itoikin].#nt[1,4] When the panel reported, the airline had still not settled exactly who had been on board.#nt[1]

#nh[Because] #nh[Claude] Ake had been a critic of the military government, there was talk of a bomb.#nt[9] A police bomb team examined the wreckage and found no sign of explosives. The debris lay in an area 100 metres by 25, which ruled out an explosion in the air. “The #nh[Panel] is satisfied that the aircraft was not bombed,” the report says, and that it was not sabotage.#nt[1]

#section[What the panel found]

#flushp[The minister of aviation, Ita Udo Imeh, appointed the panel early in #nh[December]. It adopted its report on 24 #nh[February] 1997, less than four months after the crash.#nt[1]]

The immediate cause, it found, was “the untidy traffic separation by the radar controller”, who had steered ADC towards the track of the oncoming #nh[Triax]. The remote cause was the error of judgement of the captain, who had carried on to 330, and the manoeuvre that followed.#nt[1] The families of the crew would hear those words for years. The chairman of ADC, #nh[Captain] #nh[Augustine] Okon, put it his own way at a memorial in 2021. It was an air traffic control error, he said, and it might have cost two aircraft.#nt[10]

Then the panel wrote down what it had seen at the airport. The radar “breaks down more often than not due to the old age of the equipment”. The last spare of one part had been used up. #nh[There] was no tape to record what the screen had shown. #nh[There] were too few controllers, they sat too long at their positions, and they were not sent on refresher courses. #nh[There] were no direct telephone lines to the operational rooms. The safety directorate that licensed the controllers did not employ anyone who was an expert in their work, and so the airports authority was left to judge itself.#nt[1]

None of this is listed among the causes, and the radar was working at the moment that mattered. The controller himself described how the label of #nh[Flight] 086 dropped off his screen as the two aircraft crossed.#nt[1]

#section[Negligent in the extreme]

#flushp[The magazine #nh[Flight] #nh[International] printed the main findings in May 1997.#nt[11] In #nh[Nigeria] the report itself stayed out of sight for years, and the affair ended up in court. The airline had been grounded after the crash, although Ukim says that the checks found nothing wrong with its aircraft, and it lost the money it had put down on five more.#nt[4,3] Ukim, who spoke for the airline, has also alleged that officials tried to hide what had happened, and that the details of the controller on duty were removed from the record. He also wrote that years later the government quietly owned up.#nt[4] I have found no public statement in which it did so. The published report does not give the name of the controller.#nt[1]]

#nh[Judgment] came on 10 #nh[November] 2009, thirteen years after the crash. #nh[Justice] #nh[Charles] #nh[Archibong] found that the government bodies he was dealing with had failed in their duties. He was hardest on the silence. To hold back the report after it was finished, he said, was “negligent in the extreme and reckless”. That passage is quoted by #nh[Bashorun] J. K. #nh[Randle] in his column in BusinessDay, which is the only form in which I have been able to read the judgment, and I do not know whether it was appealed.#nt[3]

The panel had asked for a national body to deal with disasters,#nt[1] and this recommendation at least was followed by a law. In #nh[March] 1999 Act 12, amended later that year by Act 50, set up the #nh[National] #nh[Emergency] #nh[Management] #nh[Agency].#nt[12]

#section[The new screens]

#flushp[The panel had also asked for better radar for #nh[Lagos].#nt[1] It came thirteen years later, as part of a network for the whole country that #nh[President] #nh[Goodluck] #nh[Jonathan] opened in #nh[October] 2010.#nt[13] The last chapter of this book looks at the state that network is in now.]

#nh[There] is a memorial at #nh[Itoikin] with the names on it. A reporter for #nh[Vanguard] who went there in 2013 found it open to the road, overgrown and used as a toilet.#nt[14] In 2021 #nh[Uloma] Jide\-#nh[Afonja], the widow of #nh[Babajide] #nh[Afonja], and Lai Are, who had been his best friend, had it repaired. She had been pregnant when he died, with a son who was not yet two.#nt[15] On the anniversary the families came and the names were read aloud.#nt[10]

#chapter([7], [Kano Again])

#flushp[#lead[THE FLIGHT WAS FULL,] and Alex #nh[Ekwueme] wanted to be on it. #nh[Ekwueme], who had been vice president of #nh[Nigeria] in the #nh[Second] #nh[Republic], was due to speak at a book launch in Kano, and on the morning of #nh[Saturday] 4 May 2002 the EAS #nh[Airlines] service from #nh[Lagos] to Jos went on to that city. He told the newspaper ThisDay that staff walked him out to the aircraft, that the captain agreed to take him, and that he sat in the exit row where the cabin attendants normally sat, on a ticket marked “crew seat”.#nt[1]]

He reached Kano too late for the launch. He could have gone straight back to #nh[Lagos], but he decided instead to visit the governor and his host, and then to travel on to #nh[Abuja] by road in a borrowed jeep.#nt[1]

#nh[Behind] him, on the jet that would soon leave again, forty seven passengers stayed aboard for #nh[Lagos]. #nh[Twenty] two more passengers joined them, and so did a ground engineer from the airline, whose name was not at first on the passenger list. That made 77 people, eight of them staff.#nt[2] One of the passengers was #nh[Ishaya] Mark Aku, the minister of sports, on his way to watch the national football team play #nh[Kenya] in a warm up match for the #nh[World] Cup.#nt[3]

The aircraft was a BAC 1\-11, a twin engine #nh[British] jet built in #nh[November] 1980. It had been back in the air for two days, after nearly eight weeks on the ground.#nt[2]

#section[The borrowed engine]

#flushp[EAS had bought the jet from the #nh[Romanian] airline TAROM and brought it to #nh[Lagos] in #nh[August] 2001. On 9 #nh[March] 2002 its right engine began to vibrate and lose power, and the airline parked it to wait for a replacement. On 30 #nh[April] a sister aircraft in the same fleet developed a cooling fault that would take about a week to repair. EAS needed an aircraft at once, so it took an engine off the sister aircraft and fitted it to the parked one, and the jet returned to service on 2 May. By the time it reached Kano the transferred engine had run on it for about ten hours.#nt[2]]

The runway was different that day too, because the main strip at Kano, 3,300 metres long, had been closed since 1 #nh[April] for resurfacing. #nh[Civil] flights were using the shorter one, 2,600 metres long, which was normally left to the military. The investigators thought it was probably the first time these two pilots had taken off from it in a BAC 1\-11. #nh[Neither] was a novice. #nh[Captain] #nh[Peter] #nh[Abayomi] #nh[Inneh], aged 49, had more than 14,000 flying hours, about 7,000 of them in a BAC 1\-11. His first officer, #nh[Chris] #nh[Adewole] #nh[Adeboye], had about 8,000 hours in all.#nt[2]

#nh[Shortly] before half past one a voice the investigators took to be that of the captain told the tower that the flight was “ready for space travel”. The controller reported a temperature of 36 degrees and a light wind and cleared it to go.#nt[2]

#section[The takeoff]

#flushp[To the controller, who watched from the tower, the roll looked sluggish. Then he saw a great burst of dust at the far end and knew that the aircraft had run off the runway.#nt[2]]

In the middle of the cabin a passenger named B. A. #nh[Adeshina] sat at the window by the emergency exit. #nh[Adeshina] flew often, and had not fastened the seat belt, which was, by the account given to the investigators, unusual. The roll felt normal until the white markings at the end of the runway passed beneath the window with the wheels still on the ground. The jet crossed 60 metres of paved overrun and went on across dry grass. It struck two approach lights and ran over the pit that held their transformer. The cabin shook so hard that light covers fell from the ceiling. Then it was in the air. #nh[Adeshina] looked out and saw that the aircraft was no longer gaining height and that the houses were only a few metres below, and said nothing to anyone.#nt[2]

#nh[After] the impact came darkness and fire. #nh[Adeshina] stayed in the seat, eyes closed, and prayed.#nt[2]

The #nh[Gwammaja] quarter lies about three kilometres beyond that end of the runway, directly under the flight path.#nt[2] The jet tore the roofs off concrete houses of two storeys, cut a mosque in half and broke apart in flames. It also hit an #nh[Islamic] school. #nh[Residents] and aid workers told the #nh[Associated] #nh[Press] that classes were on their midday recess. Two teachers and two children under ten were killed there all the same.#nt[4]

#nh[Adeshina], whose eyes had been closed all this time, opened them under the shelter of a building and saw #nh[Najeeb] #nh[Ibrahim], a #nh[Lebanese] passenger from the next seat, with hardly a mark on him. The two climbed a staircase and saw two boys who beckoned to them. They jumped onto a lower roof and then to the ground, and the boys took them to hospital.#nt[2] #nh[Emmanuel] #nh[Ikegwuoha], a retired brigadier general, had curled himself into a ball in his seat as people around him screamed and prayed. The next morning his brother in law drove four hours from Jos to identify his body, and thought to ask at the mortuary whether anyone had lived. #nh[Ikegwuoha] had. He was one of four people on the aircraft who survived.#nt[5]

Five emergency vehicles set out from the airport and arrived within ten minutes of the alert. They carried 27,100 litres of water between them. The roads were bad and the crowd was already large. The report says the crews ran out of water and foam very quickly, found no supply nearby, and had to drive back to the airport to refill, which angered the people watching. It nevertheless judged the operation effective.#nt[2] One resident, whose name was not given in the reports collected from ThisDay, said that cries for help could be heard inside the wreck, and that people died because the firemen had no water.#nt[1]

#section[How many died]

#flushp[#nh[Nobody] can say for certain how many people were killed.]

On #nh[Sunday] the #nh[Nigerian] Red #nh[Cross] said that at least 148 bodies had been recovered. On #nh[Monday] it added one more. By its count 74 of the dead had been on the ground, about as many as had died on the aircraft.#nt[6] That is the figure that went round the world.

By the account of the official accident report, which is quite different, 73 people on the aircraft died. It puts the dead on the ground at 30 in one place and at more than 30 in another, with 47 people injured.#nt[2] The #nh[Aviation] #nh[Safety] #nh[Network], which keeps the standard international database, follows the report.#nt[7]

The report also lists where the bodies were taken, and its figures for the hospitals lead to about 33 dead who had not been on the aircraft.#nt[2] A survey published in the #nh[Highland] #nh[Medical] #nh[Research] #nh[Journal] in 2004 points the same way. Its authors, led by M. #nh[Kabir], went to the 56 households affected by the crash and recorded 35 deaths among their members.#nt[8] The survey counted residents and not worshippers or visitors who happened to be in the street. #nh[Mohammed] #nh[Tahir] #nh[Agamou], the state commissioner for religious affairs, said that the remains could not all be told apart and that a combined burial could not wait.#nt[9] It seems to me that a count made in such conditions could easily run too high, and I think the lower figure is nearer the truth, but no authority has ever publicly reconciled the two.

#nh[Fifty] six of the dead could not be identified. Six trucks carried them, wrapped in white cloth, from the prayers at the palace of the emir to two mass graves near the airport.#nt[6,9]

#section[The visit]

#flushp[#nh[President] #nh[Olusegun] #nh[Obasanjo] cut short a tour of southern #nh[Africa] and ordered two days of mourning. He came to #nh[Gwammaja] at seven on #nh[Monday] morning, unannounced and under heavy guard. A resident who had lost two children, #nh[Alhaji] #nh[Malamai], told #nh[Reuters] the visit had lasted five minutes and that he was disappointed the president had not spoken to the families.#nt[10]]

At the palace the president announced a grant of 10 million naira, about 86,000 dollars, and said the victims would be compensated.#nt[6] The managing director of EAS, #nh[Captain] #nh[Idris] Wada, said that #nh[Lloyds] of #nh[London] insured the aircraft and had sent a representative.#nt[1]

No record of any insurance payment to the people on the ground has been made public, and little is known of what reached #nh[Gwammaja] after that, but there is the survey of the 56 households. #nh[Among] its respondents 24 percent spoke of debts they could not pay, 23 percent of school fees they could not pay, and 17 percent said they could not feed their families. #nh[Forty] five percent thought the response of the government had been inadequate.#nt[8]

#section[What the engines said]

#flushp[#nh[Everyone] had assumed engine failure, and ThisDay reported the next day that an engine had failed.#nt[1] The president said the aircraft had apparently lost power.#nt[4] The #nh[United] #nh[Nations] news service IRIN cited air traffic control officials, without their names, for a claim that the pilot had reported trouble with an engine just before the crash.#nt[3] The recording did not support that. The last exchange was the takeoff clearance, and the crew never reported any problem.#nt[2]]

The #nh[Accident] #nh[Investigation] and #nh[Prevention] #nh[Bureau] shipped both engines to the #nh[Rolls]\-#nh[Royce] works at East #nh[Kilbride] in #nh[Scotland], where they had been built. One arrived with a hole in its casing. A visiting expert nominated by the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization] had ordered it cut with a torch one morning in Kano without a word to his colleagues. He said that he had wanted to look for soot on the blades inside. The bureau rejected the explanation, though it found that the evidence had survived.#nt[2]

In a jet engine, which is a machine for moving air, blades at the front turn at great speed, draw the air in and squeeze it. Fuel is sprayed into the squeezed air and burned. The hot gas rushes out at the back and pushes the aircraft forward, and on its way it spins a second set of blades which keeps the first set turning.#nt[11] The front blades work like small wings, and they need clean air that flows smoothly over them. If the flow is upset, they can stall just as a wing does, and the power falls away.#nt[11]

When the engines were opened the investigators found dust, which had been sucked in as the wheels tore across the dry ground, and the compressors had packed it into a solid cake. The bureau concluded that neither engine had failed before the first impact, and took the straight tyre marks on the runway as a sign that both had pushed equally. The weight was more than eight tonnes under the limit. Heat, height and slope were all within what the aircraft could manage. The manual said it needed 2,347 metres, and it had 2,600.#nt[2] So the bureau turned to the crew. Its probable cause was “inability to get the airplane airborne within the safe parameter of the available runway length”. It believed the pilots had not taken account of the shorter runway and had kept their eyes on their instruments until the end was upon them. Dust then robbed the engines of power, and nobody raised the wheels, which stayed down and held the aircraft back. The flight manual said that raising them would have added 200 feet a minute to the climb, and the bureau thought that this might have lifted the aircraft over the first houses by a few feet.

The bureau called the accident “totally avoidable”.#nt[2]

It found no link to the age of the jet and no maintenance error that contributed.#nt[2]

The notes on the left engine are a weak point in the finding. They say that it showed little or no rotation at impact and might not have been running at high power, and that laboratories in #nh[Germany] would be asked to settle the matter. The report gives no answer. It says that the pilots failed to act “for some unknown reasons”. #nh[Since] they were dead, and there was no recording of what they had said, the bureau had to read the state of mind of two men from tyre marks and dust.#nt[2]

#section[The recorder that recorded nothing]

#flushp[Of the two recorders the aircraft was supposed to carry, the one for cockpit sound was never found, in spite of radio appeals, a display on local television and the promise of a reward.#nt[2] The one for flight data was recovered within a day, and #nh[Faminu] Remi, an official of the aviation ministry, told the #nh[Associated] #nh[Press] that it “will tell us what actually happened”.#nt[4] It was opened in #nh[England]. The tape held takeoffs and landings on headings that match no runway in #nh[Nigeria], on flights longer than most #nh[Nigerian] routes. The report called the device, which was not even the model listed in the aircraft papers, a “placebo”. The bureau said that an aircraft engineer had made the logbook entry for the exchange, and it called the entry fictitious and fraudulent. The passage does not name the engineer, and it does not say that the management of the airline knew. The airline maintained throughout that a voice recorder had been fitted.#nt[2]]

At the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], where the inquiry went next, it emerged that the official sent to #nh[Bucharest] before the purchase, whom the report does not name, had attached a list of equipment supplied by the seller, without checking serial numbers against the aircraft. Of the 26 field inspectors responsible for the airworthiness of more than 160 aircraft, ten had no background in aviation. At EAS a single certifying engineer had once worked 34 days without a break. The bureau added that the same slackness over logbooks could be found at most #nh[Nigerian] airlines. It asked for an end to the practice of keeping one grounded aircraft as a store of parts for the others.#nt[2]

The bureau did not say that any of this had caused the crash. But when the crash came, the state had no recording to tell it why.

#section[The rule that came first]

#flushp[On #nh[Wednesday] 8 May the aviation minister, Kema #nh[Chikwe], grounded every BAC 1\-11 in the country. She said that aircraft more than 22 years old would no longer be registered and that owners had five years to phase out those already flying.#nt[12] The country meant to build up its airlines, she said, and “we do not intend to do so with geriatric aircraft”.#nt[13]]

The age limit has been remembered ever since as the lesson of Kano, but the government had announced it in #nh[April], before the crash, and private airlines had already protested.#nt[14] Kano gave an existing proposal the force it had lacked. Nor would the rule have kept this aircraft out, at 21 years old. #nh[Harro] #nh[Ranter] of the #nh[Aviation] #nh[Safety] #nh[Network] told #nh[Reuters] that age should not really matter if an aircraft was well maintained,#nt[13] and #nh[Nigerian] investigators have since said much the same.#nt[15]

The final report was finished before the end of 2002, and it closed with eight recommendations. #nh[Several] asked the regulator to do things it was already supposed to be doing. It should hire people who understood aircraft maintenance and audit the airlines regularly. And it should refuse to register an aircraft without a proper flight recorder.#nt[2]

For the age limit there is at least a fair defence. A regulator with too few qualified inspectors can read a date of manufacture. That defence holds only if somebody reads it. On 12 June 2003, thirteen months after the minister spoke, a DC\-9 built in 1973 was entered on the #nh[Nigerian] register. It was about 30 years old,#nt[16] and it belonged to #nh[Sosoliso] #nh[Airlines].

#chapter([8], [The Year of Weeping])

#flushp[#lead[THE PILOT WHOM THE] captain asked about the weather had just flown in to #nh[Lagos] from Port #nh[Harcourt], and he warned him of a line of storms near #nh[Benin], and the captain said he had met the same weather on his way down from #nh[Abuja]. It was the evening of #nh[Saturday] 22 #nh[October] 2005.#nt[1]]

He was #nh[Lambert] #nh[Imasuen] of #nh[Bellview] #nh[Airlines],#nt[2] and his aircraft was a #nh[Boeing] 737 built in 1981. It had been to #nh[Abidjan] that day and come back through #nh[Accra], and had one leg left, to #nh[Abuja]. On the way home its crew had noticed low pressure in the reserve that feeds the brakes. #nh[Engineers] in #nh[Lagos] traced it to a faulty part, consulted the list of defects with which an aircraft may legally fly, and released it as flight 210, with 117 people on board.#nt[1]

Just before 8.30 the pilot asked for a left turn after takeoff. A minute later he changed his mind. “And correction, #nh[Bellview] 210, please we will take a right turn out,” he said. “We just had a sweep around the weather and right turn out will be okay for us.” The tower controller saw the aircraft turn right into the dark, and it sounded and looked normal to him. At 8.32 the pilot called the approach controller. “#nh[Approach], #nh[Bellview] 210 is with you on a right turn coming out of 1600,” he said, meaning 1,600 feet. He was told to call again at 13,000, and he acknowledged.#nt[1]

#photo("../figures/photos/bellview-lagos.jpg", [A Boeing 737 of Bellview Airlines, 5N\-BFM, below the control tower at Lagos. The aircraft lost at Lisa, 5N\-BFN, was of the same model.], [oneVillage Initiative. Creative Commons BY\-SA 2.0.], 4.45in)

That was the last known transmission. The controller tried to raise him again after about ten minutes, and got no answer.#nt[1]

#section[The search]

#flushp[The controller could not look for the aircraft on a screen, and there are three accounts of why. The official report states in a single line that the radar at #nh[Lagos] was switched off “for routine weekend maintenance”.#nt[1] An aviation consultant who had sat on a ministerial safety committee, John #nh[Ojikutu], later told a coroner that it was working and that nobody was on duty to look at it.#nt[3] The newspaper BusinessDay has said that there were no radar controllers at weekends because there was no radar.#nt[4] The three cannot all be true, but in each of them nobody watched a screen that night.]

That night officials told the #nh[Associated] #nh[Press] that the pilots had sent a distress call and that the aircraft had vanished from the radar over the sea, some 15 miles west of #nh[Lagos]. #nh[Helicopters] went out to search the water.#nt[5] No distress call appears in the transcript printed in the report.#nt[1] The accident bureau was told of the disappearance at 9.53 in the evening, more than an hour after the last contact. #nh[Aircraft] carry an automatic beacon that should signal after a crash, but the search agency said it had picked up nothing from this one.#nt[1]

On #nh[Sunday] morning Bode #nh[Ojajuni], a spokesman for the police in #nh[Lagos], said the wreck had been found near #nh[Kishi], a town far to the north in Oyo #nh[State].#nt[5,6] #nh[Abilola] #nh[Oloko], the spokesman for that state, said more than half of the people on board had survived.#nt[6] So reporters set off for #nh[Kishi], and so did a team from the #nh[American] embassy in #nh[Abuja].#nt[7,8] At the #nh[Lagos] airport hundreds of relatives waited for news.#nt[9]

The aircraft was nowhere near #nh[Kishi]. It was in Ogun #nh[State], just 14 nautical miles north of the runway it had left, on a plantation of cocoa and kola trees at a village called Lisa.#nt[1] A farmer there, #nh[Hammed] #nh[Ijalaye], said that people had heard a very loud noise and then a very big bang, and had taken it for a bomb.#nt[10] By the account that one villager gave the investigators, people went to the place early on #nh[Sunday] and the police arrived at about nine.#nt[1] The country, however, learned the truth from a private television station, #nh[African] #nh[Independent] #nh[Television]. Its reporters found the site and broadcast it, and journalists on the road to #nh[Kishi] turned round.#nt[7] #nh[Oloko] withdrew his survivors and blamed confusion at the scene.#nt[5] Late in the afternoon the #nh[American] embassy cabled #nh[Washington] with the correct location and called its team back.#nt[8]

On #nh[Monday] the #nh[National] #nh[Broadcasting] #nh[Commission] ordered #nh[African] #nh[Independent] #nh[Television] off the air. It objected to pictures of bodies, and to the station having said that nobody survived before the government had said so. The broadcaster was back by evening, and the information minister said that the commission had acted without his clearance.#nt[11]

#nh[There] had never been anybody to save at Lisa, where the aircraft had struck at high speed and at a steep angle, and left a crater 57 feet long, 54 feet wide and 30 feet deep. No whole body was recovered, and the report calls the accident not survivable.#nt[1] Yet for half a day officials had spoken of survivors, and had placed them in the wrong part of the country.

#photo("../figures/photos/lisa-crater.jpg", [The crater at Lisa, still smoking.], [Accident Investigation Bureau, Nigeria.], 2.50in)

#section[Three entries in a logbook]

#flushp[#nh[Neither] recorder was found.#nt[1] #nh[Early] reports said they had been,#nt[12] and the error has been repeated ever since. The investigators had wreckage, paper and one wristwatch, which had stopped at 8.40. The clock of the tape recorder in the tower could be two or three minutes out, so the times in this chapter may not agree to the minute.#nt[1]]

The paper told them a good deal, though it did not solve the case. On 29 #nh[September] a pilot had written that the controls were heavy and stiff when part of the autopilot, the system that holds an aircraft level or keeps it on its course,#nt[13] was engaged. The reply mentioned a servo motor and the word noted, and recorded no repair. On 5 #nh[October] a pilot reported that the right engine had surged on takeoff, and the space for the remedy was left blank. In a surge the front blades of an engine stall, in the way described in the last chapter, and the air inside falters or even flows backwards, often with a bang.#nt[14] On 14 #nh[October] the fuel flow gauges of both engines were out of order, and the reply to that was the single word “#nh[Noted]”. On the day before the crash a warning light came on in flight for the left thrust reverser, the device that turns the push of an engine forward to slow the aircraft after landing, and the entry says the switch was “being looked into”.#nt[1] An aircraft may fly with some defects and not with others.

By the rules this one should have stayed on the ground from 14 #nh[October] until at least one of the two gauges had been replaced. #nh[Three] days later there was a chance to do that and more. On 17 #nh[October], five days before the crash, the engineers of #nh[Bellview] gave the jet an A check, one of the short, planned inspections that are explained in #nh[Chapter] 14. The airline numbered them from one to six, and this was the fifth. The investigators wrote that it gave the time that was needed to trace the fault in the autopilot, and an opportunity to clear the other defects. The aircraft went back into service with both gauges still out of order and the autopilot unrepaired. The report calls this a missed opportunity, but it also says that the investigation had not proved that any of these defects, alone or together, had caused the accident.#nt[1]

The paper on the captain showed that he had been out of active flying for 12 years when he trained on the 737 in #nh[Florida] in #nh[August] 2004. He joined #nh[Bellview] that #nh[October] and was released to command on 9 #nh[November].#nt[1] The company rule required 500 hours on the type before command, and he had 47. Some of the hours he had claimed on the 737, in support of his licence, had been spent in a classroom in #nh[Miami].#nt[1] The simulator results he had handed to the regulator differed in many places from those the training school in #nh[Denver] gave the investigators, and the report adds that some of the exercises had not been done and that the signatures of the instructor did not match. #nh[Against] all this must be set the word of pilots who had flown with him, who said that his performance was satisfactory.#nt[1]

By the time of the crash he did have more than 1,000 hours on the type. The report added up his flying over ten months and came to 1,864 hours, where the limit was 1,000 in a year. That number does not agree with the total of the airline, which gave him 1,053 hours in his whole time with the company, and the investigators said that his true flying and rest times could not be established.#nt[1]

#nh[Villagers] spoke of an explosion in the air,#nt[10] and with that came the suspicion of a bomb. A burnt piece of the fuselage lay about 100 feet from the crater, and the bureau took the suspicion seriously enough to call in the #nh[State] #nh[Security] #nh[Service] and the #nh[American] FBI. The FBI laboratory found no trace of explosives, although it could not tell whether the fire had begun before the impact or after it. The airline told the investigators that it suspected an explosive, but the report said that it gave no evidence for this.#nt[1] In 2012 a former aviation minister, Femi Fani\-#nh[Kayode], said publicly that #nh[American] findings pointed to something beyond the airline, which he declined to name. #nh[Vanguard], the newspaper that carried his remarks, had not seen the documents he described.#nt[15]

In the end the report gave no cause, because the bureau “could not identify conclusive evidence”. It listed what might have mattered, which was the training of the captain, his workload and the defects, and said the aircraft should not have been dispatched for that flight or for earlier ones. It added that supervision by the civil aviation authority had been inadequate.#nt[1] #nh[Although] the report was numbered 2 of 2009, the public was not shown it until #nh[February] 2013.#nt[16] #nh[Bellview] rejected the findings and said that they had been shaped by politics inside the bureau.#nt[17]

The family of #nh[Captain] #nh[Imasuen] also went to court. They sued the airline and its directors for compensation that they said had never been paid, and in May 2014 the #nh[National] #nh[Industrial] #nh[Court] ruled that it could hear the case.#nt[2]

#nh[Where] the aircraft fell there is a garden of remembrance, which #nh[President] #nh[Obasanjo] opened on the first anniversary, with the names of the dead on the stones. A reporter from #nh[Weekend] #nh[Trust] went there in 2025, the year of the twentieth, and had to clear his way with a stick to read them. Some of the stones had fallen. The open ground around them was planted with rice, maize and cassava. “We don’t want it to turn into a jungle, so we are using the fertile land to farm,” said #nh[Okanlawon] #nh[Muyideen], who was one of the farmers. The ruler of the town, Oba #nh[Najeemdeen] #nh[Odugbemi], had given them leave, since a man who farms a place also keeps it clear. In the early years, he said, families had come from #nh[Benue] and from the north to pray, and some had stayed on after the anniversary. A road had been built for them. It was good for six months, or at most a year.#nt[18]

#section[Eight miles to touchdown]

#flushp[#nh[Seven] weeks after Lisa, on #nh[Saturday] 10 #nh[December] 2005, the pupils of #nh[Loyola] #nh[Jesuit] #nh[College] in #nh[Abuja] went home for #nh[Christmas]. They had sung carols the night before in a candlelit procession.#nt[19] #nh[Sixty] one of them were booked to Port #nh[Harcourt] on #nh[Sosoliso] #nh[Airlines] flight 1145.#nt[20] They waited in the airport lounge, where they bought food and talked. #nh[Kechi] #nh[Okwuchi], who was 16, spent the time with a close friend called Toke, and on the aircraft the two had seats across the aisle from each other, just behind first class.#nt[21]]

The DC\-9 that carried them, with 110 people aboard, was 32 years old. Its papers were in order, and the report found that it had been maintained on schedule and was airworthy that day.#nt[22]

A pilot can come most of the way down without seeing anything. Two radio beams rise from the airport. One keeps the aircraft in line with the runway and the other brings it down a gentle slope, usually of about three degrees, which is roughly 300 feet for every nautical mile. But for an ordinary approach the beams do not take it all the way to the ground. For each runway there is a published height at which the crew must be able to see the runway or its lights. If they cannot, they must give up the landing and climb.#nt[23]

The height is fixed beforehand because it is not a matter of opinion. #nh[Above] it the path for climbing away has been checked for hills, masts and buildings. #nh[Below] it nobody promises that the way is clear.#nt[23] It also spares the pilots an argument. A crew who have come so far, with passengers waiting to be home, will always be tempted to go a little lower and look again.

#fig("fig-13-approach.pdf", [A landing in poor visibility. At the published height the crew must see the runway or climb away. The drawing is general and is not to scale.], [A landing in poor visibility.], 4, pos: auto)

At 1.42 in the afternoon, by the account of the official report, from which what follows is taken, the approach controller at Port #nh[Harcourt] read the crew what he called the 12.30 weather, which was in fact the noon weather. The real 12.30 report contained an extra line that warned of a temporary thunderstorm, and the crew were never told of it. At two they asked whether it was raining at the airport. The answer was no, though there were scattered storm clouds. At 2.04, eight miles out, they reported that they were lined up on the radio beams that guide an aircraft to the runway, and heard that rain had begun to come in from the direction of their approach. At 2.05 the tower cleared them to land and warned that the surface was slightly wet. It gave no wind, and they did not ask.#nt[22]

#nh[Between] two and 2.08 the wind swung right round, and an aircraft that should have been helped by a headwind now had the wind behind it, in rain, with visibility falling. A guard at a radio station near the end of the runway said it had become dark and that the approach lights were not on. As the aircraft passed over him, unsteady, he heard the engines rise.#nt[22]

At 307 feet above sea level the crew had to see the runway or climb away. The recorder shows the aircraft going through 307 feet and levelling off at about 204, which is 117 feet above the ground, where it stayed for some 14 seconds. The captain had probably handed the flying to the first officer, who had 920 hours in all, and worked the radio himself. #nh[Sixteen] seconds before impact he called for a climb, with wheels and flaps up. By then it was too late, and the climb was not done in the right order. The aircraft sank.#nt[22] #nh[People] began to scream. #nh[Okwuchi] reached across the aisle, took the hand of her friend and said that they “should pray”. But before they could, she recalled, there was a loud screeching sound, and then the impact.#nt[21]

#section[The culvert]

#flushp[The DC\-9 came down at 2.08 on the grass 70 metres to the left of the runway. #nh[Sixty] metres further on, the tail struck a concrete drain that stood exposed in the ground. One engine tore off and lodged there. The aircraft broke apart along a trail more than a kilometre long, and burned along most of it. The report said the drain was badly placed and a real danger to anything landing there, and listed it as a contributory factor.#nt[22]]

#photo("../figures/photos/dc9-1997.jpg", [The DC\-9 that crashed at Port Harcourt, eight years earlier. It was then YU\-AJH of the Yugoslav airline JAT, and is seen here at Zurich on 28 September 1997.], [Aero Icarus. Creative Commons BY\-SA 2.0.], 4.45in)

#nh[Families] who had come to collect their children saw it happen. “We watched it happen. It was terrible. We just watched our children burning without being able to help,” said #nh[Ngozi] #nh[Ugochukwu], whose son was 13.#nt[24]

#nh[Bodies] lay on the grass outside one hospital, and relatives walked past them with companions holding them up. One mother, #nh[Valentina] #nh[Chigbo], found what she believed was the body of her only child, #nh[Chinenye], a girl of sixteen. By #nh[Monday] another family had claimed the same body, and I have not been able to find out how it was settled.#nt[25]

#nh[Rescuers] brought out seven people alive and 103 bodies, and five of the seven died in hospital.#nt[22] Of the 108 dead, sixty were from #nh[Loyola] #nh[Jesuit] #nh[College], among them all three children of #nh[Daniel] #nh[Ilabor], a boy and two girls.#nt[25,20] In the first days the newspapers printed other figures for the pupils, from 50 to 71,#nt[24] and some of them still circulate.

The airport had lost power that day, and about the lights the report left little doubt. #nh[Officials] of the airports authority said the fault had been repaired an hour before the crash, but controllers and firemen both said the runway lights were off. That was normal at Port #nh[Harcourt], where they were kept off by day to save the cost of the generators, unless a pilot asked for them or a controller saw the weather turn worse. No notice had been issued to warn pilots of the practice, and in the failing light they stayed off.#nt[22]

The evidence on the fire service conflicts. The report says it reached the scene in about one minute, which it calls reasonable. The international standard asks for no more than three. The report says the crews were then hampered by strong wind, by the spread of the fire and by “inadequate resources”. The airport had no proper ambulance, no rapid intervention vehicle and too few trained people, and its emergency plan had not been tested for a very long time.#nt[22,26] The #nh[American] consulate in #nh[Lagos] gave a different account. It cabled #nh[Washington] the next day that of four fire trucks at the airport “only one functioned and that vehicle lacked water”.#nt[27]

I have found nothing that reconciles the two. At a gathering of families and students the president of the college, #nh[Father] #nh[Peter] #nh[Schineller], heard classmates of the dead say “No water, no water!” He wrote that doctors said many of the children had not been badly burned, and that they had suffocated.#nt[19]

#nh[Whether] more could have lived is a question the report does not really answer. It says that survival was “reduced to the barest minimum” by the breaking up of the aircraft.#nt[22] #nh[Seven] people did come out of it alive, which seems to me reason enough to have asked harder.

As for the cause, the official finding was the decision of the crew to continue below the minimum height without sight of the runway. The contributing factors were the late and mishandled climb, the weather and the drain. The report added that the unlit runway may have made it harder to see, and it found no evidence in the training papers of #nh[Sosoliso] that recognising or escaping a sudden change of wind near the ground was part of its simulator training.#nt[22]

#section[The mothers]

#flushp[On #nh[Tuesday] 13 #nh[December] #nh[President] #nh[Olusegun] #nh[Obasanjo] grounded #nh[Sosoliso] and a second airline, #nh[Chanchangi], and ordered every aircraft in the country checked. On live television #nh[Fidelis] #nh[Onyeyiri], the head of the civil aviation authority, began to list his duties. The president told him, “If you have nothing to say go and sit down”.#nt[24]]

On the #nh[Friday] about 200 women dressed in black gathered in #nh[Lagos] to carry a letter to the government. They had written to the police beforehand to ask for protection. #nh[Instead] the police blocked the road, fired teargas and arrested 17 of them, among them Bola #nh[Belgore], who said they had come in solidarity with the mothers of the dead. The police first denied using gas, and then the inspector general, #nh[Sunday] #nh[Ehindero], apologised for it, although he maintained that the rally had been illegal.#nt[28]

A few weeks later 557 pupils returned to #nh[Loyola] #nh[Jesuit] #nh[College], which had held 617.#nt[19] The bereaved parents formed a group, which they called the 1012 #nh[Parents] after the date,#nt[29] and went to court, against the airline and against the federal government. #nh[Isaac] #nh[Okemini], who had lost a daughter and led a committee of the parents, told the columnist Donu #nh[Kogbara] ten years later how that had gone. “#nh[Judges] kept adjourning our case at the request of government,” he said. In the end they gave up on the state and settled with the airline, which he said was not properly insured. “We only got \$35,000 each,” he said.#nt[30]

The #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] said in #nh[December] 2010 that the airline had sold its aircraft and that 2.1 million dollars would be shared out.#nt[31] But in 2012 #nh[Professor] #nh[Charles] #nh[Ofoegbu], who had lost his wife, #nh[Beatrice], said he had received nothing at all.#nt[32] Six and a half years on, he added, there was still no report to explain the crash.#nt[32] In fact one had been signed on 20 July 2006, seven months after the accident.#nt[22] The bureau told the #nh[National] #nh[Assembly] in that same summer of 2012 that it had been released in 2006.#nt[33] Yet #nh[Ofoegbu], a bereaved professor who had written to ministers and met the attorney general had never been told.

At the request of the families there, the state of #nh[Rivers] gave land and money for a second #nh[Jesuit] school at Port #nh[Harcourt] in memory of the children, and it took its first pupils in #nh[October] 2013.#nt[20] Some of the parents went on paying school fees, for children in need, in place of the ones they had lost.#nt[34]

#section[The bed at the end of the road]

#flushp[One of the seven people brought out alive was a doctor, #nh[Priscillia] #nh[Alaigba]. On the #nh[Monday] she lay in intensive care at the #nh[University] of Port #nh[Harcourt] #nh[Teaching] #nh[Hospital]. “If she survives the next two weeks I think the battle has been won,” the head of the hospital, #nh[Uriah] #nh[Etawo], told the #nh[Associated] #nh[Press].#nt[25] She is not among the two who lived.#nt[35]]

#nh[Okwuchi] was first treated in a clinic run by the oil company #nh[Shell], and then flown to #nh[Johannesburg], where she spent seven months in hospital.#nt[36,37] In 2007 her family moved to #nh[Texas], to be near #nh[Shriners] #nh[Hospitals] for #nh[Children] in #nh[Galveston], a charity hospital for burned children.#nt[37] When #nh[Daily] #nh[Trust] asked how they had paid, she said that they had not paid for any of it, “because we have been blessed through the sheer generosity of others”.#nt[36]

It took an oil company, a #nh[South] #nh[African] hospital and an #nh[American] charity to save her. A review of burn care published in 2010 by two #nh[Nigerian] surgeons, A. O. #nh[Oladele] and J. K. #nh[Olabanji], suggests why. #nh[Until] recently, it said, many #nh[Nigerian] hospitals had no dedicated burn unit, and most patients had to pay for their own care.#nt[38]

#section[The hand across the aisle]

#flushp[#nh[Kechi] #nh[Okwuchi] woke in #nh[Milpark] #nh[Hospital] in #nh[South] #nh[Africa] about five weeks after the crash.#nt[21,39,40] For months she believed that her friends were alive. At first she dreamed that they walked with her around the school at her own slow pace and then waved goodbye. In the fourth month her family told her that no other pupil had lived.#nt[41]]

In 2019 she put the number of her operations at about 125 or 130. The only other survivor was a woman named #nh[Bunmi] #nh[Amusan]. #nh[Okwuchi] said that she had not been burned,#nt[39] although the #nh[Associated] #nh[Press] reported at the time that the other survivors had burns.#nt[25] She remembered everything, and #nh[Okwuchi] thought her the more heavily burdened of the two.#nt[39] She finished school, took a degree with first class honours in #nh[Texas], and in 2017 sang her way to the final of the #nh[American] television contest “#nh[America’s] Got #nh[Talent]”.#nt[42]

She calls the pupils who died the 60 #nh[Angels]. #nh[Asked] in 2018 why she had worked so hard, she spoke of the people they had left behind. “I needed to show them that this life that had been saved that day had not been saved in vain,” she said.#nt[41]

On the twentieth anniversary, in #nh[December] 2025, she spoke again about the last moments on the aircraft and about Toke, the friend whose hand she had held. “I was thinking that this was the end for real,” she said.#nt[42]

#chapter([9], [The Last Flight of the Sultan])

#flushp[At 11.21 on the morning of #nh[Sunday] 29 #nh[October] 2006 the pilots of ADC #nh[Airlines] flight 053 were given permission to roll towards runway 22 at #nh[Abuja]. They asked the control tower for the wind, and the answer was a light one, eight knots and variable. A little later the tower gave it as fifteen knots from the southwest. Then it warned of gusts, first of 35 knots, then of 28, within the space of one minute.#nt[1]]

The passengers for #nh[Sokoto] had boarded in the dry, but after that it began to rain hard enough that the crew shut the doors with ground staff still inside. When the rain eased, the doors were opened again to let the workers off, and the crew asked to start the engines.#nt[1] #nh[There] were 105 people on board, a hundred passengers and five crew.#nt[1]

At 11.25 the aircraft stood at the holding point, the painted line short of the runway. The tower gave the wind once more as fifteen knots. A second crew, on #nh[Virgin] #nh[Nigeria] flight 042, heard the same frequency and saw the same sky. #nh[Their] captain spoke up. “It looks like 35 kts to me,” he said, and he added that he would wait for the weather to improve. He waited.#nt[1]

#nh[Inside] the ADC cockpit the captain told his first officer that they should be ready for windshear. Then the crew asked for clearance to take off, and the tower gave it.#nt[1]

#section[What the captain had named]

#flushp[#nh[Windshear] is a wind that changes speed or direction over a very short distance. The most violent kind comes from under a storm, where a column of air falls to the ground and spreads out in every direction. #nh[Pilots] call it a microburst. An aircraft that takes off into it meets the wind from ahead first. The speed rises and all seems well. Then it is in the falling air, and then the same wind is behind it. #nh[Speed] drops away and lift goes with it, at the one moment when there is no height to trade for either.#nt[2,3]]

#fig("fig-05-microburst.pdf", [A general diagram of the windshear trap. Speed rises first, then collapses. The official report on flight 053 records a headwind that shifted to a tailwind just after liftoff.], [A general diagram of the windshear trap.], 5, pos: auto)

A pilot who is sinking wants to raise the nose, and up to a point that works. The wing meets the air at a steeper angle and makes more lift. But every wing has a limit. On most aircraft it comes when the angle between the wing and the oncoming air is somewhere from 16 to 20 degrees. Past it the wing stalls, as the wing of ADC 086 had done in its steep turn above the lagoon. The cure is to lower the nose, which is the last thing a frightened person wants to do with the ground so close.#nt[4]

#fig("fig-12-stall.pdf", [A wing below its limit and a wing past it. The limit depends on the angle at which the wing meets the air and not on the engines.], [A wing below its limit and a wing past it.], 6, pos: auto)

So the crew of a jet in windshear have a narrow path to fly. The nose must be high enough to climb and not so high that the wing gives up. #nh[Nobody] works that out for the first time in the few seconds available, so it has to have been practised.

#section[Seventy six seconds]

#flushp[The aircraft left the ground at 11.29. The recorders were later read in #nh[Washington], and they give what follows almost second by second.#nt[1]]

As the rain grew heavy during the takeoff run, the first sign of trouble came two seconds after the first officer called 80 knots. The captain should have answered with the word “checked”, and said “AH” instead. They lifted off a little below the proper speed. The first officer called the safe climbing speed, and two seconds after that call the windshear alarm sounded.#nt[1]

The speed had reached 162 knots and now began to fall quickly. The nose was pushed down, and the speed came back, but the climb was lost. Four seconds later the control column was pulled the other way. The nose rose to between 30 and 35 degrees above the horizon, about twice the 15 degrees that the recovery calls for. The wing met the air at too steep an angle and stopped producing enough lift. The first officer called for the captain to pull up. The air entering the engines was so disturbed that both of them faltered for a moment. A synthetic voice in the cockpit said “terrain, terrain” and “pull up”.#nt[1] The aircraft stalled, rolled more than 90 degrees to the left and fell into a farm.

From start to finish the flight had lasted 76 seconds.#nt[1]

The tower tried three times to hand the flight to the next controller and heard nothing. It asked the other aircraft on the ground to call, and it asked Kano and #nh[Lagos] to call. It could not look for the flight on a screen, because the radar at #nh[Abuja] was off the air for maintenance.#nt[1] At 11.38, eight minutes after impact, word came from a village called #nh[Tungar] #nh[Madaki]. #nh[Somebody] had walked in to say that a plane had come down there.#nt[1]

Ten firefighters set out. When their vehicle stuck on the way they went on with extinguishers carried by hand, twenty of them, and by 11.53 they had put out some of the fire.#nt[1]

#section[The tail]

#flushp[#nh[Ninety] six people died. Of the nine who lived, eight were passengers and one was a member of the cabin crew who had been seated at the back. #nh[Around] their seats, the report says, and almost nowhere else, the body of the aircraft had kept its shape.#nt[1]]

#photo("../figures/photos/abuja-tail.jpg", [The field near Abuja where flight 053 came down. The tail, with the letters ADC on it, is still upright at the back.], [Accident Investigation Bureau, Nigeria.], 2.50in)

#nh[Esther] #nh[Jeyibo] was 24, a ticketing clerk for ADC who was in #nh[Sokoto] for her year of national service. She had been put in the last rows because the flight out of #nh[Lagos] was full. At #nh[Abuja] another young woman on national service came aboard, also called #nh[Esther], and #nh[Jeyibo] called her over to the empty seat beside her. In 2021 she described what she saw from there. The front rows dropped below her, and she shouted a prayer and blacked out. When she came round it was dark and silent and a bag had fallen across her back. The two of them walked out of the only part of the cabin that was still whole. Then, in shock, she climbed back in to look for her handbag, found it, and telephoned her father. “#nh[Daddy], #nh[Daddy], the plane has crashed!” she told him.#nt[5]

The other #nh[Esther] has told it too, and not in quite the same way. She was #nh[Esther] #nh[Amoda] then, aged 21, and is #nh[Esther] #nh[Longe] now. In #nh[October] 2026, on the twentieth anniversary, she said that she never lost consciousness. She looked in front of her for the inside of an aircraft and saw grass. As she remembers it, #nh[Jeyibo] screamed for help beside her, and it was she who helped #nh[Jeyibo] out. #nh[Another] passenger, a woman whom she did not name and whose hands and legs were badly broken, was caught by her wrapper in the seat belt. #nh[Longe] freed her. “At least you’re alive,” she told her. “They can fix your body.” On the #nh[Wednesday] she had to fly home to #nh[Lagos], and she cried at the back of the aircraft all the way.#nt[6] She went on to take a doctorate in marketing.

For ten years, she told #nh[Vanguard], she did not want to be known for the crash. “I ran and hid.”#nt[7]

#nh[Aisha] #nh[Ilyasu] #nh[Kaoje], one of three sisters who also survived, was a student at university and the daughter of a state governor. She told the BBC from her hospital bed that they had held on to one another and prayed with their seatbelts still fastened, and that farmers had run to the wreck and dragged them clear.#nt[8]

The survivors and the official account do not agree about the fire. #nh[Peter] #nh[Onuka], who was also in the tail, has said that many people in the wreck were alive, that about an hour passed before help came from the airport, and that the explosion that killed them came late.#nt[9] The official times are much shorter, and the report says that the victims died of their injuries and of burns suffered after the impact.#nt[1] It also says something that supports the survivor more than the state. A working radar, the investigators wrote, could have found the site sooner “and probably save more lives”.#nt[1]

#section[The passenger]

#flushp[#nh[Among] the dead was the #nh[Sultan] of #nh[Sokoto], #nh[Muhammadu] #nh[Maccido], the spiritual leader of a community put at about 70 million #nh[Muslims], and the nineteenth holder of a throne founded in the nineteenth century by #nh[Uthman] dan #nh[Fodio].#nt[10,11] His family says he had gone to #nh[Abuja] for a presidential forum on education.#nt[11] His son #nh[Badamasi], a senator, died with him, and so did a grandson.#nt[11] #nh[Garba] #nh[Mohammed], the deputy governor of #nh[Sokoto] #nh[State], was killed, and so were #nh[Sanusi] #nh[Junaidu], the state commissioner for education, and a second senator, Sule Yari #nh[Gandi].#nt[12,13,14] So was #nh[Abdulrahman] #nh[Shagari], a son of the former president #nh[Shehu] #nh[Shagari].#nt[5,15] The #nh[Sultan] was buried in #nh[Sokoto] within hours. #nh[President] #nh[Olusegun] #nh[Obasanjo] went there the next day. “The sultan was a man of peace who lived and died for peace,” he said. #nh[Shops] were shut across the city, and the motorcycle taxis stood parked.#nt[16]]

In #nh[Abuja], where the government had already reached its conclusion, the aviation minister, #nh[Babalola] #nh[Borishade], told reporters on the #nh[Monday] that the pilot “refused to take advantage of the weather advice and the opinion of the (control) tower to exercise patience and allow the weather to clear for a safe takeoff.” He blamed “the discretionary power of the air crew to override advice from the tower” for past accidents as well, and said the regulator would be told to curb it.#nt[17]

The pilots union said it was too early to judge,#nt[15] and when the report came, it was more exact than the minister. The tower had passed on the wind, again and again, and had warned of gusts. The history of the flight records no instruction to wait. As long as the weather was within limits, the investigators wrote, the decision to go “rested with the captain”. It also wrote that the gusts would have required the crew to delay, as a matter of good airmanship.#nt[1] On #nh[Thursday], four days after the crash, the minister was moved, and exchanged jobs with the minister of culture, Femi Fani\-#nh[Kayode].#nt[15]

#section[The empty page]

#flushp[The #nh[Accident] #nh[Investigation] #nh[Bureau] gave the cause as the decision of the pilot to take off in weather he knew to be bad, and his failure to carry out the proper recovery when the wind turned. It listed two contributory factors, which were the training and procedures of the airline and poor coordination between the two pilots.#nt[1] The storm itself had grown from nothing in little more than an hour, to a height above 45,000 feet.#nt[1]]

#nh[Boeing] took the recorded data and flew it again in a simulator. It thought that the aircraft might have been able to get through if the standard recovery had been flown.#nt[1] It was an engineering simulation, with the controls set to follow the recovery, and no pilot had to recognise the wind. The report then turns to what the crew had been taught.

The training device in #nh[Brussels] on which both men had practised could not reproduce windshear. The #nh[Nigerian] regulator had approved it anyway. The simulator training of the first officer had not included the condition or the recovery from it. The captain had been given some, on a device that did not match his aircraft, but his last two sessions, in #nh[March] and #nh[September] 2006, had included none. One instructor had trained the captain for command and had then examined him too, in the simulator and in the aircraft, and the regulator knew it. In the file of the first officer the recorded flying hours went down instead of up on several occasions, and the licensing office had let it pass.#nt[1]

Then the investigators opened the operations manual of the airline. #nh[Section] 8.3.8 was headed “adverse and potentially hazardous atmospheric conditions”. It was the page that should have told a captain what to do in front of a storm. It was blank. The regulator had approved the manual with the page blank.#nt[1]

#chapter([10], [Dana 992 and the Fragile Peace])

#flushp[#lead[SOMETHING WAS WRONG WITH] the throttle for the left engine, and the two pilots of Dana Air flight 992 had begun to talk about it. They were seventeen minutes out of #nh[Abuja] on the afternoon of #nh[Sunday] 3 June 2012. The captain did not treat it as a reason to stop. They just wanted to get the aircraft home, he said.#nt[1]]

He was #nh[Peter] #nh[Waxtan], an #nh[American] aged 55 with more than 18,000 hours in the air.#nt[1,2] He had joined the airline eleven weeks earlier and had flown as a captain in #nh[Nigeria] for one month. His first officer, whose name the report does not give, was an #nh[Indian] aged 34 with 1,143 hours, whose first jet job was with Dana Air. The report would later fault the way the airline had hired and trained its captain, and the way the regulator had licensed him.#nt[1]

The aircraft was an MD\-83 built in 1990, a jet with both engines at the tail.#nt[3] #nh[There] were 153 people on board. It was the fourth flight of the day, the second return trip between #nh[Lagos] and #nh[Abuja].#nt[1]

#nh[Something] had already seemed odd on the ground, where the captain had ordered that the rear passenger door was not to be used, and nobody learned why. #nh[Twice] the staff in #nh[Abuja] asked for permission to board the passengers, and twice they were refused, once by each pilot, because the crew had begun a meeting whose subject was never established.#nt[1]

#section[Twenty seven minutes]

#flushp[One of the engineers of the airline, whom the report does not name, was in the cabin, and the first officer asked if he should call him forward to look at the problem. The captain said no. They could work it out themselves.#nt[1]]

When an engine fails, the rules say, an aircraft is to land at the nearest suitable airport, and the pilots are to take out the checklist written for the purpose. The recording holds no sign that any checklist was opened during the whole flight. #nh[Behind] them was #nh[Abuja], and below them, one after another, passed #nh[Ilorin], #nh[Akure] and #nh[Ibadan]. They flew on towards #nh[Lagos].#nt[1]

At 15.31 they agreed that the left throttle was dead, and the captain took the controls. The right engine still answered. They told nobody on the ground. The captain said that a declared emergency would bring the regulator down on them. At 15.35 he spoke of the regulator, the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], and of being “investigated by the NCAA”.#nt[1] #nh[Investigators] later wrote of an “unexplained fear” of the regulator, and said that it had made everything that followed worse.#nt[1]

The first officer suggested that they stay high for as long as possible, since height is what a pilot can spend if the engines stop. The captain overruled him and went down.#nt[1]

They lowered the wheels and part of the flaps, which slow an aircraft and need power to carry. At 15.41 the first officer asked if both engines were coming up. “#nh[Negative],” the captain said. The second engine had stopped responding too. The first officer asked if he should declare an emergency, and this time the answer was yes.#nt[1]

“#nh[Mayday] mayday mayday,” he called at 15.42 and ten seconds. “Dual engine failure.” By the reckoning of the report, twenty seven minutes had passed since the left engine first lost power. The controller asked how he read him. The first officer said that he read him well, repeated the message and asked for a direct approach. The controller told him that he was ten miles from landing and should change to the frequency of the tower. The call to the tower was never made, and the investigators thought that the controller should have kept him and guided him in.#nt[1]

The first officer told the cabin to prepare for landing. The captain saw the runway. The speed had begun to drop. He had the flaps and the wheels pulled up again, and said that he did not want to stall. Then he said, “we just lost everything, we lost an engine. I lost both engines.”#nt[1] He asked for relight, for ignition, for anything. The recording ends a little more than two minutes after the distress call. The aircraft came down at Iju #nh[Ishaga], just under six miles north of the airport and almost exactly in line with the runway.#nt[1]

#section[Iju Ishaga]

#flushp[It hit an unfinished building, a mango tree, a coconut tree and three more buildings. One was a printing press stacked with paper. #nh[There] were still about 18,000 pounds of fuel in the tanks. All 153 people on board died, and the report confirmed six deaths on the ground.#nt[1]]

#photo("../figures/photos/dana-tail.jpg", [A crane lifts the tail of Dana flight 992 from the ruins at Iju Ishaga.], [Accident Investigation Bureau, Nigeria.], 2.50in)

#nh[Maria] #nh[Okwulehie] was the principal of the #nh[Federal] #nh[Government] #nh[Girls] #nh[College] at #nh[Bwari], outside #nh[Abuja]. Her husband, Paul #nh[Okwulehie], would become the chairman of the families and spend the next years asking the state for an explanation.#nt[4,5] #nh[Maimuna] #nh[Anyene], who had just gone back from maternity leave to her job in #nh[Connecticut], was on her way with her husband and their four children, the youngest a few months old, to the wedding of her brother. #nh[Josephine] and #nh[Jennifer] #nh[Onita], sisters from #nh[Texas] aged 23 and 28, had just been to a wedding in #nh[Abuja]. A cousin who had grown up with #nh[Jennifer], an engineer, used to tell his friends that he knew a rocket scientist.#nt[2] On the ground, seven families lost their homes, among them that of #nh[Daniel] #nh[Omowunmi], a pastor whose house and furniture factory were destroyed.

Four months later he still lived in his church, and the airline said that claims had yet to be processed.#nt[6]

Some of those on board did not die in the impact. The pathologists suspected carbon monoxide in 27 of the deaths, which would mean that those people had been alive and breathing in the fire. #nh[Laboratory] results showed it in nine.#nt[1] #nh[Oyetade] #nh[Komolafe], the magistrate who sat as coroner, later spoke of twelve.#nt[7] The rescuers came promptly, by the official account, but the fire service then ran out of water. A bad road and a vast crowd kept the engines from refilling, and the recovery of the dead was interrupted by looting.#nt[1] The same crowd also tried to help. #nh[Neighbours] pulled a little girl from a damaged house, and a resident named #nh[Ajadi] talked to a reporter from SaharaReporters as he fetched water for the fire.#nt[8]

The #nh[Lagos] #nh[State] #nh[University] #nh[Teaching] #nh[Hospital] took samples from 323 relatives, in about 160 families, and sent them with those of the dead to a specialist company in #nh[Britain]. By the end 148 people had been given a name with certainty and three bodies had not. The two pilots could not be identified at all. The pathologists counted nine names on the passenger list that they could not account for, and suggested that some people had not travelled or had travelled under other names, or that the fire had left nothing to identify.#nt[1] The list was put up on a wall for the families to read, and some were telephoned.#nt[9]

#section[The paper behind the captain]

#flushp[In the finding of the investigators, the engines lost power, first the left and then the right. The crew failed to use the checklist, to grasp how serious the problem was and to land at the nearest suitable airport. And there was poor judgment and poor airmanship.#nt[1]]

An outsider may wonder why a man with 18,000 hours should need a list. #nh[Airlines] use two kinds. One is for ordinary moments, when one pilot reads out an item and the other confirms that it is done. The other is for trouble, and it is read and followed step by step, because the right actions are too many and too rarely needed to be trusted to memory.#nt[10] The list holds what the manufacturer and other crews have learned over many years. The second pilot is there for a similar reason. When recorders were first fitted to jets, investigators found that many accidents did not come from a broken machine or from a lack of skill. The crew had failed to talk, or to notice, or to decide. So airlines began to teach captains to ask for the views of others and juniors to give theirs, and they called it crew resource management.#nt[11] On flight 992 the first officer wanted to call the engineer forward and was told no. He wanted to stay high and was overruled. When he asked about an emergency the answer was yes, but by then the second engine had stopped responding.#nt[1]

The flight data recorder had burned and could not be read, so the investigators worked from the voices alone. One of the parts they wanted to test, the fuel manifold of the right engine, which is the pipework that shares out the fuel among the burners,#nt[12] was never supplied. One page of the report says that the airline did not provide it, and another says that the firm which took the engines apart sent them back without it.#nt[1]

#photo("../figures/photos/dana-recorders.jpg", [The two recorders of flight 992 after the fire.], [Accident Investigation Bureau, Nigeria.], 4.45in)

#nh[Behind] the captain they found a trail of paper that should have raised questions, although the report also found that he was certified to fly the aircraft. In 2009 the #nh[American] #nh[Federal] #nh[Aviation] #nh[Administration] had suspended him over a heavy landing and the repair of some panels, neither of which had been reported or entered in the log. The reference letters he gave to Dana were unsigned, and the airline had made background checks that the report calls inadequate. In five days of training flights in #nh[April] his instructors wrote one adverse remark after another. The last remark, on 1 May, was a good one, but there was no sign that the earlier faults had been corrected before he was passed.#nt[1] So why the engines failed was never proved. Thin tubes that carry fuel to the burners were found broken, bent or pinched in both of them, but the bureau was “unable to confirm” a leak or a blockage in either.#nt[1] #nh[Another] Dana jet lost an engine at Port #nh[Harcourt] in #nh[October] 2013, sixteen months later, and #nh[Chapter] 14 follows the history of the part they had in common.

#section[What the families were told]

#flushp[#nh[Three] weeks after the crash the insurers promised 100,000 dollars for each person who had died on board.#nt[13] In May 2013 the airline said that 95 families had received an advance of 30,000 dollars and eleven the full amount, out of 125 that had filed their claims. It blamed the rest on missing papers, rival claimants and lawsuits.#nt[14] At the memorial on the first anniversary Ben #nh[Anyene], who had lost #nh[Maimuna], her husband and their four children, was asked if he was satisfied. “I have not received compensation,” he said. Then he told the reporter from #nh[Daily] #nh[Trust] not to blame the airline. “I blame the system.”#nt[15]]

#nh[Grace] #nh[Adekunle], a widow who was among the people on the ground with claims of their own, owned a house on #nh[Popoola] #nh[Street] that the crash had damaged, and for a while she was moved to a home for the displaced. #nh[There], she told The #nh[Nation] a year later, the airline gave her an umbrella. She found out that it cost 200 naira, and she had received nothing else. She had borrowed from her children to rebuild. “It is true we are alive but we are dead already,” she said. #nh[Nobody] at the office of the airline would comment to the newspaper.#nt[16]

In #nh[February] 2016 another newspaper, The #nh[Point], went back. The family of #nh[Chioma] #nh[Ogbonnaya], six people, had lost everything they owned in a building that was destroyed. “We did not remove a pin from the house,” she said. The airline had given them 200,000 naira towards somewhere to live. #nh[Daniel] #nh[Omowunmi], the pastor, said that he had been paid 30,000 dollars, and nothing after that. #nh[James] #nh[Okafor] had lost his brother, whose wife was already dead, and the two children had gone to the village to be brought up by their grandparents. The spokesman of the airline did not comment, despite several calls.#nt[17]

The courts moved more slowly than the insurers had promised. In June 2015 the #nh[Federal] High #nh[Court] in #nh[Lagos] ruled for 23 of the families that the airline ought to have paid the first 30,000 dollars within 30 days of the crash.#nt[18] In #nh[January] 2025, more than twelve years after it, the #nh[Supreme] #nh[Court] upheld an award of 250,000 dollars to Femi #nh[Anibaba], who had lost his wife, and held that the law allows damages for grief as well as for lost income.#nt[19]

Over the next years the airline was stopped and started several times. Its licence was suspended two days after the crash and restored three months later, and it flew again in #nh[January] 2013.#nt[20] It was grounded that #nh[March] and once more in #nh[October], after the engine failure at Port #nh[Harcourt].#nt[21] In July 2022 the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] suspended it because it could no longer meet its bills and conduct safe flights, and let it back four months later. On 23 #nh[April] 2024 one of its jets ran off the runway in #nh[Lagos] with 83 people on board, and although nobody was hurt the aviation minister, #nh[Festus] #nh[Keyamo], ordered a suspension the next day.#nt[22] As of late 2026 it had not flown since.#nt[23]

A memorial garden stands on the ground where the aircraft fell. In June 2015 a reporter from #nh[Encomium] magazine found the woman who lives on the other side of its wall, a widow whom her neighbours called #nh[Alhaja]. #nh[After] the crash her children had been afraid to stay, and had told her to come away with them. She refused, and lived there alone for nine months until they came home. The man who kept the garden had complained of not being paid, she said, and had stopped cutting the grass. #nh[People] told stories of ghosts and of voices at night. “That is a lie,” she said.#nt[24]

#photo("../figures/photos/iju-memorial.jpg", [The gate of the memorial garden at Iju Ishaga on 8 June 2024.], [Taoheedah. Creative Commons BY\-SA 4.0.], 4.45in)

#chapter([11], [The Soldiers])

#flushp[#lead[ONE OF THE CO\-PILOTS,] #nh[Squadron] #nh[Leader] Man\-#nh[Ugwueje], had been married for about two weeks, to a flight lieutenant in the same air force. #nh[Among] the passengers was #nh[Flying] #nh[Officer] #nh[Adeshina], commissioned nine days earlier as the best cadet of the course. #nh[Flight] #nh[Lieutenant] #nh[Akinloye] had been to see his mother on her birthday.#nt[1] On the morning of #nh[Monday] 5 #nh[October] 2026 they were aboard an ATR 42 of the #nh[Nigerian] Air #nh[Force], which had left #nh[Benin] City on a routine mission to #nh[Lagos].#nt[2]]

#nh[Among] the six civilians on board, Joy and #nh[Sunday] #nh[Micheal] were on their way to #nh[Lagos] for the visits between families that come before a wedding. #nh[Ukeme] #nh[David] had just finished a diploma in accounting and had stopped in #nh[Benin] City to see his father. #nh[Godstmine] #nh[Tarabina] was the son of a woman in uniform and was on his way home.#nt[3]

When controllers lost contact at about 9.13 the aircraft had gone into a swamp near the naval base at #nh[Igbokoda], on the coast of Ondo #nh[State].#nt[1] The aviation minister said that 32 people had been on board. The next day the air force corrected the number to 25, five crew and twenty passengers, and gave out their names.#nt[4,2] #nh[There] were no survivors. It was the worst air accident in #nh[Nigeria] since Dana Air flight 992 in June 2012.#nt[5]

#photo("../figures/photos/atr-naf931.jpg", [The ATR 42 that was lost at Igbokoda, NAF 931, at Mönchengladbach in Germany on 20 September 2024.], [Tom Kowalski. Creative Commons BY\-SA 4.0.], 4.45in)

#section[The swamp]

#flushp[At #nh[Ejigbo] in 1992 the aircraft had lain within reach of iron bars and canoes. At #nh[Igbokoda] divers brought up remains, clothing and small pieces of the aircraft, while the main part of it was thought to be far under the water. The navy sent sonar.#nt[6] Five days after the crash the sister of #nh[Sunday] #nh[Micheal] told The #nh[Punch] that she no longer asked for anything but the bodies. In #nh[Yenagoa] the family of #nh[Godstmine] #nh[Tarabina] said that nobody from the air force had been in touch with them.#nt[3] The air force later said that it had stayed in contact with the families,#nt[7] and it held a meeting with them on 28 #nh[October].#nt[8]]

On the day of the crash the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau], which investigates civil accidents, had explained why its people were not on their way. It “does not investigate military accidents unless formally invited”, the statement said, and it offered its laboratory.#nt[9] That is the law. #nh[Section] 42 of the Act that created the bureau in 2022 says that it “shall not investigate any transportation occurrences relating to any military carrier without a written request” from the armed forces.#nt[10] #nh[Other] countries draw the same line, and the international convention on civil aviation does not cover state aircraft at all.#nt[11] An army has secrets to keep. But the rule means that when soldiers die in the air, the service that owned the aircraft and gave the order to fly is also the one that decides what their families are told.

#section[The boy on the hill]

#flushp[#nh[Soldiers] had died together in the air before. In #nh[September] 2006 an aircraft full of senior officers struck a hill in #nh[Benue] #nh[State], and the first person to reach them was a child.#nt[12,13]]

On 17 #nh[September] an air force #nh[Dornier] left #nh[Abuja] with eighteen people, most of them senior army officers, bound for a retreat at #nh[Obudu]. It came down through low cloud and struck the hill.#nt[12] Ten generals were killed, eight major generals and two brigadiers, the BBC reported the next day, along with two other officers.#nt[14] The final toll was thirteen.#nt[12]

A boy of 13 named #nh[Detimbir] Chia had been at work on a farm nearby. He ran to the wreck, borrowed the mobile phone of a surviving officer and called his father, and between them they set the rescue going. Five people were brought down alive. One of them, an officer named Nuhu #nh[Angbazo], later took charge of the schooling of the boy. Chia is now a captain in the army. In #nh[April] 2026, when he married, #nh[Angbazo] stood beside him.#nt[13]

#nh[President] #nh[Olusegun] #nh[Obasanjo] had ordered an investigation.#nt[14] The #nh[Bureau] of #nh[Aircraft] #nh[Accidents] #nh[Archives] gives the cause as a descent begun too early and continued below the safe height.#nt[12] In #nh[October] 2026 a survey of the record in The #nh[Atlantic] #nh[Digest], a #nh[Nigerian] publication, said that no official cause had ever been published.#nt[15] The Sun, however, has written of an investigation report that spoke of a descent in poor weather.#nt[13]

#nh[Eighteen] months later the same hills took a second aircraft, a civil one. A small #nh[Beechcraft] of #nh[Wings] #nh[Aviation], with three crew and no passengers, was on its way down to the #nh[Obudu] airstrip on 15 #nh[March] 2008 and did not arrive. #nh[Hunters] found the wreck on 30 #nh[August], five and a half months later.#nt[16] The agencies met in #nh[Abuja] over who should have been looking, and the head of the #nh[National] #nh[Emergency] #nh[Management] #nh[Agency], #nh[Mohammed] Audu\-Bida, admitted that they had passed the buck to one another. They agreed on one rule. From #nh[January] 2009 every aircraft in #nh[Nigeria] would have to carry a modern beacon, the kind that sends out a signal when it goes down.#nt[17]

#section[Four more]

#flushp[#nh[Between] 2012 and 2023 the armed forces lost other aircraft, and four of those losses follow here. On 15 #nh[December] 2012 a Navy helicopter crashed in #nh[Bayelsa] #nh[State], and all six on board died. One was the governor of #nh[Kaduna] #nh[State], #nh[Patrick] #nh[Yakowa], and another was #nh[General] #nh[Owoye] #nh[Azazi], who as a lieutenant colonel had driven out in the dark to look for the #nh[Hercules] at #nh[Ejigbo].#nt[18,19]]

On 21 #nh[February] 2021 a King Air on its way to search for students and teachers kidnapped from a school at #nh[Kagara] reported an engine failure, turned back to #nh[Abuja] and crashed near the airport. #nh[Seven] died.#nt[20] On 21 May of the same year another King Air came down in bad weather at #nh[Kaduna] with the head of the army, #nh[Lieutenant] #nh[General] #nh[Ibrahim] #nh[Attahiru], and ten others. None survived.#nt[21] In #nh[August] 2023 a helicopter sent to bring soldiers out of an ambush in #nh[Niger] #nh[State] crashed with seven wounded men, a crew of four and the bodies of fourteen others. The military counted all eleven of the living among its losses.#nt[22] By some accounts it may have been shot down.#nt[5]

#section[Twenty seven findings]

#flushp[#nh[After] the crash that killed #nh[General] #nh[Attahiru] the armed forces did what the critics would have wished. They asked the civilian investigators, then still called the #nh[Accident] #nh[Investigation] #nh[Bureau], to help. In less than four months the bureau sent the air force an interim report with 27 findings and eight recommendations. The findings were not published.#nt[6]]

In May 2022 the head of the bureau, Akin #nh[Olateru], said that he had stopped. “We are unable to continue with the investigation to the final stage because we have not been given most information we required,” he said. He still waited for the air force to make even the first report public.#nt[23,24] When The #nh[Punch] asked in May 2023, the spokesman of the air force said, “I don’t have knowledge about the matter.”#nt[24]

For the crash at #nh[Igbokoda] the air force set up a board of twelve under one of its own officers, and gave seats on it to the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau] and to the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority]. The #nh[Senate] asked that the findings be made public.#nt[6] On 6 #nh[November] the air force announced that the cockpit voice recorder had been found, intact, with part of the flight data recorder.#nt[7] #nh[Twenty] days later, at a memorial service at the military cemetery in #nh[Abuja], #nh[President] Bola #nh[Tinubu] promised a flat to each of the 25 families, and 100 million naira to each of the nineteen whose dead had been in uniform.#nt[25] The head of the air force, Air #nh[Marshal] #nh[Sunday] #nh[Aneke], told them that the service owed them “clear and honest communication”.#nt[26]

#section[The names]

#flushp[#nh[These] are the names the air force gave out in 2021 and 2026, and the names reported from #nh[Kaduna].]

On the King Air at #nh[Abuja] on 21 #nh[February] 2021 were #nh[Flight] #nh[Lieutenant] #nh[Haruna] #nh[Gadzama], the captain, #nh[Flight] #nh[Lieutenant] #nh[Henry] Piyo, #nh[Flying] #nh[Officer] #nh[Micheal] #nh[Okpara], #nh[Warrant] #nh[Officer] #nh[Bassey] Etim, #nh[Flight] #nh[Sergeant] #nh[Olasunkanmi] #nh[Olawunmi], #nh[Sergeant] #nh[Ugochukwu] #nh[Oluka] and #nh[Aircraftman] #nh[Adewale] #nh[Johnson].#nt[20]

On the King Air at #nh[Kaduna] on 21 May 2021 were #nh[Lieutenant] #nh[General] #nh[Ibrahim] #nh[Attahiru], #nh[Brigadier] #nh[Generals] #nh[Mohammed] #nh[Idris] #nh[Abdulkadir], #nh[Olatunji] #nh[Lukman] #nh[Olayinka] and #nh[Abdulrahman] #nh[Kuliya], #nh[Majors] #nh[Lawal] #nh[Aliyu] #nh[Hayat] and Nura #nh[Hamza], and #nh[Sergeant] Umar. The crew were #nh[Flight] #nh[Lieutenants] T. O. #nh[Asaniyi] and A. A. #nh[Olufade], #nh[Sergeant] #nh[Adesina] and #nh[Aircraftman] #nh[Oyedepo].#nt[27]

On the ATR 42 at #nh[Igbokoda] on 5 #nh[October] 2026 the crew were #nh[Squadron] #nh[Leader] M. I. #nh[Aburime], the captain, #nh[Squadron] #nh[Leader] A. P. Man\-#nh[Ugwueje], #nh[Flight] #nh[Lieutenant] I. S. Bako, #nh[Warrant] #nh[Officer] A. #nh[Abubakar] and #nh[Corporal] H. C. #nh[Uguru]. The passengers in uniform were #nh[Flight] #nh[Lieutenants] T. L. #nh[Lazarus] and M. #nh[Akinloye], #nh[Flying] #nh[Officer] I. M. #nh[Adeshina], #nh[Master] #nh[Warrant] #nh[Officers] F. #nh[Onwuka] and B. A. #nh[Matini], #nh[Warrant] #nh[Officer] F. S. Nuhu, #nh[Flight] #nh[Sergeants] R. B. #nh[James] and A. I. #nh[Mohammed], #nh[Sergeants] A. E. Ani, S. I. #nh[Izibenikien], C. #nh[Alafuka] and A. N. #nh[Mbadugha], and #nh[Lance] #nh[Corporals] F. C. #nh[Ugwuba] and G. E. #nh[Eledan]. The others were #nh[Nneka] Ezeh, #nh[Godstmine] #nh[Tarabina], Joy #nh[Micheal], #nh[Sunday] #nh[Micheal], #nh[Ukeme] #nh[David] and #nh[Gideon] #nh[Omotola].#nt[2]

#chapter([], [Twelve Accidents Side by Side], kicker: [])

#flushp[#lead[ELEVEN OF THESE ACCIDENTS] have been told already, and the charter flight of #nh[Associated] #nh[Airlines], lost at #nh[Lagos] in #nh[October] 2013, comes in the next chapter. Here they are together, in the order in which they happened and with the numbers used on the map. The last column matters as much as the others, because it shows how much was never settled.]

#tbl4([#nh[Accident]], [What the finding said], [What else is on record], [What is still not known], [1\. #nh[Nigeria] #nh[Airways] VC10, #nh[Lagos], 1969#nt[1]], [The captain was probably unaware of his true height and came too low without sight of the ground.], [Fog lay on the approach, although the airfield itself was clear.#nt[2]], [Why he did not know his height. #nh[There] was no usable flight recorder.#nt[3]], [2\. #nh[Pilgrim] charter, Kano, 1973#nt[4,5,6]], [A tribunal said the flying was tantamount to recklessness.], [#nh[There] was thick dust. The nose wheel hit first. #nh[Jordan] blamed a hollow in the runway.], [What state the runway was in. The report of the tribunal is not in the public archives.], [3\. #nh[Nationair] 2120, #nh[Jeddah], 1991#nt[7,8]], [A soft tyre overloaded the one beside it. Both failed, and the fire was carried up into the wheel well.], [A wheel change was put off. The pressures on the form had been altered. #nh[There] was no fire detector in the wheel well.], [When and why the figures were changed.], [4\. Air force C\-130, #nh[Ejigbo], 1992#nt[9,10,11]], [No report has been published. #nh[Ibrahim] #nh[Babangida], the president of the day, later blamed poor maintenance and too much weight.], [#nh[Newswatch] blamed poor maintenance and bad loading, not weight. The #nh[Bureau] of #nh[Aircraft] #nh[Accidents] #nh[Archives] speaks of dirty fuel.], [The official finding itself.], [5\. ADC 086, #nh[Lagos] lagoon, 1996#nt[12]], [A controller steered the jet towards another. The captain misjudged the turn he made to avoid it.], [The other aircraft had been handed over too early. The radar was old and the controllers were too few and short of training.], [What the radar screen showed, because nothing recorded it.], [6\. EAS 4226, Kano, 2002#nt[13]], [The crew did not get airborne within the length of the runway. Dust then choked the engines.], [The usual runway was closed and this one was shorter. The wheels were left down.], [Why the pilots did not act, and what state the left engine was in. One recorder was useless and the other was never found.], [7\. #nh[Bellview] 210, Lisa, 2005#nt[14]], [No cause could be established.], [#nh[Defects] had been left open. The report raised the training and workload of the captain and weak supervision.], [The cause. #nh[Neither] recorder was found.], [8\. #nh[Sosoliso] 1145, Port #nh[Harcourt], 2005#nt[15,16]], [The crew went below the minimum height without sight of the runway.], [The climb away was late. The wind had turned, the runway lights were off, and a drain stood in the way.], [#nh[Whether] more could have lived. #nh[Accounts] of the fire service conflict.], [9\. ADC 053, #nh[Abuja], 2006#nt[17]], [The captain took off in weather he knew to be bad and did not carry out the proper recovery.], [#nh[Training] was poor and the two pilots did not work well together. The manual had a blank page.], [#nh[Whether] a properly trained crew would have got through. #nh[Boeing] thought it possible.], [10\. Dana 992, Iju #nh[Ishaga], 2012#nt[18]], [Both engines lost power. The crew used no checklist and passed nearer airports.], [The checks on the captain were inadequate. Fuel tubes in both engines were damaged.], [Why the engines lost power.], [11\. #nh[Associated] #nh[Airlines], #nh[Lagos], 2013#nt[19]], [The crew went on with a takeoff that should have been stopped. The right propeller was at fault.], [They lifted off too early. #nh[Company] culture and supervision were poor.], [What was wrong with the propeller.], [12\. Air force ATR 42, #nh[Igbokoda], 2026#nt[20,21]], [None yet.], [The voice recorder and part of the data recorder were found in #nh[November] and an air force board is at work.], [#nh[Everything], as this book closes.])

#section[What the table shows]

#flushp[The sorting that follows is mine and not that of any investigator. #nh[Twelve] accidents, picked because they were large or because they were well recorded, cannot stand for all the flying ever done in #nh[Nigeria]. But some things do stand out.]

Take first the places where they happened. Six of the twelve got into trouble during takeoff or within a few minutes of it. Four were lost on the way in to land. ADC 086 was still on its way down to #nh[Lagos], with the #nh[Triax] jet in its path. The aircraft at #nh[Igbokoda] is the only one that I cannot place.

The second thing is that the finding almost never stops at a machine. In eight of the twelve it names something that the crew did or failed to do. But in most of those eight cases the same report goes on to something behind the crew, such as a blank page in a manual, lights left off to save the cost of running a generator, or an airline whose training papers showed no practice in the escape from a sudden change of wind. Fog, dust, rain or a sudden change of wind was part of the story in at least four of the twelve. In none of those four did the finding stop at the weather.

Then there is what is missing. In five of the twelve the finding is absent, unpublished or unable to say why the machine failed.#nt[22,14,18,19,23] In at least four, a flight recorder was missing, burned or no use.#nt[3,13,14,18] The next part of this book is about the people and offices whose work it was to find out, and to act.

#part[III][The Patterns]

#chapter([12], [The Dilemma of the Regulator])

#flushp[#lead[“THERE HAS BEEN A] long decay in the system,” #nh[Harold] #nh[Demuren] told reporters in #nh[November] 2006. The #nh[Sultan] of #nh[Sokoto] had been killed the month before, in the third great crash in just over a year, and #nh[Demuren] was the head of the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority]. Some airlines, he said, could not afford proper maintenance, and the government itself was short of trained people.#nt[1]]

#nh[President] #nh[Olusegun] #nh[Obasanjo] had put him in charge in #nh[December] 2005, the month of the crash at Port #nh[Harcourt]. He was 60 then and ran a cargo airline that he had helped to found. He had gone to school in #nh[Ijebu] Ode, won a #nh[Soviet] scholarship in 1965, learned #nh[Russian] in #nh[Moscow] and taken a degree in aeronautical engineering in Kiev. The #nh[Massachusetts] #nh[Institute] of #nh[Technology] gave him a doctorate for work on turbine blades for jet engines. He had joined the aviation ministry as an airworthiness surveyor in 1976, risen to be its director of safety services, and been retired in a reorganisation in 1995.#nt[2,3]

He also had a new law, for the #nh[Civil] #nh[Aviation] Act had been adopted nineteen days before the #nh[Sultan] was killed. It took effect on 14 #nh[November] 2006, sixteen days after his death.#nt[4,5] Two of its clauses would shape the rest of his career. One divided a charge of five percent on every ticket by a fixed formula and gave the regulator 58 percent, so that it did not have to beg a minister for its income each year. The other was about his chair. A director general would serve five years, renewable once, and a president could remove him on five stated grounds, among them serious misconduct and a demonstrated inability to do the job. He “shall not be removed from office except in accordance with the provisions of this Act”.#nt[5]

#section[The grade]

#flushp[#nh[Money] was the first test. The government gave every airline until 30 #nh[April] 2007 to show that it had enough capital, 500 million naira to fly at home and up to two billion to fly beyond #nh[Africa], which was then about four million and sixteen million dollars.#nt[6] When the day came thirteen carriers had passed and seven had lost their licences. ADC and #nh[Sosoliso] were among the seven. One of the thirteen was #nh[Associated] #nh[Airlines], whose own crash comes later in this chapter. Four days later the government cleared seven other companies, several of them charter and helicopter operators.#nt[7]]

The second test would be marked by foreigners, because the #nh[American] #nh[Federal] #nh[Aviation] #nh[Administration] grades other countries on eight points, among them their laws, their inspectors, their licensing and their follow up of safety problems. What it looks at is the state and not single airlines.#nt[8] A pass is called #nh[Category] 1, and it allows the airlines of a country to apply to fly to the #nh[United] #nh[States] with their own aircraft.#nt[9]

In the autumn of 2008 #nh[Demuren] nearly lost the #nh[American] programme over a consultant. The #nh[American] agency learned that the #nh[Nigerians] had also taken advice from a #nh[Boeing] contractor on how to write their regulations. It cancelled a visit and prepared to end its help, and the ambassador, #nh[Robin] #nh[Sanders], told #nh[Demuren] that she was really disappointed. He flew to #nh[Washington], held a meeting on 5 #nh[November] and saved the programme.#nt[10]

The ambassador came to think that a great deal rested on him. In #nh[March] 2009 she reported to #nh[Washington] that he was the driver and pace setter of the reform, and then she added a warning. “If he were to get caught up in some political intrigue and be removed from office the forward movement would likely be lost.”#nt[11]

On 23 #nh[August] 2010 the #nh[American] government announced that #nh[Nigeria] had reached #nh[Category] 1. #nh[Sanders] handed over the document in #nh[Abuja] and called it “a rating well\-deserved”. Only five other #nh[African] countries held it, by the account of the authority, and a month later #nh[Demuren] was elected to preside over the assembly of the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization].#nt[12]

The record cannot prove that the reform made flying safer. #nh[Bellview], #nh[Sosoliso] and ADC had killed 321 people on board in 53 weeks, and a count that begins at the worst moment is likely to improve. #nh[Between] then and the start of June 2012, a survey of fatal accidents in The #nh[Atlantic] #nh[Digest] finds a single #nh[Nigerian] airliner lost, a small turboprop flown without passengers in 2008.#nt[13] But no airliner crash had killed more than five people in the five and a half years before Kano either, under the weaker regulator. A small airliner crashed at Yola in 1997 and killed five,#nt[14] and an ADC jet was wrecked at #nh[Calabar] in the same year with the loss of one of the 55 people aboard.#nt[15] I think that money, inspectors and a man willing to say no made a difference, but so may the closing of the weakest airlines, and I cannot separate the two.

#section[Looking for the next one]

#flushp[An inspector sees an airline on the days he visits it, and the airline sees itself every day. So the idea behind modern regulation is that the company must look for its own dangers, and the inspector must check that it is really looking. The name for this is a safety management system, a phrase that sounds like something from an office, but the thing itself is simple. Find what could hurt people before it does. #nh[Decide] how bad it could be and how likely. Do something about it, and then go back to see whether that worked.#nt[16]]

#fig("fig-14-safety-cycle.pdf", [The work of safety management. It goes round and does not finish, and it depends on people being willing to report.], [The work of safety management.], 7, pos: auto)

#nh[International] rules ask this of airlines, repair workshops, airports and air traffic services, and so do the #nh[Nigerian] regulations. One senior person in each must answer for it by name. #nh[There] must be a way for staff to report in confidence, and the company must say in writing which mistakes will not be punished.#nt[17]

The reasoning behind it owes much to the #nh[British] psychologist #nh[James] #nh[Reason]. He pictured the defences of a dangerous business as slices of cheese stood one behind another. #nh[Every] slice has holes, and most days a hole in one is covered by the next. #nh[Disaster] comes when the holes line up. Some are made on the day by the people at the controls. #nh[Others] were made long before, by managers and designers, and have been waiting. We cannot change the human condition, he wrote, “but we can change the conditions under which humans work”.#nt[18]

Most of the crashes in this book came before the present rules, and it would be unfair to mark them against a law not yet written. But one of them shows what the rules are for.

On Dana flight 992 the two pilots knew that an engine had failed and told nobody on the ground until the second had failed as well. The captain talked of an investigation by the regulator.#nt[19] If people think that they will be punished for speaking they will not speak, and the company will learn of the danger from the wreck. Nor can everything be forgiven. The usual answer is that an honest mistake should be safe to report, while recklessness should not be protected.#nt[20]

It is possible to have the system on paper and not in life. In 2021 the regulator suspended the #nh[Boeing] 737s of #nh[Azman] Air after three incidents in about six weeks, two of them with burst tyres, and sent in auditors.#nt[21] By the findings that reached the press that #nh[April], the safety department of the airline had no staff at all. An outside company read the flight recorders and sent reports of what it saw, and the reports “stop at reception”.#nt[22] The airline had at first told the regulator that the suspension was not based on fact.#nt[23] It then changed some of its senior managers and carried out the corrections it was asked for, and the ban was lifted at the start of May.#nt[24,25]

A passenger who bought a ticket the month before had no means of knowing what the auditors would find at the front desk.

#section[The night of 11 March]

#flushp[Dana flight 992 fell on #nh[Lagos] on 3 June 2012. The evening before, a #nh[Boeing] 727 freighter of #nh[Allied] Air, a #nh[Nigerian] cargo company, had landed far down a runway at #nh[Accra] in heavy rain, run off the end and hit a minibus on the road outside. All ten people in it were killed.#nt[26] On #nh[Wednesday] 19 #nh[December] #nh[Nkiruka] #nh[Onyejeocha], who chaired the aviation committee of the #nh[House] of #nh[Representatives], laid a report on the Dana crash before the #nh[House], and the #nh[House] adopted it. The director general, it said, “should be removed from office for professional negligence and incompetence.” It added that his term had expired three months before the crash and that he was still there.#nt[27,28]]

The report named a second official, the engineer who had inspected the Dana aircraft before it was brought into the country. The #nh[House] said that the engineer lacked the qualification for the job and should be dismissed. The press printed the name, and I leave it out because I have traced no reply.#nt[28] The #nh[House] wanted #nh[Demuren] and the engineer prosecuted. It said that the aircraft had turned back to its departure airport five times before the crash, only once because of a bird, and should have been grounded.#nt[29] The #nh[Senate] asked for the same dismissal the next month, and in the same resolutions it asked that the authority be left free of interference from the ministry.#nt[30]

The authority had answered the #nh[House] the day after the vote. Its spokesman said that the reasons given were “based on falsehood, fallacies and misrepresentation of facts”. It did have inspectors trained on the type, he said, and #nh[Demuren] had taken over at a time when the safety record of the country was at its lowest.#nt[31] A pressure group, the #nh[Civil] #nh[Society] #nh[Aviation] #nh[Coalition], added that the investigators had not finished their work, so the #nh[House] could not yet know why the aircraft fell. Much of its statement was in the same words as that of the authority.#nt[32]

On the night of #nh[Monday] 11 #nh[March] 2013 a statement three paragraphs long came out of the office of the #nh[Secretary] to the #nh[Government] in #nh[Abuja]. #nh[President] #nh[Goodluck] #nh[Jonathan] had approved the removal of #nh[Demuren]. The reason took one sentence, and it was the “unsatisfactory response to the numerous concerns of stakeholders in the aviation sector” by the man who was removed. The president wished him well in his future endeavours.#nt[33,34] #nh[Concerns] of stakeholders is not one of the five grounds in the Act.#nt[5] A government lawyer might have argued that it amounted to inability, but the statement did not say so, and no court is known to have been asked.

When the investigators published, four years later, they found that the aircraft had been airworthy when it left #nh[Abuja], and that the engines had lost power and the crew had mishandled it.#nt[35,36] So the theory on which the #nh[House] had demanded the head of the regulator was one that the official report did not support. But the same report did not clear his agency. It turned to the captain, an #nh[American] whom the aviation agency of his own country had suspended in 2009.#nt[37] #nh[Nigerian] rules said that a foreign licence must be verified with the state that issued it before it was accepted. The report found that the verification “had not been concluded when the captain started flying for Dana #nh[Airlines].” The licence the authority gave him bore a stamp and no signature. #nh[Asked] about it, the authority gave no satisfactory explanation.#nt[35]

So there had been a failure at the regulator, a real one, in a file that the press accounts of the #nh[House] report do not mention. The missing signature came to light when the man at the top had been gone for four years.

#section[Two cars]

#flushp[The acting head after #nh[Demuren] was #nh[Joyce] #nh[Nkemakolam], one of his directors.#nt[38,39] #nh[Within] five weeks a letter dated 15 #nh[April] 2013 was on the desk of the #nh[Minister] of #nh[Aviation], #nh[Stella] #nh[Oduah], with a request for approval to buy vehicles. She approved it, and in her own later words the instruction was “#nh[Kindly] do the needful.”#nt[40]]

The #nh[National] #nh[Assembly] had voted the authority 240 million naira for operational vehicles that year, about 1.5 million dollars. The purchase came to 54 vehicles and 643 million naira, on a loan from #nh[First] Bank. Two of them were armoured BMW saloons, at 255 million naira the pair, or about 1.6 million dollars.#nt[40,6] They were delivered on 31 #nh[August].#nt[41] In #nh[October] the story broke in the press.#nt[42]

#nh[Oduah] told a #nh[House] hearing that the vehicles were for the operations of the authority and “were never delivered to me.”#nt[40] In a later court filing she said they were meant to protect visiting inspectors from the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization] at the height of the Boko #nh[Haram] bombings.#nt[43] The #nh[House] committee found that she had gone past her approval limit of 100 million naira and that the procurement had not followed due process. She said that it had.#nt[44] On 19 #nh[December] 2013 the #nh[House] asked the president to review her position. Her office accused the lawmakers of a hidden agenda.#nt[38]

She was dropped from the cabinet on 12 #nh[February] 2014.#nt[41] In #nh[August] 2015 a #nh[Federal] High #nh[Court] judge ordered the anti corruption agencies to leave her alone over the cars until her suit against them was decided.#nt[43] That suit was dismissed in #nh[February] 2016, because nothing that she complained of had happened in #nh[Lagos],#nt[44] and a second one failed in #nh[Abuja] that #nh[October].#nt[45] No report shows that the matter of the cars ever came to trial, and no court has found that she did wrong in it. A separate case about ministry contracts did reach one. In #nh[December] 2025 she and a former aide, #nh[Gloria] #nh[Odita], were charged on five counts over about 2.4 billion naira, and both pleaded not guilty. On 26 #nh[March] 2026, after talks between the two sides, #nh[Justice] #nh[Hamza] #nh[Muazu] struck out the charges and discharged them both. Two companies linked to her pleaded guilty, by a plea that #nh[Oduah] entered on their behalf, and were wound up, and 1.98 billion naira was forfeited to the state.

#nh[Oduah] has always denied wrongdoing.#nt[46]

The #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority], which exists to keep aircraft safe, had taken on a loan to buy cars that the #nh[House] said its budget did not contain. A federal judge, #nh[Ibrahim] Buba, whose ruling is described in #nh[Chapter] 15, later said that the budget did provide for them.#nt[47] The ministry above it had approved the purchase, at a time when the authority had no confirmed head.

#section[The funeral flight]

#flushp[On 3 #nh[October] 2013, in the month the story of the cars came out, a small charter aircraft of #nh[Associated] #nh[Airlines] lined up in #nh[Lagos] with 20 people on board. On board was the body of #nh[Olusegun] #nh[Agagu], a former governor of Ondo #nh[State], on its way home for burial.#nt[48]]

A gauge for the left engine was stuck, and the crew knew it. The captain was out of date on his simulator training, and the two pilots had agreed in advance to ignore the warning about the flaps if it came. As the takeoff began a recorded voice gave that warning, and then another, that the system which protects against a failed engine was not armed. The gauge for the right propeller showed about half the proper speed. “We are not getting it,” the first officer said, and asked if they should stop. “No, let’s continue,” said the captain, who was flying.#nt[49]

The aircraft was lifted off at about 95 knots, before its decision speed. It rose to 118 feet, stalled and fell into the #nh[Joint] #nh[Users] #nh[Hydrant] #nh[Installation] beside the airport. #nh[Sixteen] people were killed and four lived. The report blamed the decision to go on and an unexplained fault in the right propeller. It also named the early liftoff, poor company culture and “inadequate regulatory oversight”.#nt[49]

#section[The chair]

#flushp[In 2016 #nh[Demuren] told a breakfast meeting in #nh[Lagos] of the #nh[Aviation] #nh[Safety] #nh[Round] #nh[Table] #nh[Initiative], a body of industry professionals, that the greatest challenge facing the regulator was political interference.#nt[50] A year later he told another meeting of the same body that a minister had tried to influence him into decisions that might have harmed safety, and that he had refused.#nt[51] He did not name the minister in either report. He had served under six of them, by the names and dates in a list published by #nh[Pulse] #nh[Nigeria].#nt[52] Each had, on average, a little over a year to learn why an airline must sometimes be kept on the ground.]

In the history of the authority, which it counts from #nh[January] 2000, the first head was sacked in May 2002, within eleven days of the crash at Kano, before any inquiry had reported. The third left in the month of Port #nh[Harcourt]. #nh[Demuren] was removed nine months after Dana, and #nh[Folayele] #nh[Akinkuotu], who took over that July, was gone by the following #nh[March], when the president dismissed the heads of nearly all the aviation agencies together.#nt[53,54,42] #nh[Muhtar] #nh[Usman], who came next, served to within a week of his five years. The changes went below the top as well. In #nh[February] 2017 the government removed all the directors of the authority at once, ten of them by the count of TheCable, including the director responsible for the airworthiness of aircraft. The spokesman of the authority said that he had no details of the reasons.#nt[53,39]

The list is short, and I do not want to read too much into it. But most of these departures came soon after a crash or a change of minister, and in none have I found a failure in the safety work given as the official reason.

A new Act, passed in 2022 while Hadi #nh[Sirika] was minister, tried to protect the chair.#nt[55] The authority “shall not, except as provided under this Act, take directives from any person or authority.” The list of causes stayed, and the president now needed the #nh[Senate] to agree as well. The words in the old law that let him suspend a director general were gone.#nt[56,5] The clause was soon tested. In #nh[December] 2023 #nh[President] Bola #nh[Tinubu] dismissed the heads of the aviation agencies. For Musa Nuhu at the regulator he used a different word. Nuhu was suspended, so that the #nh[Economic] and #nh[Financial] #nh[Crimes] #nh[Commission] could investigate his tenure, and a director named #nh[Chris] #nh[Najomo] was put in to act.#nt[57] Nuhu denied wrongdoing. In June 2024 his lawyers said that a report that he was about to be charged was false and defamatory, and no later report of a charge has been traced.#nt[58] In #nh[October] 2025 a court in #nh[Abuja] dismissed a suit he had brought against a second agency, the anti corruption commission known as the ICPC. By its account it had invited him over three official vehicles that he had kept, and he had called the invitation harassment.#nt[59] His five years were due to end on 23 #nh[February] 2025.#nt[60] On the sixth of that month the #nh[Senate] confirmed #nh[Najomo] in his place.#nt[61,62] I have found no record that it was ever asked to approve the removal of the old one.

#section[The letter]

#flushp[The other clause was tested on 24 #nh[April] 2024. The day before, a Dana Air aircraft had run off the runway at #nh[Lagos], and now the ministry wrote to the authority with a direction to suspend the airline until its safety and finances could be audited, and the authority did so.#nt[63,64] The #nh[Aviation] #nh[Safety] #nh[Round] #nh[Table] #nh[Initiative] called the letter an interference with the legal autonomy of the regulator and asked the minister to apologise.#nt[63]]

#nh[Festus] #nh[Keyamo], the minister, who is a lawyer, answered on television that he had not written to the airline, only to the authority. An audit under his predecessor had found the airline unfit, he said, and yet it had been allowed to fly again. If people died, it was the minister who would be told to resign. “As minister, my job is to supervise them and to ensure that they carry out their duties. My duty is not to regulate.”#nt[64] The audit he spoke of has not been published, and nobody who ran the authority at the time is quoted in reply.

If the minister was right about the audit, the regulator had let an unfit airline fly. If the round table was right about the law, the minister had taken a power that was not his. The power also runs the other way. One morning in June 2010, in the summer of the #nh[American] grade, a revenue task force of the authority and the airspace agency grounded Arik Air and IRS #nh[Airlines] over unpaid charges. The order was lifted at about ten, after the minister of the day, #nh[Fidelia] #nh[Njeze], stepped in.#nt[65]

#section[What has not happened since]

#flushp[As far as the surveys show, no scheduled passenger airliner has had a fatal accident in #nh[Nigeria] since flight 992, more than fourteen years ago.#nt[66] #nh[World] Bank figures, which depend on what airlines report, put the passengers carried by #nh[Nigerian] airlines from 2013 to 2023 at about 55 million, on about 687,000 flights.#nt[67,68]]

At the rate of fatal accidents that scheduled flying had in #nh[Africa] in the decade to 2007, that much flying would have brought about three.#nt[69] But flying grew safer across the continent in those years, and a count that begins just after a crash is likely to look good. The quiet is real, and I cannot say how much of it #nh[Nigeria] earned. My own guess is that a large part of the credit belongs to people who are not in the reports at all, the engineers, crews and controllers who did an ordinary day of work properly, while ministers continued to remove the people who ran the regulator.

#nh[Helicopters] are outside that record, and theirs is worse. In #nh[August] 2015 one belonging to #nh[Bristow] fell into the lagoon at #nh[Lagos] after a worn part of its controls came apart, and six of the twelve on board died.#nt[70,71] In #nh[August] 2020 a small one ran out of fuel and crashed in the #nh[Opebi] district of #nh[Lagos], where three people died.#nt[72,73] In #nh[October] 2024 one run by #nh[Eastwind] #nh[Aviation] flew into the sea on its way to an oil platform, and all eight on board died.#nt[74]

#section[Five percent]

#flushp[The authority gets nothing from the federal budget. It lives on its share of the ticket charge, which the airlines collect and pass on.#nt[75] In July 2026 a bill before the #nh[National] #nh[Assembly] proposed to cut that share, which the Act of 2022 had already trimmed to 56 percent, to 40 percent, to the benefit of the #nh[Nigerian] #nh[Airspace] #nh[Management] #nh[Agency].#nt[76] #nh[Michael] #nh[Achimugu], who speaks for the authority, told reporters in #nh[Abuja] what the money bought. It kept inspectors trained, and paid well enough to lower the risk that they could be compromised. “The NCAA needs more funding, not less.”#nt[77]]

In #nh[December] #nh[Goodwin] Ameh, an official of the same authority, explained the other half of the arrangement at a meeting in #nh[Lagos]. The airlines were in such financial trouble that many could not hand over what they owed. “NCAA is in operation because of the airlines,” he said. The authority lives on money collected by the companies it may have to ground, and they were behind with it.#nt[75]

#chapter([13], [The Airlines That Disappeared])

#flushp[#lead[ON MONDAY 10 JUNE] 2013 about 53 workers of #nh[Chanchangi] #nh[Airlines] gathered at the ticket counters of the new domestic terminal in #nh[Lagos], and from there they took their protest to the headquarters of the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority]. The News #nh[Agency] of #nh[Nigeria] called it peaceful. They said that the airline owed them 36 months of salary.#nt[1]]

By their account the trouble went back to 2010, when the company advised them to go on compulsory leave. They had written letters to the management, and the letters had changed nothing. Two directors of the authority came out to meet them, one from human resources and the other from consumer protection, who praised them for the way they had come and promised that their claims would be looked into. #nh[Babadiya] #nh[Ahmed], the station manager of the airline, said that nobody had been sacked. The leave was due to “operational issues”, and the matter would soon be resolved.#nt[1]

The company that owed them had not been a small one, nor did it have many owners, since #nh[Ahmadu] #nh[Chanchangi], who founded it in 1994, held 94 percent. It flew from May 1997, with its head office in #nh[Kaduna], and it was named the best domestic airline of the year in 1998, 1999 and 2000. A trade website wrote after it was gone that it had once controlled more than 40 percent of the domestic market.#nt[2] In #nh[March] 2007, by one count, it had 780 employees.#nt[3]

For a long time before the end it flew with a single aircraft. On 14 #nh[October] 2013, four months after the protest, #nh[Captain] #nh[Folayele] #nh[Akinkuotu], who was then the head of the regulator, ordered every scheduled airline that was down to one working aircraft to stop. #nh[Chanchangi] owned three. Two of them had gone abroad for checks, to #nh[Serbia] and to #nh[South] #nh[Africa], and had been away for months.#nt[2] The airline stopped flying and never came back. #nh[Whether] the 53 workers were ever paid I have not been able to find out.

#nh[Nigeria] #nh[Airways] had died in the hands of the government, but #nh[Chanchangi] belonged almost entirely to one man, and it ended in much the same way, with its aircraft abroad and its people unpaid. #nh[Allen] #nh[Onyema], the chairman of Air #nh[Peace], says that more than 100 #nh[Nigerian] airlines have collapsed since the market was opened to private owners.#nt[4] In 2022 #nh[Vanguard] had already counted 131.#nt[5]

#section[The first owners]

#flushp[#nh[Gabriel] #nh[Igbinedion], a #nh[Benin] businessman who had once been a police constable, said that he owed his airline to a cancelled flight. He told #nh[Daily] #nh[Trust] in 2021 that he had waited at #nh[Lagos] airport from eight in the morning until seven at night for an aircraft to #nh[Benin], and that he could have gone there and back by road in the time. The passengers had at last been let on board when an official came in and ordered everybody off, because seven other people wanted to go to Jos. #nh[Igbinedion] stood up, by his own account, and told the crowd that he would buy his own plane.#nt[6,7]]

#nh[Okada] Air, named after the town his parents came from, began to fly in 1983 with a staff of 110.#nt[6,8] He filled it with BAC 1\-11 jets, bought second hand in #nh[Britain], because he thought them strong and handsome.#nt[8,7] When young men on motorcycles began to carry passengers through the traffic faster than any taxi, people called the motorcycles okada, and the word has outlived the airline.#nt[9] On 7 May 1992, says the biography on his website, he became the first black man to buy a #nh[Boeing] 747.#nt[8] That was the summit. He told #nh[Daily] #nh[Trust] that he bought two of them, but “politics didn’t allow them to fly”. They stood on the ground for two years, he said.#nt[6] His own biography records a grand commissioning of the first one.#nt[8] I have found no answer to the complaint from anybody who was in government.

By most accounts #nh[Okada] stopped in 1997. City #nh[People], a #nh[Lagos] magazine, said many years later that birds had ruined the engines,#nt[7] but I have not found a document that says why. It had lost three passengers in 1991, when one of its jets was turned away from Kano by bad weather and ran out of fuel near #nh[Sokoto], but that was six years before the end.#nt[10] Any return was made harder in 2002, when the minister grounded every BAC 1\-11 in the country after the crash at Kano, because #nh[Okada] had been built on that type.

Kabo Air had started two years before #nh[Okada] and it lived twenty years longer. Its founder, #nh[Adamu] #nh[Dankabo] of Kano, sent its big jets to #nh[Saudi] #nh[Arabia] with pilgrims, and soon after 2000 it gave up domestic flights to live on that trade and on charters. #nh[Dankabo] died in 2002.#nt[11,12] #nh[Between] 1986 and 1992 three of its aircraft were wrecked on #nh[Nigerian] runways without a death.#nt[11] What is said to have finished it was a debt of another sort. In 2017 the federal tax office sealed its doors over more than 149 million naira in unpaid tax, about half a million dollars, and later that year it stopped.#nt[12,11,13] By then the airline had already had 6.66 billion naira from a government fund, of which more below.#nt[14]

#section[The register]

#flushp[The number of airlines had once looked like a sign of health. When the present regulator opened for business in #nh[January] 2000 there were about 150 on its books. By 2006 there were 28, and in #nh[February] 2017 eight or nine.#nt[15]]

A good part of that fall came in one stroke of the pen. In #nh[November] 2000 The #nh[Comet], a #nh[Lagos] newspaper, printed a list of 66 companies whose licences the regulator had withdrawn. #nh[Okada] was on it, three years after it had stopped. So were an airline of #nh[General] #nh[Theophilus] #nh[Danjuma], a string of transport and tour companies, and the #nh[Nigerian] #nh[Bottling] #nh[Company].#nt[16] Some of the airlines that #nh[Nigeria] is said to have lost, then, were names that few passengers can have known.

Sam #nh[Adurogboye], who spoke for the authority, offered the shorter list as proof that it was doing its work. Had it not regulated, he said in 2017, the airlines would have been “dropping from the sky.” The article listed the dead. #nh[Bellview], #nh[Sosoliso], ADC, EAS and #nh[Wings] #nh[Aviation] were among them, and each of those had lost an aircraft with people aboard. For most of the others the reasons offered were rules and money, not wreckage.#nt[15]

#section[The thirteen that passed]

#flushp[The government had tried once to find out which airlines had money. When the capital test described in the last chapter closed on 30 #nh[April] 2007, Femi Fani\-#nh[Kayode], the minister responsible for air transport, read out thirteen names in #nh[Abuja]. They were Aero #nh[Contractors], #nh[Afrijet], #nh[Allied], #nh[Associated], #nh[Bellview], #nh[Chanchangi], #nh[Dornier] #nh[Aviation], #nh[Nicon] #nh[Airways], IRS, #nh[Overland], Air #nh[Midwest], Arik and #nh[Virgin] #nh[Nigeria]. No other domestic carrier, he said, would be allowed “in the #nh[Nigerian] airspace for any reason whatsoever.”#nt[17]]

Most of the attention went to the seven that failed, but it is the thirteen who are worth a second look. #nh[Afrijet] stopped in 2009 under what #nh[Vanguard] described as management issues and bad loans.#nt[5] #nh[Virgin] #nh[Nigeria] changed its name twice and closed in 2012, as this chapter will tell. #nh[Chanchangi] and IRS went down together under the order of #nh[October] 2013.#nt[18] IRS meant to come back, but the jet it was waiting for crash landed in #nh[Niger] in May 2014 on its way home from a check. All three people aboard survived.#nt[19] Aero suspended its scheduled flights in 2016, though it later returned to the air.#nt[20,21] #nh[Capital] #nh[Airlines], one of seven more companies cleared four days after the others, lasted two and a half years. In #nh[October] 2009 it could no longer show the regulator more than one aircraft, so it suspended its flights, and in 2010 it was dissolved.#nt[22]

#nh[These] are only the closures that I could date from a press report. All of these companies had satisfied the government that they had enough capital. On a forum used by pilots, where the list was posted the same week, one member had already remarked that the sum required was “still ridiculously low in international standards.”#nt[17] To fly within #nh[Nigeria] it was 500 million naira, about four million dollars at the time.#nt[13] Ten years later, by the count of its creditors, Arik would owe five times as much as that to a single workshop in #nh[Germany].#nt[23]

#section[The rescue]

#flushp[#nh[Three] years after the test there was a rescue, when in #nh[March] 2010 the #nh[Central] Bank of #nh[Nigeria] set up a fund of 300 billion naira for power companies and airlines, and gave it to the Bank of #nh[Industry], which belongs to the state, to manage. #nh[Borrowers] would pay no more than nine percent in all.#nt[24] The loans to airlines ran for 10 to 15 years.#nt[25] An airline could not apply for itself, however. It had to find a commercial bank willing to use the fund on its behalf, and it was the bank that sent the request to the Bank of #nh[Industry].#nt[24]]

#nh[About] 120 billion naira went to ten airlines, by the count of Wole #nh[Shadare], who has reported on the industry for many years and who published the largest amounts. Air #nh[Nigeria] was put down for 35.5 billion, Aero for 20 billion, Arik for 15 billion and Kabo for 6.66 billion, while IRS and #nh[Chanchangi] had 3.4 billion each. #nh[Smaller] sums went to #nh[Overland], #nh[First] #nh[Nation], the helicopter company #nh[Caverton] and Dana Air, which had 618 million.#nt[14] #nh[Added] together, the published figures come to about 87 billion naira. That leaves about 33 billion for which I have found no name. Part of the answer may be Arik, for which AMCON, the state company that later took it over, said in 2017 that it had obtained 26 billion naira from the fund and not 15.#nt[23]

In June 2016 the #nh[Senate] asked what had become of it. #nh[Rotimi] #nh[Amaechi], the minister of transport, who also had charge of aviation, told a joint hearing of two committees that neither his ministry nor its agencies had any record of the fund.#nt[26,27] The #nh[Central] Bank had records. Some 39 billion had been recovered, and 81 billion was still owed.#nt[27] #nh[Members] of the committees alleged that within two weeks of the loans some of the money had been wired to companies in #nh[Ghana] and #nh[London], for business that had nothing to do with the rescue.#nt[26] The report of the hearing does not name those companies. In 2012 the former finance director of Air #nh[Nigeria] had alleged that dollars lent to the airline were sent to a bank in #nh[Ghana],#nt[28] but he tied that to a different loan, and the owner has denied any diversion.#nt[29]

Two days later the anger in the room had turned from the airlines to the banks. “This money didn’t get to any airline but is in coffers of the banks,” said #nh[Senator] #nh[Chukwuka] #nh[Utazi], who shared the chair.#nt[30]

What he meant was explained most plainly that #nh[September] by #nh[Chris] #nh[Ndulue], who ran Arik and spoke to the #nh[Senate] for all the operators. “The loans we took from some banks were transferred to the Bank of #nh[Industry],” he said, “and there was a reduction in the interest rate.” To that extent, he added, there had been “a little trickle down effect on the airlines.”#nt[31] An airline in debt to its bank became an airline in debt to the Bank of #nh[Industry], on softer terms and with more years to pay. The old bank had its money back. By this account the airline had a lighter bill at the end of the month, but no new cash with which to buy an engine or pay a salary. That was not true of every loan, if AMCON is right. It told the #nh[Senate] in 2017 that 21.38 billion naira from the same fund had gone to Arik in 2013 as working capital.#nt[23] #nh[Captain] #nh[Nogie] #nh[Meggison], who led the association of operators, said that the money was released to the banks “in an effort to keep them afloat for bad debts owed to banks by the airlines”.#nt[27]

The #nh[Central] Bank had never hidden this. On its own page about the fund, among five objectives, the third is to “improve the financial position of the #nh[Deposit] #nh[Money] #nh[Banks]”.#nt[24]

#nh[Others] were not ready to forgive the owners, and one of them, who would not be named, spoke to The #nh[Guardian] that #nh[August]. “If they say that the money went to the banks and not to them, did the money settle the debts they owe banks?” the person asked, and added that some borrowers had bought property abroad.#nt[27] #nh[Isaac] #nh[Balami], who led the association of pilots and engineers, said that the sector would not be in crisis if the money had gone into operations.#nt[27] In 2018 #nh[Ahmed] Kuru, then the head of the #nh[Asset] #nh[Management] #nh[Corporation] of #nh[Nigeria], a state company known as AMCON that collects the bad debts of the banks, called the fund “a big fraud” and said that “criminals came forward to access the funds.”#nt[25] He was not reported to have named them, and I have traced no conviction of any airline owner over the money.

Each account may be true of a different airline, and what would settle it is a list with every loan on it, the date, the bank, the old debt it replaced and whatever cash was left over. The Bank of #nh[Industry] and the #nh[Central] Bank ought to have that list, and I have not seen it.

#section[What became of thirty five billion]

#flushp[One loan was argued over in public by nearly everybody who had touched it. On #nh[Wednesday] 22 June 2016 #nh[Jimoh] #nh[Ibrahim] came before the senators to speak about Air #nh[Nigeria], which he had bought in 2010 and closed in 2012. He was later elected to the #nh[Senate] himself, and since #nh[April] 2026 he has represented #nh[Nigeria] at the #nh[United] #nh[Nations].#nt[32] “#nh[Government] did not give me any loan,” he said, “and I did not collect any loan from the Bank of #nh[Industry] or any other agency of government.”#nt[29] He did accept that the bank had lent to the airline. “If UBA borrowed from BoI, how does that concern Air #nh[Nigeria]?” he asked.#nt[30]]

#nh[Samuel] #nh[Adikamkwu], the chief lawyer of the #nh[United] Bank for #nh[Africa], had brought documents. In 2010, he said, Air #nh[Nigeria] had asked the bank to apply on its behalf for 41.1 billion naira, which was what it owed the bank. The sum approved was 35.5 billion, and the bank used it to refinance part of that debt.#nt[29] The airline had gained by this, he argued, because it now had 15 years to pay at a lower rate.#nt[33]

A third voice was that of John #nh[Nnorom], the former finance director of the airline, whose warning about its aircraft is told in #nh[Chapter] 15. He told the senators that the money had entered the account of the airline through the bank and “disappeared into one of the private accounts of the owner”. He also said that he had himself paid back about 228 million naira a month for nine months.#nt[29] #nh[Ibrahim] denied it. The airline had come to him with a debt of 250 million dollars, he said, and the money that revived it came from his own companies.#nt[29]

#nh[Senator] Hope #nh[Uzodinma], the chairman, then turned on the bank, which he said had written on 9 July 2010 that Air #nh[Nigeria] no longer owed it anything, although by 16 #nh[September] the same airline was asking for a loan to refinance what it owed. “#nh[Which] loan again?” he asked. #nh[Adikamkwu] answered that the letter had been written to help the owner raise loans elsewhere. “#nh[There] was no time when Air #nh[Nigeria] was not indebted to UBA,” he said.#nt[29]

ThisDay reported the next morning that the committee had cleared #nh[Ibrahim] of diversion.#nt[30] In #nh[December] 2012 the #nh[House] of #nh[Representatives] had said the opposite.#nt[34] So had the #nh[Senate] itself, which on 29 #nh[January] 2013 adopted a joint report and directed the #nh[Central] Bank to recover the 35.5 billion naira.#nt[35,36] #nh[Ibrahim] has denied any diversion.#nt[29] I have found no final report from the #nh[Senate] on the hearings of 2016, no report that the money was recovered, and no ruling by any court on where it went. It is easy to miss that the owner and the bank, who agreed on almost nothing, gave the same answer to one question. The fund, said #nh[Ibrahim], was used for “the debt in existence before we bought the airline”.#nt[29] If they are right, the largest loan in the rescue bought nothing new for the airline that was named on it.

What the airline looked like by then is known from a letter that the regulator sent it in June 2012 and that SaharaReporters published in part. Only two of its eleven aircraft were in working order, the letter said. One had been in #nh[Romania] since the previous #nh[September]. Its inspection was finished, but there was no engine for it.#nt[37] Nine days before that letter, when the regulator had first stopped the airline for checks, #nh[Ibrahim] had denied that it had been grounded at all. It had never had a crash, he told reporters, and “we will never crash.”#nt[38]

On 10 #nh[September] 2012 it closed, for what the chairman called “staff disloyalty and environmental challenges”. A newspaper put the number dismissed at more than 500. “#nh[Corporations] are like individuals, who can naturally get sick,” he said, and he said that it would stay closed for at least a year and that he hoped to revive it one day.#nt[39] #nh[According] to the workers, the news reached them through a newspaper announcement. Five of them, #nh[Livinus] #nh[Olisakwe], #nh[Roland] #nh[Ahmed], #nh[Christopher] #nh[Odunukwe], #nh[Israel] #nh[Awonga] and #nh[Dandison] Jaja, went to the #nh[National] #nh[Industrial] #nh[Court]. They said that salaries had been owed since May, and that money taken from their pay for their pensions had never been passed on.#nt[40,41]

The judgment came in #nh[January] 2016, when #nh[Justice] J. T. #nh[Agbadu] #nh[Fishim] held that the dismissal of more than 800 workers had been illegal, and ordered the company to pay about 475 million naira, 309,270 dollars in unpaid salaries, and the pension contributions, all within 30 days.#nt[40] The reports differ on whether the award was for the five or for everybody.#nt[41] I have not read the judgment, and I have found no report that the money was paid.

#section[Nine of thirty]

#flushp[#nh[There] was one more kind of rescue, in which the state took the airline itself. AMCON had been created to take bad debts off the books of the banks, and on #nh[Thursday] 9 #nh[February] 2017 it took over Arik Air, the largest airline in the country, which carried more than half of the domestic passengers.#nt[42,43]]

#nh[Three] days later its spokesman, Jude #nh[Nwauzor], described what the new managers had found. The airline had 30 aircraft and nine of them could fly. The other 21 were grounded, or in #nh[Europe] for major checks, or stuck for some other reason. No fuel dealer would sell to it except for cash. The staff, he said, had not been paid for eleven months.#nt[42] #nh[Within] days his own chief, #nh[Ahmed] Kuru, gave the #nh[Senate] a lower figure, between five and seven months.#nt[23]

Kuru took the figures to a #nh[Senate] committee. Arik owed AMCON 146 billion naira, which was about 480 million dollars. With its debts to commercial banks and others the total came to 352.5 billion naira, about 1.15 billion dollars.#nt[43,13] The 20 million dollars owed in #nh[Germany] was to #nh[Lufthansa] #nh[Technik], which maintained its aircraft.#nt[23] By his own estimate the airline earned about 7 billion naira a month.#nt[43] At that rate the debt was more than four years of every naira it took in, with nothing left over for fuel.

#nh[Those] who built the airline tell it differently, and the former management, led by its founder, #nh[Johnson] #nh[Arumemi]\-#nh[Ikhide], says that it handed over 23 aircraft, of which 19 were flying. ThisDay, in a report that takes the part of the founders, says that a document of the regulator supports the figure of 23.#nt[44] On the money #nh[Arumemi]\-#nh[Ikhide] said in 2017 that the debt to AMCON was 90 billion naira, a sum both sides had signed for, and that he did not know where the other 56 billion had come from.#nt[45] Kuru told the #nh[Senate] that the figure of 90 billion was a proposed reduction from 138 billion, and that the #nh[Central] Bank had never approved it.#nt[23] The bill in #nh[Germany], said #nh[Arumemi]\-#nh[Ikhide], was about 9.8 million dollars and not 20. It was the fall of the naira, he said, that had made foreign debts so hard to pay.#nt[45]

This quarrel has reached a criminal court, where in #nh[January] 2025 it was Kuru who was charged, together with #nh[Kamilu] #nh[Omokide], a former receiver manager of Arik, #nh[Captain] Roy #nh[Ilegbodu], the chief executive whom AMCON had installed there, #nh[Union] Bank, and a company called #nh[Super] #nh[Bravo] #nh[Limited]. #nh[There] are six counts. #nh[Union] Bank faces one of them, which alleges false statements to AMCON about the loans of the airline, and the others face counts that include conspiracy, stealing and abuse of office. All the defendants pleaded not guilty.#nt[46] The petition came from the founders and shareholders of the airline. In #nh[October] 2026 an investigator for the #nh[Economic] and #nh[Financial] #nh[Crimes] #nh[Commission] told the judge that the central debt had never been bad at all, and that Kuru had appointed the receiver alone. The defence answered with resolutions of the AMCON board, and with letters of 2016 and 2017 in which the founder of the airline had written to AMCON about settling its debt, and the judge admitted them in evidence.#nt[47] In an earlier hearing the same witness had agreed that no money had been traced to the accounts of Kuru or the chief executive.#nt[48] On 10 #nh[December] the investigator, who had said that #nh[Union] Bank never gave the airline a loan facility, agreed under cross examination that it had, though he still said that the loan was being repaid.#nt[49,50] The hearing was adjourned to #nh[March] 2027, and the court has not yet decided any of these claims. AMCON, for its part, points to a judgment of the #nh[Court] of #nh[Appeal] that upheld its right to take the airline over.#nt[51]

The trial has not ended, but whoever is right about the debt, the takeover did not bring the airline back to what it had been. On 4 #nh[February] 2026, nearly nine years after the takeover, ThisDay counted two Arik aircraft in service.#nt[44] The debt had not shrunk either. AMCON put it at about 227 billion naira at the end of 2024.#nt[52]

A year before it moved on Arik, AMCON had dissolved the board of Aero #nh[Contractors], which has flown in #nh[Nigeria] since 1959. The debt was put at about 20 billion naira by The #nh[Punch] and 32 billion by TheNiche.#nt[53,20] When Aero announced on 31 #nh[August] 2016 that its scheduled services would stop, three of its eleven aircraft were airworthy. The man in charge by then, long after the debts were made, was the same #nh[Folayele] #nh[Akinkuotu] who as regulator had stopped #nh[Chanchangi].#nt[20]

Nine of thirty, three of eleven, two of eleven. #nh[These] were airlines in collapse, counted on their worst days, and the first count comes from the corporation whose former head is now on trial. They are not a picture of every fleet. None of the three is among the airlines whose crashes are told in this book, and neither is #nh[Chanchangi]. Debt can ground an aircraft as well as endanger it.

#section[Why airlines fail]

#flushp[#nh[Scholars] have been asking the same question for years, away from the committee rooms and the courts, and what they found deserves a place beside the word of the owners and the people they owed.]

#nh[Okwudili] Ben #nh[Sidiq] and three colleagues at #nh[Nigerian] universities began with a count. They took the records of the regulator and of the #nh[Corporate] #nh[Affairs] #nh[Commission], where companies are registered, and found that 179 airlines had been registered in #nh[Nigeria] between 1950 and #nh[November] 2023 and that 95 had failed. Of those 95, 65 closed in the twenty years from 1996 to 2015. #nh[Seventy] two were gone within ten years of their start, and the middle figure, with half of the airlines on either side of it, was five years.#nt[54] #nh[Their] total is lower than the 131 of #nh[Vanguard], and no two of these lists agree, because there is no agreed rule about what counts as an airline or as a death. #nh[Sidiq] and the others put Aero among the failures, for instance, because it closed in 2022, and in the same paper they record that it was flying again by #nh[March] 2023.#nt[54]

A count cannot say why, so in 2019 K. O. #nh[Uhuegho] and three colleagues put that question to 113 people with a stake in #nh[Nigerian] aviation. #nh[First] on their list came the way that airlines are owned and managed. The state of the economy was second, and after it a lack of helpful policy, weak finances, and poor operations.#nt[55,56] I have not been able to open the study itself, and rely here on a report in ThisDay and on a later paper that #nh[Uhuegho] helped to write. A student thesis of 2022 by EbunOluwa #nh[Ojebode], of which I have read only the summary, looked at 31 dead airlines from across #nh[Africa] and came to a similar place. It blamed bad management, with fraud included, and after that the policies and the interference of governments.#nt[57]

A different answer came from the later paper, which was published in 2026 with #nh[Daniel] #nh[Okere] as its first author. Most of those questioned were pilots, engineers and cabin crew, and what they put first was the cost of running an airline, by which was meant fuel, charges, maintenance and staff. Low profit came second. The death of the owner was placed tenth out of fifteen reasons, just above accidents, and competition from too many other airlines came last.#nt[56] It is a useful list, but the form had no line on it for a board made up of relations, or for a debt to the bank, so nobody could choose either of them. The people who filled it in were also those whom the researchers could most easily reach. It shows what workers in the trade believe, and it cannot prove what killed any one airline.

One of the dead, #nh[Virgin] #nh[Nigeria], has been studied from the inside by #nh[Joseph] #nh[Amankwah]\-#nh[Amoah], Yaw #nh[Debrah] and #nh[Moses] #nh[Acquaah]. They drew on ten interviews with #nh[Virgin] managers in 2007 and 2008, while the airline was alive, and on ten more with former executives and senior staff in 2018. In their account the trouble started well before #nh[Jimoh] #nh[Ibrahim] bought it. The government of #nh[President] #nh[Olusegun] #nh[Obasanjo] had allowed the airline to run its domestic flights from the international terminal at #nh[Lagos], a favour that its rivals resented, and the government that followed held that the agreement was not valid in law and made it move. #nh[Virgin] #nh[Atlantic], which held 49 percent, then took back its name and sold its share. With them went the foreign managers and the brand that had made passengers trust the airline. The three scholars found no single cause. Many events had piled up, they wrote, and top management had made poor decisions along the way.#nt[58]

When Lucy Budd and three colleagues followed 43 low cost airlines that had started up in #nh[Europe] between 1992 and 2012, they found only ten still in business at the end, so that 77 percent had failed. What mattered, by their analysis, was the year in which an airline had started, the size and kind of its operation, and the size and make up of its fleet.#nt[59] The #nh[European] share cannot be laid beside the #nh[Nigerian] one, since the #nh[Nigerian] records cover more than seventy years and take in charter and cargo companies as well. But it is a warning against the idea that a dead airline must be the work of a bad owner or a bad government, for those 33 went under in some of the richest countries in the world.

#nh[Taken] together, as I read them, the studies say that this is a business in which a newcomer has little room for error anywhere, and that in #nh[Nigeria] the costs and the changes of policy take some of that room away and weak management takes more. What I have not found is a study that shows, for even one failed airline, how much of the loss came from the exchange rate and how much from the office of the owner.

#section[Father, mother, son]

#flushp[The regulator and the debt collector, who had dealt with the owners face to face, were blunter than the scholars, and they gave the same answer three years apart. “The #nh[Board] of #nh[Directors] are represented by father, mother, son,” #nh[Ahmed] Kuru told a travel conference in 2018, and none of them had been trained for it. The lifestyle of the owner was paid for before the pilots and the engineers were. #nh[Owners] and staff sold services to their own airline, he said, and mostly at too high a price.#nt[25] In 2021 #nh[Adurogboye] told #nh[Nairametrics] of founders who took an aircraft from its passengers and sent it abroad to fetch a newly married couple, at the expense of the company. The founder would sit as chairman, he said, “but want his wife and children to be directors”.#nt[60]]

#nh[Neither] of them put a name to any of this. Kuru spoke as a creditor of the people he described, and he is now on trial himself. The authority for which #nh[Adurogboye] spoke had licensed every one of those airlines, and the article does not say what it did about the wedding flights.

The owners look at the same graves and blame the ground, as the crews and engineers did when #nh[Okere] asked them. #nh[Allen] #nh[Onyema] is one of them, and in #nh[December] 2026 he was elected president of the association of operators. An airline earns naira, he told a conference that month, and pays in dollars for its leases, its parts, its insurance and its checks. Jet fuel had gone from 900 naira a litre to 3,300. #nh[Banks] lent at about 30 percent to a business that often made less than five. “#nh[Nigerian] airlines are not failing because #nh[Nigerians] don’t fly,” his presentation said. “They are failing because they operate in one of the harshest aviation environments in the world.”#nt[4]

But in the same speech he asked for something that would go far to meet the complaint of Kuru, which was to separate those who own an airline from those who run it.#nt[4] The two answers fit together better than the two sides allow. When the naira falls it falls on every airline in the country in the same week, and some of them live through it. I think the difference lies in whether there is anybody in the building who can tell the owner no.

#section[The aircraft at Benin]

#flushp[Late one evening in the middle of 2013 the telephones began to ring at the #nh[National] #nh[Emergency] #nh[Management] #nh[Agency] in #nh[Lagos]. An aircraft had crashed, the callers said. The alert came at about eleven, and the agency went out to look. They found scrap. In the morning people who lived along the #nh[Oshodi] to #nh[Apapa] expressway woke to see two old jets beside the road, towed that far in the dark from the yard where they had been kept. The police had been told. The road safety corps had not, and its commander in #nh[Lagos], #nh[Nseobong] #nh[Akpabio], admitted afterwards that “we thought it was a crash.” The airports authority said that it had no hand in it. The head of the airspace agency was reported as saying that the aircraft had been released to a captain for use in teaching at #nh[Badagry].#nt[61]]

The airports authority had been trying for years to clear away what the dead airlines left. It counted almost 65 abandoned aircraft across the country. #nh[Birds] nested in them, close to where the living aircraft took off, and a bird in an engine can bring one down. #nh[Owners] went to court to stop the work, and one deadline after another passed. When the breakers were finally let in, the thirteen on the main apron at #nh[Lagos] were gone within a week.#nt[61,62]

#nh[Benin] was harder, for a reason that anybody who had known #nh[Okada] could have guessed. “#nh[Benin] is where we have a little challenge,” said #nh[Yakubu] #nh[Datti], the spokesman of the authority, because #nh[Okada] still had a hangar there.#nt[61] A photograph taken in 2005 or 2010 shows seventeen of its BAC 1\-11 jets drawn up together in a corner of the airport, with a larger #nh[Boeing] beside them.#nt[63] In 2021 Wole #nh[Oyebade] of The #nh[Guardian] wrote that eleven were still there, and the #nh[Boeing].#nt[64] A trade magazine said in 2025 that it was still seventeen, and that the grass had closed over them.#nt[65] I have not been to count them.

#nh[Nobody] was killed by the closing of these airlines, but a great deal was lost in wages, pensions, and the years that people had put into learning a trade. The passengers moved to the next company, which had to deal with the same banks and pay in the same dollars. What keeps such a company safe is work that no passenger ever sees, and sometimes it comes down to a single tube.

#chapter([14], [The Economics of Keeping Aircraft Flying])

#flushp[#lead[HEAT MADE THE METAL] of the fuel tube expand, and in time it tired and cracked. The company that made the engine knew it. By #nh[October] 2003 #nh[Pratt] and #nh[Whitney], the #nh[American] maker, had counted 94 engines of one family removed early, one shut down in flight, two aircraft turned back, and one fire in 2001 that stayed inside its casing.#nt[1] More than 2,900 engines of that series were built, so it was a rare fault.#nt[2] That month it issued #nh[Service] #nh[Bulletin] 6452, which offered a new tube in better metal that would last about twice as long.#nt[1]]

The manufacturer gave the cure a low urgency code and did not issue it as an alert, and no authority had made it compulsory. The #nh[Nigerian] investigators later wrote that it should have been both.#nt[1]

Two of these engines came to hang on 5N\-RAM, the Dana Air jet that would fly as flight 992. Both had been overhauled in 2011 by the same workshop in #nh[Miami], #nh[Millenium] #nh[Engine] #nh[Associates], which had the approval of the #nh[American] and the #nh[Nigerian] authorities. One left the shop on 2 #nh[December] with the new tube already in it, because a #nh[Volvo] workshop in #nh[Sweden] had fitted it in 2005. The other left on 3 #nh[August] without it. The records said that the bulletin “was not accomplished on this engine during all the shop visits.”#nt[1]

When both failed on 3 June 2012 the first to go was the engine with the old tube, but the second, the one with the better metal, lost power as well. #nh[Inside] both, the investigators found tubes broken, bent or pinched. An engine from a sister aircraft that failed sixteen months later showed signs that the part had been badly fitted at the same workshop. What this proved about flight 992 the report could not settle. In one place it says that the damage led to leaks. In another it says that leaks could not be confirmed. The tube from the left engine showed no sign of a break before the impact, and the one from the right engine was never tested, because it was never supplied.#nt[1] Dana Air said that its engineers had no way to inspect fuel lines inside an assembled engine.#nt[3]

No public reply has been traced from #nh[Millenium] #nh[Engine] #nh[Associates], which later changed its name to #nh[Global] #nh[Engine] #nh[Maintenance].#nt[1]

The crash is often told as the story of an airline that ignored a warning, but the report does not say that any rule was broken when the old tube was left where it was.

#section[Which bill can wait]

#flushp[In #nh[December] 2026 #nh[Allen] #nh[Onyema] of Air #nh[Peace] told a conference of the alumni of the #nh[Nigerian] #nh[College] of #nh[Aviation] #nh[Technology] that 79 of the 123 aircraft in the country had been reported grounded the year before. That would leave 44 to fly. He argued for relief, and I have not seen the list behind his figure.#nt[4]]

The regulator met the airlines in #nh[Lagos] in the same month to ask whether they could pay their way. Its own audits showed that many of them struggled, with bank loans at up to 30 percent.#nt[5] A company in that position has to decide, each month, which bill can wait.

#section[Twenty five years old]

#flushp[By the account of #nh[Chris] #nh[Aligbe], Air #nh[Commodore] #nh[Nsikak] #nh[Eduok], the #nh[Minister] of #nh[Aviation] in the time of #nh[General] Sani #nh[Abacha], called the aircraft of the domestic airlines “flying coffins”.#nt[6] They were certainly old. The six airliners lost in the main civil crashes of this book between 1996 and 2012 were from 21 to 32 years old, and the average was 25.#nt[7,8,9,10,11,12] I have no figure for the average age of the aircraft that did not crash, so the list proves nothing by itself. The reports did not blame age for any of the six.]

Akin #nh[Olateru], an aircraft engineer who then headed the accident bureau, called the limit on the age of imported aircraft “an over kill” in 2018. What mattered, he said, was whether a company had the money and the habits to look after what it flew. “#nh[Older] aircraft are too costly to maintain.”#nt[13] An old aircraft is cheap to buy and expensive to keep, and it goes to the buyer who can afford the first and may not manage the second. A survey by #nh[Vanguard] that year found that the average aircraft at Air #nh[Peace] was 19 years old, and at #nh[Ethiopian] #nh[Airlines] under six. The youngest #nh[Nigerian] fleet belonged to Arik, which had bought new, and which had been taken over because of its debts.#nt[14]

#section[Money that could not leave]

#flushp[#nh[Foreign] airlines sold tickets in #nh[Nigeria] for naira and could not turn the naira into dollars to take home. At its peak in June 2023 the sum trapped in the country was 850 million dollars. By #nh[April] 2024 the #nh[International] Air #nh[Transport] #nh[Association] reported that 98 percent had been cleared, though the airlines had lost money on the way, because the naira had been devalued.#nt[15]]

A leasing company looks at a country in the same way, and asks whether an aircraft that it lends can be got back. #nh[Chris] #nh[Aligbe] dates the damage to the early 1990s, when a leasing company placed three #nh[Boeing] 737s with a #nh[Nigerian] airline called #nh[Barnax]. By his account the airline neither operated them nor released them, and gave them up only after a lawsuit. The cost of insuring against such a loss doubled, he wrote, and domestic airlines “could no longer bear the cost of leasing healthy aircraft.”#nt[6] #nh[There] is a treaty meant to prevent that sort of thing, the Cape Town #nh[Convention] of 2001. The #nh[Aviation] #nh[Working] #nh[Group], which speaks for makers and lenders, scored #nh[Nigeria] at 49 percent for how well it kept the treaty. #nh[After] new directions to judges in #nh[September] 2024, and new rules from the regulator in #nh[October], the score rose to 75.5 and #nh[Nigeria] came off its watchlist.#nt[16,17] A better score lets a careful airline rent a younger aircraft.

#section[What a check costs]

#flushp[The work that keeps an airliner safe comes in layers, and each layer looks deeper than the one before. The lightest is done around the daily flying. #nh[Somebody] looks at the tyres and checks the oil, the hydraulic fluid and the oxygen. #nh[After] that come the checks that are known by letters.#nt[18]]

The A check is due every 400 to 600 hours of flight and is often done overnight. #nh[Engineers] go over the aircraft inside and out for damage and wear, test parts to see that they work, and grease the wheels and the flaps. The C check comes roughly every two years. The aircraft is taken out of service, most of its main parts are examined, and the work can fill 6,000 hours of labour and last up to a month. The D check comes every six to ten years. The aircraft is stripped down in a hangar so that engineers can see the bare structure, which is where cracks and rust hide. The B check has mostly been dropped, and some airlines and makers no longer use the letters at all, but the light, heavy and very heavy layers remain.#nt[19,18,20] Each airline has a schedule of its own, which the regulator approves. That of #nh[Bellview] in 2005 put its light checks as close together as 125 hours or 30 days.#nt[21]

All of these are planned in advance and done by engineers, but there are two other checks which are in different hands. #nh[Before] a flight one of the pilots walks round the aircraft and looks at such things as the tyres, the brakes and any damage to the skin, and in the cockpit the crew test the controls and the instruments.#nt[22] An inspector of the regulator may also come out to an aircraft that is ready to leave, without notice, and look it over, which is called a ramp inspection. The report on #nh[Bellview] 210 says that visits of that kind should have found the defects the airline had left unrepaired.#nt[21] None of these can stand in for another. A pilot on the tarmac cannot see a crack inside the wing, and a D check done four years ago says nothing about the tyres this morning.

A passenger cannot tell a jet that has just had its C check from one that is due for it, but an accountant can. For up to a month the aircraft earns nothing, while the workshop is paid. A D check can cost millions of dollars. As an aircraft ages, SKYbrary, a reference library for the industry, notes, the checks “can cost more than an aircraft is worth.”#nt[20]

#fig("fig-06-pyramid.pdf", [The layers of aircraft maintenance. The lighter the check, the more often it is done.], [The layers of aircraft maintenance.], 8, pos: auto)

To set the intervals, engineers estimate how long a crack would take to grow from the size at which it can be seen to the size at which it is dangerous. #nh[American] guidance then builds in a cushion and divides that time by at least two, so that there are “at least two opportunities” to find it.#nt[23] An airline that postpones the inspection uses up the second opportunity. On that day the aircraft flies as well as it did the day before.

The heavy work mostly had to be done abroad and paid for in foreign money. In July 2016 BusinessDay put the cost of a C check on a #nh[Boeing] 737 at 500,000 to 700,000 dollars. The naira had just fallen by 29 percent. #nh[Sources] at the regulator told the paper that about a quarter of the aircraft of the commercial airlines were out of use, many of them held at workshops overseas.#nt[24] By #nh[September] 2023 more than forty were grounded, over thirty of them abroad, for lack of dollars. The managing director of Dana Air, #nh[Jacky] #nh[Hathiramani], said four of his had waited about two years for four million dollars.#nt[25]

#nh[These] figures come from airlines that wanted cheaper dollars from the government. Even so they weaken the old charge that #nh[Nigerian] airlines simply would not pay for maintenance. Many aircraft were on the ground because the airline had sent them for the check and could not pay to get them back. The harder question for an inspector, I think, is the condition of the aircraft that still fly for an airline that cannot pay to bring the others home.

#chapter([15], [The Culture of Silence])

#flushp[#lead[THE BOY WAS EIGHT] and the girl was five, and they did not know why they were there. #nh[Their] mother, #nh[Esther] #nh[Ekene], a civil servant, had brought them to a village in Ogun #nh[State] called Lisa. It was 22 #nh[October] 2010. Five years earlier their father, #nh[Andrew] #nh[Uwandi] #nh[Ekene], had died there, when a #nh[Bellview] #nh[Airlines] jet fell out of the night with 117 people aboard. She had been afraid of how they would take it, and had put it off all that time. At the crash site her elder sister told them for her. She gave this account to The #nh[Nation] in #nh[October] 2015.#nt[1]]

On the day the children were told that their father was dead, the official report on how he died had been finished for about twenty months. It was not published until #nh[February] 2013.#nt[2,3]

#section[Two clocks]

#flushp[The rule is international. #nh[Annex] 13 to the #nh[Chicago] #nh[Convention] says that the only purpose of an accident investigation is to prevent the next one, and not to apportion blame.#nt[4] That can sound like an excuse for letting people off. But a court asks who should pay or be punished, and it has to end with a name. An investigator asks what should be changed, and a name is of little use to him, because the next crew will have different names. At Port #nh[Harcourt] a court could have weighed the fault of two dead pilots. The investigators could also ask why the runway lights were kept off to save money and why a concrete drain stood open beside a runway. #nh[Those] are things that can be put right by people who are still alive. #nh[There] is a practical reason too, which is that witnesses who expect to be prosecuted for what they say tend to say less.#nt[5]]

The country in charge must make its final report public as soon as possible and, if it can, within twelve months. If it cannot, it must publish a statement on every anniversary to say how far it has got.#nt[4] A report is written for the people who will fly tomorrow in the same kind of aircraft, with the same company, into the same airport.

Two clocks measure #nh[Nigeria] against that rule, one for how soon a report is finished and one for how soon it is published. The old system inside the ministry was quick by the first. The panel on the ADC jet lost in #nh[November] 1996 finished in less than four months, and the old bureau took six on Kano in 2002 and seven months and ten days on #nh[Sosoliso].#nt[6,7,8] But a finished report is not a published one, and the report on the 1996 crash stayed out of sight for years.#nt[9]

The new #nh[Accident] #nh[Investigation] #nh[Bureau] was set up after 2006 to be more independent. It finished its report on #nh[Bellview] in a little over three years, and it was then four more before the public saw it. Its report on the crash that killed the #nh[Sultan] of #nh[Sokoto] carries a number from 2008. Both were released on #nh[Saturday] 16 #nh[February] 2013.#nt[3,10] For the next three I can give only the time to release. The #nh[Wings] #nh[Aviation] #nh[Beechcraft] lost in the #nh[Obudu] hills in #nh[March] 2008 took seven years and two months, Dana four years and nine months, and #nh[Associated] #nh[Airlines] four and a half years.#nt[11,12,13] #nh[Other] countries are slow as well. The #nh[International] Air #nh[Transport] #nh[Association] looked at the accidents of the five years to 2023 and found that 63 percent of the reports due worldwide had been completed as the convention requires. For #nh[Africa] the figure was 19 percent.#nt[14]

I had expected to write that #nh[Nigeria] did not investigate its crashes. In fact it investigated them, sometimes quickly, and then it put the findings in a drawer.

#section[Probably they are still in the shelf]

#flushp[In #nh[October] 2010 the chairman of the #nh[Senate] aviation committee, #nh[Anyim] Udeh, asked at a conference where the reports on the crashes of 2005 and 2006 were. “#nh[Probably], they are still in the shelf,” he said. The head of the bureau, Sam #nh[Oduselu], replied that they were ready and that international procedure had to be followed first.#nt[15]]

#nh[After] the Dana crash in June 2012 a campaign group called the #nh[Right] to Know #nh[Initiative] went through the website of the bureau. It counted 24 reports there, all posted in 2008 and 2009. #nh[Since] #nh[March] 2009 nothing had been added. The group listed 32 further crashes and incidents, by its own count, which has some entries twice, for which it could find no report at all, #nh[Bellview], the second ADC crash and Kano among them, and wrote to four offices of government to ask for them.#nt[9]

That same June the #nh[Sunday] #nh[Punch] put the question to #nh[Captain] #nh[Muhtar] #nh[Usman], who then ran the bureau and would later run the regulator. The #nh[Bellview] and ADC reports were ready, he said, and would soon be on the website. Joe Obi, the spokesman at the ministry, explained the route they had to travel. The bureau sent its reports to the minister, and the minister sent them to the president. The minister herself, #nh[Stella] #nh[Oduah], said that they would come out “when we get the proper approval to release to the public”.#nt[16] So a finding about why people had died was a paper addressed to the head of state, to be released if he chose. Days later another man, #nh[Captain] #nh[Yusuf] #nh[Lawal], was quoted as head of the same bureau. He told the #nh[National] #nh[Assembly] that the two investigations were not finished.#nt[17]

#nh[Eight] months later the bureau released a batch of old reports, eight of them by the count of #nh[African] #nh[Manager].#nt[3] The bureau has since said that the two big ones had been on its website from 2012.#nt[18] #nh[Neither] the #nh[Right] to Know #nh[Initiative] nor the #nh[Sunday] #nh[Punch] could find them there that June.

#section[The chairman]

#flushp[Paul #nh[Okwulehie], who had lost his wife on Dana 992, became chairman of the families, and they set up a foundation called #nh[Safer] #nh[Skies] #nh[Nigeria].#nt[19,20]]

#nh[Their] first attempt was in the courts, where on 22 May 2013 #nh[Akinjide] #nh[Bakare], a lawyer for the #nh[Lagos] state government, asked the coroner, #nh[Oyetade] #nh[Komolafe], to make the accident bureau hand over the duty roster of the pilots and the technical log of the aircraft. The bureau objected. Its lawyer, #nh[Babatunde] #nh[Irukera], said that international and local law made such papers confidential while the investigation continued, and that foreign partners would no longer cooperate if they were read out in court. The coroner refused.#nt[21] #nh[Annex] 13 does protect the raw evidence of an inquiry, so that witnesses will go on talking to investigators.#nt[4] But it assumes that the report will follow.

The bureau had put out a preliminary report in #nh[September] 2012, and it published four short statements in the time it took to finish, as #nh[Annex] 13 asks.#nt[22] The final report did not come. On 1 June 2016 #nh[Okwulehie] spoke at the school in #nh[Abuja] where his wife had been principal. #nh[Audits] of the airlines had been carried out, he said, “but they are just wasting in the shelves.” He asked for them, and for the final report on the crash. “The aviation industry is not a secret cult.”#nt[19]

On 2 #nh[September] lawyers for 26 families wrote to the #nh[Minister] of #nh[Transport], #nh[Rotimi] #nh[Amaechi]. The causes of the crash “remain unknown more than four years after the accident”, the letter said. The families could not finish their claims for compensation without the report. By the middle of #nh[October] nobody had replied.#nt[23,24]

By the time the bureau published, on 13 #nh[March] 2017, its head was Akin #nh[Olateru], who said that it had taken so long because there was no money. For the year the bureau had been given 16 million naira to investigate crashes, about 52,000 dollars. That was less than one naira in every hundred it had to spend.#nt[25,26,27]

For the armed forces even that much does not apply, as #nh[Chapter] 11 has shown.

#section[A request in writing]

#flushp[One attempt to use the #nh[Freedom] of #nh[Information] Act, which #nh[Nigeria] acquired in May 2011, on an aviation agency was about the two armoured BMW cars described in #nh[Chapter] 12.#nt[28] In #nh[October] 2013 the #nh[Media] #nh[Rights] #nh[Agenda] wrote to the regulator and asked for the budget, the tender papers and the invoices. When it did not get them it went to court. A year later #nh[Justice] #nh[Ibrahim] Buba dismissed the suit at the #nh[Federal] High #nh[Court] in #nh[Lagos]. The information, he ruled, fell under an exception for material already published, since the allocation was in the federal budget. He also accepted objections about notice and about the power of the court to hear the case.#nt[29] The minister has said that the cars were properly bought.#nt[30] The #nh[House] of #nh[Representatives] had said, ten months before, that the purchase was not in the budget.#nt[31]]

The difference may lie in the question. The budget held a sum for vehicles, and the #nh[House] had found that this purchase went beyond it.

#section[Published at once]

#flushp[The accident bureau is now the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau], and it covers railways, roads and boats as well. The law that created it in 2022 says that it “shall immediately after the completion of an investigation” publish the final report. The president is still sent a copy, but nothing in the section makes the public wait for him.#nt[32]]

The flow had improved even before the law, and by May 2022 the bureau had released 75 aviation reports since 2007, by its own count, and all but 19 had come out after #nh[Olateru] took over in #nh[January] 2017.#nt[33,34] In 2019 he put a figure on what the reports achieved. Of the safety recommendations the bureau had made since it began, 62 percent had been carried out and 18 percent partly carried out.#nt[34]

The bureau has no power to compel anybody about the rest. On 30 #nh[November] 2026 Alex #nh[Badeh], the head of the new bureau, presented 14 final reports in one day, five of them on aviation, with 81 recommendations.#nt[35,36] #nh[Earlier] in the year it had promised to open an office to follow up on whether its advice is taken, and had warned that a planned cut to its funds could affect its work.#nt[37]

One of the five reports concerned an Air #nh[Peace] #nh[Boeing] 737 that lost an engine soon after leaving #nh[Owerri] in #nh[November] 2021. All 101 people aboard landed safely at Port #nh[Harcourt].#nt[38] That is what training is for, and the crew deserve the credit. The report on it had taken five years. The law says that a finished report must be published at once, but it does not say when an investigation must be finished.

#section[Those who spoke]

#flushp[Some of the silence comes before the crash, as when former pilots of Dana told the investigators that defects were left out of the technical log. Most of them had been dismissed or had left in anger, the report noted, and said that they were owed money. The investigators confirmed some of what they said. Then they pointed out that the pilots had taken part in it, and had told nobody at the time.#nt[22]]

#nh[Twelve] years later the bureau met the habit again, at #nh[Eastwind] #nh[Aviation], the company whose helicopter flew into the sea in the #nh[Bight] of #nh[Bonny] in #nh[October] 2024. #nh[Pilots] there were discouraged from any entry of defects in the log by their own hand. They told the engineers, who made the entries. The manager said this was because some entries by pilots could not be read, and the bureau called the practice unsafe. It also found that the helicopter had no flight data recorder, although the law required one. A test report sent to the regulator had described the recorders as working, but it dated from the time of an earlier owner.#nt[39]

In #nh[April] 2018, at the end of the report on #nh[Associated] #nh[Airlines], the bureau asked the regulator for a confidential system through which people could speak.#nt[13] The #nh[Civil] #nh[Aviation] Act of 2022 orders the regulator to run a voluntary one, without punishment, beside a compulsory one that can punish, and to protect the identity of those who use it.#nt[40]

John #nh[Nnorom] had not waited for any such system. On 4 June 2012, the day after the Dana crash, a public letter began to circulate from him. He had been finance director of another airline, Air #nh[Nigeria], until that #nh[April]. Its aircraft were not maintained, he wrote, and its engineers had struck because they were told to sign for aircraft that were not fit to fly. He also wrote that money lent by the government for the airline had gone elsewhere.#nt[41]

The airline said that he had been dismissed, that he faced trial for theft, and that he knew nothing about the maintenance of aircraft.#nt[42] He said that he had resigned, and in 2013 the police withdrew the charge, and a magistrate struck out the case and discharged and acquitted him.#nt[43]

What became of the money has been told in #nh[Chapter] 13, and no court has settled it.

Nine days after the letter from #nh[Nnorom] the regulator stopped Air #nh[Nigeria] from flying while it checked the aircraft.#nt[44] The airline was soon in the air again, and on 19 June the regulator acted a second time. Its own letter to the airline, as published by SaharaReporters, said that what had made it act this time was a text message from someone inside, whose name it did not give, with a list of unpaid bills. It ended with the words “Pls help if you can.”#nt[45]

#part[IV][What Comes Next]

#chapter([16], [Lessons from Elsewhere])

#flushp[#lead[ON 17 AUGUST 2001] the #nh[Federal] #nh[Aviation] #nh[Administration] in #nh[Washington] put out a news release about #nh[South] #nh[Korea]. The country, it said, “does not comply with international safety standards”. It had been moved from #nh[Category] 1 to #nh[Category] 2, the grade the #nh[Americans] give when they conclude that a government does not properly supervise its own airlines.#nt[1]]

#nh[Prime] #nh[Minister] Lee Han\-dong called an emergency meeting with his foreign and transport ministers. The country was less than a year from hosting the football #nh[World] Cup with #nh[Japan], and its two big airlines expected to lose 180.5 million dollars a year between them.#nt[2]

The new grade lasted 111 days. On the evening of 6 #nh[December] 2001 the agency announced that #nh[South] #nh[Korea] was back in #nh[Category] 1.#nt[3]

#nh[Nigeria], which has its own history with that grade, was awarded #nh[Category] 1 in #nh[August] 2010 and dropped from the list in #nh[September] 2022, because, its regulator says, no #nh[Nigerian] airline had flown to the #nh[United] #nh[States] under the required conditions in the two years before.#nt[4] In July 2026 its officials met the #nh[Americans] in #nh[Cairo] and said that the country was ready to be assessed again.#nt[5] Four other countries, #nh[South] #nh[Korea], #nh[Indonesia], #nh[Ghana] and #nh[Ethiopia], have faced the same judgment or the same problem. None is a simple success.

#section[Korea, and the partner that walked away]

#flushp[The trouble in #nh[Korea] had been building for years. On 6 #nh[August] 1997 #nh[Korean] Air #nh[Flight] 801, a #nh[Boeing] 747 from #nh[Seoul], flew into a hill three miles short of the runway at Guam with 254 people aboard. The dead numbered 228. The #nh[American] investigators found that the captain had not properly briefed or flown the approach, and that the first officer and the flight engineer had failed to monitor him and challenge what he did. The fatigue of the captain and inadequate training by the airline contributed. So did the #nh[American] agency itself, which had deliberately restricted a warning system at Guam that might have alerted the controllers.#nt[6]]

#nh[Twenty] months later, on 15 #nh[April] 1999, a #nh[Korean] Air cargo jet crashed just after it left #nh[Shanghai]. It was the twelfth serious accident at the airline since 1990. #nh[Delta] Air #nh[Lines] and Air #nh[Canada], which sold seats on #nh[Korean] flights to their own customers, at once ceased to put those customers on #nh[Korean] aircraft. The founder and chairman, Cho #nh[Choong]\-Hoon, resigned, “taking the entire responsibility”, in the words the airline used. #nh[President] Kim Dae\-Jung said publicly that the family style of management was at fault and that control should pass to “professional managers”. The accidents, he said, had dealt a “serious blow” to the image of the country. Some months earlier he had refused to fly with the airline and had taken its rival, #nh[Asiana] #nh[Airlines], instead.#nt[7]

The new chairman was the son of the old one,#nt[7] but the list of changes that the airline published that July was specific, and it cost 200 million dollars. Time in the simulator would be doubled. More than 100 additional foreign training captains were to be hired. #nh[Pilots] would be taught #nh[English]. A new course in how crews should speak up and share decisions was written with the #nh[University] of #nh[Texas] and #nh[Delta]. Most unusually, the airline signed a five year contract that handed the training and testing of its pilots to an outside company, FlightSafety #nh[Boeing], whose instructors would test every crew every six months.#nt[8]

The state was slower than the airline, and when #nh[American] inspectors visited in May 2001 they found unskilled technical staff, weak rules and a lack of objectivity in the investigation of crashes.#nt[2] The #nh[August] downgrade was a judgment on the government. The government put on extra staff, promised to revise the law, and had its grade back in under four months.#nt[2,3] #nh[Delta] sent its own safety team to look again. Its vice president for safety, John #nh[Marshall], reported that “#nh[Korean] Air has made significant improvements in all areas of flight operations”, and the partnership was set to resume.#nt[3]

This is commonly told as a story about #nh[Korean] culture, and about junior pilots too respectful to contradict their elders. The official finding on Guam does say that two men in the cockpit failed to challenge a third.#nt[6] But nobody changed the culture of a nation between #nh[August] and #nh[December]. The things that changed were a training contract, a set of rules, a staff of inspectors and the price of failure. I find that more encouraging than the cultural story, because those are things that can be bought.

On 29 #nh[December] 2024 a Jeju Air #nh[Boeing] 737 struck birds on its way in to Muan, in the southwest of the country.#nt[9] It landed on its belly, slid off the end of the runway and hit a concrete mound that carried a landing aid.

Of the 181 people aboard, 179 died. The final report has not been published. In #nh[December] 2026 the investigators gave the families a draft, and the families said that it lacked evidence.#nt[10] In #nh[January] 2026 the transport ministry told the #nh[National] #nh[Assembly] that the mound had not met the standard. It stood 199 metres from the end of the runway, inside the zone where such a structure is supposed to break when it is hit.#nt[11] On the #nh[American] list of #nh[April] 2025, four months after the crash, #nh[South] #nh[Korea] was still in #nh[Category] 1.#nt[12] The grade measures whether a government is able to supervise, and does not promise that every airport has been looked at.

#section[Indonesia, and the long way back]

#flushp[On the first day of 2007 an Adam Air #nh[Boeing] 737 disappeared off #nh[Sulawesi] with 102 people aboard. On 7 #nh[March] a #nh[Garuda] 737 overshot the runway at #nh[Yogyakarta] and burned, and 21 people were killed. The #nh[Aviation] #nh[Safety] #nh[Network] had by then counted 48 air accidents in #nh[Indonesia] in ten years, 23 of them fatal, with more than 700 dead. The industry had been opened to competition in the 1990s and had grown very fast on old aircraft.#nt[13] It was also far bigger than that of #nh[Nigeria]. In 2019 #nh[Indonesian] airlines carried about 91 million passengers, fourteen times as many as the airlines of #nh[Nigeria].#nt[14]]

In #nh[March] 2007 the government audited its own airlines and published the answer. Not one of them fully complied with the safety regulations.#nt[13]

The audit was read outside the country as well, and in #nh[April] 2007 the #nh[American] agency lowered #nh[Indonesia] to #nh[Category] 2.#nt[15] On 28 June the #nh[European] #nh[Commission] announced that all 51 #nh[Indonesian] airlines would be barred from #nh[Europe], although none of them flew there at the time.#nt[16] The regulation, dated 4 July, quoted the audit back at its authors. It found verified evidence of “serious safety deficiencies” in every carrier, and said the authorities in #nh[Jakarta] “did not reply adequately and in a timely manner” when #nh[Brussels] had raised concerns.#nt[17]

By late June four small operators had lost their licences and five more had been given three months to improve.#nt[13] In 2009 parliament passed a new aviation act to replace the law of 1992.#nt[18] Even so, #nh[Europe] released the airlines only a few at a time. #nh[Garuda] and a handful of others came off the list from 2009 onward. Lion Air, #nh[Batik] Air and #nh[Citilink] waited until June 2016.#nt[19,20] In #nh[August] of that year the #nh[United] #nh[States] restored #nh[Category] 1, nine years and four months after it was taken away.#nt[15] On 14 June 2018 the #nh[Commission] cleared every remaining airline in the country.#nt[19] The #nh[Indonesian] government reported that its score in the audit of the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization], known as ICAO, had passed 80 percent.#nt[18] The foreign minister, #nh[Retno] #nh[Marsudi], wrote on #nh[Instagram], “The long fight eventually delivered a satisfying result.”#nt[19]

Four and a half months later, in #nh[October] 2018, Lion Air #nh[Flight] 610 went into the Java Sea with 189 people aboard.#nt[21] The #nh[Indonesian] investigators, in a report that named nine contributing factors, put the design of new flight control software by #nh[Boeing] and its approval by the #nh[American] agency near the centre of the chain. They also found fault with the maintenance of the airline and the actions of the crew.#nt[22]

In #nh[January] 2021 a #nh[Sriwijaya] Air #nh[Boeing] 737 crashed minutes after it left #nh[Jakarta] and killed all 62 aboard. In that case the investigators found that trouble with the system that sets engine power had been written up in the maintenance logs 65 times since 2013 and was still not fixed. The pilots had not noticed in time what it did.#nt[23]

The act was on the statute book and the audit score was good,#nt[18] and an old aircraft with a known defect was still flown.

#section[Ghana, and the airline it stopped trying to save]

#flushp[On #nh[Friday] 23 July 2004 the #nh[American] agency telephoned #nh[Accra]. #nh[After] months of warnings about safety, it had barred one of the DC\-10 jets of #nh[Ghana] #nh[Airways] from the #nh[United] #nh[States].#nt[24]]

The next day #nh[Ghana] #nh[Airways] flew the aircraft to #nh[America] and back. On #nh[Monday] 26 July it flew it in again, and this time the #nh[Americans] grounded it on arrival. On the #nh[Tuesday] the #nh[Department] of #nh[Transportation] informed the airline that its licence to serve the #nh[United] #nh[States] had expired about two weeks before. #nh[According] to the embassy cable that records all this, officials of the airline did not seem to know what the licence was. They said the fax that confirmed the ban had come too late. #nh[Passengers] were stranded on both sides of the #nh[Atlantic].#nt[24] The embassy did not hide its opinion. “#nh[Unfortunately], GA management is currently spending more time avoiding blame than addressing the problems,” the cable said. It predicted that “#nh[Business] as usual will likely result in the death of the airline.”#nt[24] By the account of the #nh[Daily] #nh[Nation] of #nh[Kenya] the airline failed in #nh[December] 2004.#nt[25] The country had got through 39 chief executives in about 40 years.#nt[26]

The comparison with #nh[Lagos] is close. #nh[Nigeria] #nh[Airways], the news agency Sapa\-AFP noted in 2003, had used up 12 managing directors in 18 years.#nt[27]

In #nh[January] 2008 the #nh[American] agency was reported to have cut #nh[Ghana] to #nh[Category] 2 over serious concerns about government oversight.#nt[28]

What followed drew little attention because there was nothing to photograph. In #nh[April] 2019 an ICAO team came to check the work of the #nh[Ghana] #nh[Civil] #nh[Aviation] #nh[Authority], and the country came out with 89.89 percent, which was reported as the highest score in #nh[Africa]. #nh[Levers] #nh[Mabaso], the chairman of the regional safety group for #nh[Africa], said #nh[Ghana] had moved from fifteenth place on the continent to first. He also warned his hosts not to relax, because #nh[South] #nh[Africa] had once been first and had relaxed.#nt[29]

The #nh[American] grade was slower to follow, for on the #nh[American] list dated 18 #nh[April] 2025 #nh[Ghana] does not appear in either category, and no record of a restoration has been traced.#nt[12] So the evidence from #nh[Ghana] is narrower than its admirers claim. #nh[Still], a country can lose its airline and go on to build a regulator that scores better than its neighbours.

#section[Ethiopia, and a condition of employment]

#flushp[The fourth country is the one #nh[Nigerians] mention most, and it was chosen to supply #nh[Nigeria] Air, the national carrier that is the subject of the next chapter.]

#nh[Ethiopian] #nh[Airlines] was founded in #nh[December] 1945 with five surplus military transports, by the emperor #nh[Haile] #nh[Selassie], whose country had no aircraft technicians. An #nh[American] company, TWA, was hired to run it. The contract of 1953 contained a sentence that bound the #nh[Americans] to work themselves out of the job. “The ultimate aim is that #nh[Ethiopian] Air #nh[Lines] (EAL) shall eventually be operated by #nh[Ethiopian] personnel.” A maintenance and training academy opened in 1956 and a pilot school in 1964. In 1971, #nh[Semret] #nh[Medhane] became the first #nh[Ethiopian] to run the airline.#nt[26]

The soldiers who overthrew #nh[Haile] #nh[Selassie] in 1974 put a general in charge of the airline.#nt[26] What happened next will be familiar to anybody who has read the third chapter of this book. #nh[Staff] were added until there were nearly 3,400 of them, the service collapsed, and the airline began to lose money.#nt[30]

Here the two histories separate, because the managers of the airline pressed the government to remove the general, and in 1980 the government gave way. It offered the post to a man who had spent his career in the company, #nh[Captain] #nh[Mohammed] #nh[Ahmed]. He did not simply accept. He agreed on condition that interference by the state would stop and that the airline would be run by international practice.#nt[26] Then he cut the staff by more than a tenth. A #nh[Marxist] government allied to #nh[Moscow] still let him buy #nh[Boeings].#nt[30] That bargain held through worse things. In 1991, as a rebel army closed on #nh[Addis] #nh[Ababa], the managers moved the fleet and the operation to #nh[Nairobi] on their own authority.#nt[26] The airline still made a profit.#nt[30]

It has had its own grief. On 25 #nh[January] 2010 #nh[Flight] 409 fell into the sea off #nh[Beirut] and all 90 people aboard died. The #nh[Lebanese] report blamed the crew, and the airline rejected it as biased.#nt[31,32] On 10 #nh[March] 2019 #nh[Ethiopian] #nh[Airlines] #nh[Flight] 302, a new #nh[Boeing] 737 MAX, dived into the ground minutes after it left #nh[Addis] #nh[Ababa], and all 157 people aboard were killed.#nt[33] #nh[Ethiopian] investigators blamed the same #nh[Boeing] software that had figured in the Lion Air crash. #nh[American] and #nh[French] investigators agreed about the software, and took the rare step of separate published statements to say that the #nh[Ethiopian] report had left out the performance of the crew.#nt[34]

#section[What the four have in common]

#flushp[It would be easy to say that crises produce reform, but the dates do not support it. #nh[Korean] Air had a dozen serious accidents in nine years before it handed its training to outsiders.#nt[7] #nh[Nigeria], as Part Two has shown, had crises enough.]

In three of the four there was somebody outside with the power to impose a cost. #nh[Delta] took its passengers away from #nh[Korean] Air, #nh[Brussels] closed #nh[Europe] to the airlines of #nh[Indonesia], and #nh[Washington] shut out #nh[Ghana] #nh[Airways]. In all four there was somebody inside with the authority to act on the complaint. #nh[Nigeria] itself had both between 2006 and 2013, and what it lacked was a government that would leave the person inside alone. I chose these cases because they improved, so this is a pattern and not a rule. The improvement could also be lost. #nh[Indonesia] passed its audit and lost two airliners in the next three years.#nt[22,23] #nh[Korea] won back its grade in 2001, and in 2024 it had a concrete mound at the end of a runway.#nt[11]

The bargain that has lasted longest was struck in 1980, when #nh[Mohammed] #nh[Ahmed] told a military government on what terms he would run its airline. For decades the governments that followed largely kept to them.#nt[26] In June 2023 the chair of the board went to the commander of the air force, #nh[Yilma] #nh[Merdassa]. In #nh[November] 2026 he was replaced by Adem #nh[Farah], a vice president of the ruling party.#nt[35]

#chapter([17], [The Painted Aeroplane])

#flushp[“We are here. To #nh[Almighty] God be all the glory,” the minister wrote on #nh[Twitter]. “It has been a very long, tedious, daunting, and difficult path.” He was Hadi #nh[Sirika], the minister of aviation, and what had arrived was a #nh[Boeing] 737 in the colours of #nh[Nigeria] Air. It came in to land at #nh[Abuja] on the afternoon of #nh[Friday] 26 May 2023, when the government of #nh[President] #nh[Muhammadu] #nh[Buhari] had three days left in office.#nt[1]]

At the airport he told reporters that the aircraft was one of 35 planned over five years. “This airplane will be here and we will commence the demonstration flight to show that we can do it,” he said. On television that night #nh[Obiora] #nh[Okonkwo], the spokesman of the #nh[Airline] #nh[Operators] of #nh[Nigeria], said the aircraft belonged to #nh[Ethiopian] #nh[Airlines] and had a #nh[Nigeria] Air sticker on it.#nt[1]

#nh[Within] days it was gone. #nh[Tayib] #nh[Odunowo], the head of the #nh[Nigerian] #nh[Airspace] #nh[Management] #nh[Agency], later told a #nh[House] of #nh[Representatives] committee, “It was a chartered flight, and it left the next day.”#nt[2]

#nh[Nigeria] Air was the last in a line of attempts to replace #nh[Nigeria] #nh[Airways] that had begun 22 years earlier.#nt[3] Of all those attempts only #nh[Virgin] #nh[Nigeria] flew.

#section[The first Air Nigeria]

#flushp[When Kema #nh[Chikwe] became minister of aviation in 2000#nt[4] #nh[Nigeria] #nh[Airways] was close to its end, and the government had asked the #nh[International] #nh[Finance] #nh[Corporation], an arm of the #nh[World] Bank, to advise on what to do with it. The report offered three choices, which were to close it, to repair it, or to build a new company with a small state holding. The privatisation bureau preferred the third.#nt[5]]

The minister had a plan of her own, called Air #nh[Nigeria], and for the fullest account of it we have to rely on #nh[Chris] #nh[Aligbe], who had been the spokesman of #nh[Nigeria] #nh[Airways] and was no friend of the idea. By his account it was floated in 2001. The main investor was to be Air Wing #nh[Aerospace], a company registered in #nh[Britain] with a paid up capital of one pound. He says it was appointed two months before it was incorporated, that six properties of #nh[Nigeria] #nh[Airways] were pledged to help it raise money, and that the regulator issued an operating certificate to an airline that had no aircraft.#nt[3]

#nh[These] are the claims of a critic, set down in 2015, and I have not seen the documents.

A record made at the time supports the outline, for in early 2003 the #nh[American] embassy in #nh[Abuja] reported to #nh[Washington] on a meeting with #nh[Chikwe]. It described #nh[Airwing] as “a heretofore unknown U.K. company” that was to have bought 49 percent of #nh[Nigeria] #nh[Airways] in a joint venture planned in the middle of 2002. The privatisation bureau had not been told. Its director general, #nh[Nasir] El\-#nh[Rufai], blocked the deal in late #nh[September] 2002 and said publicly that it lacked transparency.#nt[4]

The minister told the embassy her side as well. She had wanted to settle with #nh[Airwing] first and then approach #nh[Singapore] #nh[Airlines] as a partner on the routes to #nh[Britain] and #nh[America]. The bureau had sabotaged her, she said, and the reports in the press were “just blackmail”. #nh[Nigeria] #nh[Airways] should have been closed ten years before. She had advised the president not to put another dollar into it. But #nh[President] #nh[Olusegun] #nh[Obasanjo] wanted a national airline.#nt[4] I have found no published reply from her to the account of #nh[Aligbe]. She also told the #nh[Americans] that the aviation college at #nh[Zaria] had not trained a single pilot in ten years.#nt[4]

#section[The Airbus at Lagos]

#flushp[Her second attempt had a new partner, a #nh[Swiss] company called #nh[Triation], and a new name. On 17 #nh[April] 2003 an #nh[Airbus] A310 carrying the emblem of #nh[Nigerian] #nh[Global] landed in #nh[Nigeria]. The news agency Sapa\-AFP reported that eight such aircraft were expected. #nh[Nigeria] #nh[Airways] by then had one aircraft left, and a #nh[London] court had ordered it wound up. #nh[Senior] managers had resigned over what they called interference by the government.#nt[6]]

#nh[Aligbe] puts the arrival in early May and says the #nh[Airbus] was leased and 20 years old. He writes that the minister gathered the press at the #nh[Lagos] airport to welcome it, that it left when the cameras had finished, and that no airline company had yet been registered and no licence applied for.#nt[3]

It ended, by his description, in May 2003, when at the last cabinet meeting of the first #nh[Obasanjo] term, #nh[Chikwe] presented two papers. The first, to liquidate #nh[Nigeria] #nh[Airways], was approved without discussion. The second was to create #nh[Nigerian] #nh[Global]. Two senior ministers, #nh[Adamu] #nh[Ciroma] and #nh[Theophilus] #nh[Danjuma], attacked it. The president tried to help her and turned to his deputy, #nh[Atiku] #nh[Abubakar], who had been sitting with his head bent to the table. The vice president said the matter should go to the privatisation council, and the paper was lost. #nh[Aligbe] was not in the room and credits people who were. “So #nh[Nigeria] #nh[Airways] was liquidated without any replacement,” he wrote.#nt[7]

#nh[Under] the next minister, Isa #nh[Yuguda], it all began again. The #nh[British] magazine #nh[Airline] #nh[Business] reported in #nh[September] 2003 that #nh[South] #nh[African] #nh[Airways] was the front runner, with an offer of about 60 million dollars and 16 aircraft for a stake of 30 percent.#nt[5] #nh[Yuguda] wanted to call the airline #nh[Nigerian] #nh[Eagle]. The end came, according to #nh[Aligbe], when the minister took a team from #nh[British] #nh[Airways] to see the president and heard him ask, in front of them, which airline they were talking about. Some weeks later the president was on the television news with #nh[Richard] #nh[Branson] and a model aircraft.#nt[3]

#section[The one that flew]

#flushp[The government chose the #nh[Virgin] #nh[Group] in #nh[September] 2004, and #nh[Virgin] would hold 49 percent of the new carrier and #nh[Nigerian] investors 51 percent.#nt[8] The first service left #nh[Lagos] for #nh[London] on 28 June 2005 with a large #nh[Airbus] A340.#nt[9,10] “#nh[Nigeria] has waited a long time for a new airline like this,” said its chief executive, #nh[Simon] #nh[Harford].#nt[8]]

#nh[Passengers] liked it, and even #nh[Aligbe] concedes that it was easily the first choice at home and along the West #nh[African] coast. His complaint is about the terms. #nh[Virgin] ran the management, chose and leased the aircraft, and was given first call on the international route rights of the country, as well as the use of the international terminal in #nh[Lagos] for its domestic flights.#nt[3] #nh[American] officials, for their part, declined to accept that the airline was really owned by #nh[Nigerians].#nt[8]

Then the government of #nh[President] #nh[Obasanjo], which had made those promises, left office in 2007, and its successor took a different view of the terminal. The airline was ordered to move its domestic flights to the new building next door. It refused twice, on the strength of its agreement with the previous administration, and lost.#nt[9,10] In #nh[August] 2008 #nh[Virgin] #nh[Atlantic] was reported to be in talks to sell its share.#nt[9] In #nh[January] 2009 the airline gave up #nh[London] and #nh[Johannesburg].#nt[11] In #nh[September] 2009 the #nh[Virgin] name came off and the airline became #nh[Nigerian] #nh[Eagle], the title #nh[Yuguda] had wanted six years before. In June 2010 a new majority owner, the businessman #nh[Jimoh] #nh[Ibrahim], renamed it Air #nh[Nigeria], the title #nh[Chikwe] had wanted nine years before.#nt[10]

In June 2012 the #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] grounded it while it checked the aircraft. #nh[Ibrahim] denied it. “We are not grounded by anybody,” he said, “but we decided not to fly today.”#nt[12] On 10 #nh[September] it closed, as #nh[Chapter] 13 has told, and it did not come back. #nh[Aligbe] puts the debts left behind at about 35 billion naira, and says much of that was carried from the #nh[Virgin] years. #nh[Ibrahim] said that he had paid the whole debt and that the bank had given him a “debt\-free #nh[Certificate]”.#nt[3]

#fig("fig-09-successors.pdf", [Attempts at a successor to Nigeria Airways. Air Nigeria was blocked in 2002 and Nigerian Global was rejected in 2003. Virgin Nigeria flew from 2005 and closed as Air Nigeria in 2012. Nigeria Air was unveiled in 2018, shown in 2023, and voided by a court in 2024.], [Attempts at a successor to Nigeria Airways.], 9, pos: auto)

#section[Farnborough]

#flushp[At 1.18 in the afternoon of 18 July 2018, at the #nh[Farnborough] air show in #nh[England], Hadi #nh[Sirika] unveiled the name and the logo of #nh[Nigeria] Air. He was then minister of state for aviation. The slogan was “#nh[Bringing] #nh[Nigeria] closer to the world.” #nh[Flights] would begin in #nh[December]. He was at pains to say that this time would be different. “It is a business, not a social service. The government will not be involved in running it or deciding who runs it.”#nt[13]]

#nh[Sixty] three days later the cabinet suspended it. “The suspension was strategic and had nothing to do with politics,” #nh[Sirika] said.#nt[14] No reason was given. He did not let it go, and in #nh[September] 2022, by now the minister, he announced that a group led by #nh[Ethiopian] #nh[Airlines] was the preferred bidder. #nh[Ethiopian] would have 49 percent, #nh[Nigerian] investors 46 and the government 5.#nt[15,16] The #nh[Airline] #nh[Operators] of #nh[Nigeria] went to the #nh[Federal] High #nh[Court] in #nh[Lagos] to stop it. They said they had been shut out of an unfair contest and that the new carrier would destroy them.#nt[17]

That case was still open, and by the account of the #nh[House] committee an order of the court was in force, when the aircraft landed in #nh[Abuja] on 26 May 2023.#nt[2] #nh[Sirika] was asked about it at the airport, and he denied that the case stood in his way. “No, it is not subjudice,” he said. “If it is, we are not going to embark upon it.” He added that people were within their rights to go to court and that the government was within its own rights to promote development.#nt[1]

#nh[Eleven] days afterwards, on 6 June, committees of both houses called the officials in. The acting head of #nh[Nigeria] Air, #nh[Captain] Dapo #nh[Olumide], told the #nh[Senate] committee that the aircraft had been a legitimate charter from #nh[Ethiopian] #nh[Airlines] and that it had gone back.#nt[18]

The permanent secretary, #nh[Emmanuel] #nh[Meribole], told the #nh[House] committee that the airline did not yet hold an operating certificate and that no more than 3.8 billion naira had been spent since 2017. #nh[Rowland] #nh[Iyayi], who represented the private airlines, alleged that the project had swallowed about 85 billion naira, which he said was the sum voted for it in budgets.#nt[2] Part of the gap may lie between money voted and money spent, but I found no audit that settles it.

The chairman of the #nh[House] committee, #nh[Nnolim] #nh[Nnaji], called the unveiling a fraud.#nt[2] The written resolution found the exercise “highly opaque, shrouded in secrecy, shoddy and capable of ridiculing and tarnishing the image of #nh[Nigeria] before the international community”. It asked for the project to stop and for those involved to be prosecuted. #nt[18]

The unveiling, #nh[Sirika] answered on television the following #nh[Sunday], had been the decision of the owners of the airline, as part of their marketing. He had been invited and he went.#nt[19] More than two years later he said that the full budget had been five billion naira, of which three billion was released. He denied that there had been any fraud and said that he had not gained from the project.#nt[20]

#section[In court]

#flushp[Two courts have since dealt with it.]

In the civil case, on 5 #nh[August] 2024, #nh[Justice] #nh[Ambrose] #nh[Lewis]\-#nh[Allagoa] of the #nh[Federal] High #nh[Court] in #nh[Lagos] ruled for the private airlines. He declared the sale of the 49 percent stake to #nh[Ethiopian] #nh[Airlines] null and void and said the plan for the carrier should be halted. He refused the two billion naira in damages that the airlines had asked for.#nt[16]

The other case is criminal, and it is about contracts. It opened on 9 May 2024, when the #nh[Economic] and #nh[Financial] #nh[Crimes] #nh[Commission] brought #nh[Sirika] before the High #nh[Court] of the #nh[Federal] #nh[Capital] #nh[Territory] with his daughter #nh[Fatima], her husband #nh[Jalal] #nh[Hamma] and a company, Al #nh[Buraq] #nh[Global] #nh[Investment]. They pleaded not guilty to six counts and were given bail.#nt[21,22] The prosecution says that he used his office to steer a contract of 1.5 billion naira, for work at the airport in #nh[Katsina], to Al #nh[Buraq]. It says he steered another of 1.3 billion naira, for advice on starting #nh[Nigeria] Air, to #nh[Tianaero] #nh[Nigeria] #nh[Limited], the firm of a friend, #nh[Gabriel] #nh[Tilmann].#nt[22] A separate trial concerns contracts said to be worth 19.4 billion naira and involves his brother #nh[Ahmad] and two companies, #nh[Enginos] #nh[Nigeria] #nh[Limited] and #nh[Samahah] #nh[Integrated] #nh[Investment] #nh[Limited]. All the defendants have pleaded not guilty to its ten counts.#nt[23,24] In that trial prosecution witnesses were still in the box on 17 #nh[December] 2026, and it resumes in #nh[March] 2027.#nt[24]

No charge asks the court to decide whether the unveiling in #nh[Abuja] was a fraud, but the unveiling came up all the same. On 10 June 2026 an investigator, #nh[Christopher] #nh[Odofin], read out part of what he said was the agreement with #nh[Ethiopian] #nh[Airlines], signed on 24 May 2023, five days before the government left. The aircraft was to stand at #nh[Abuja] for “static display of #nh[Nigeria] Air livery”. It would leave early on 29 May. “The chartered flight will be operated by the #nh[Ethiopian] #nh[Airlines] crew in #nh[Ethiopian] #nh[Airlines] uniform.” The #nh[Nigerian] side “may put together local models who will be in #nh[Nigeria] Air uniforms to pose for ceremonial pictures”.#nt[25] The agreement does not match the account given in 2023, which had the aircraft gone by 27 May. The document was read by a witness for the prosecution, and the defence has not yet called its case.

The defence has had some success with the evidence, since in #nh[April] the judge refused to admit statements that the daughter of #nh[Sirika] and her husband had made to investigators, because the law had not been followed when they were taken.#nt[25] In #nh[November], under questioning, #nh[Odofin] agreed that he had not known there was money for a national carrier in the budget of 2017.#nt[26]

The prosecution closed its case on 15 #nh[December] 2026 after 13 witnesses. The next hearing is fixed for 4 #nh[February] 2027, when the defence may call its own witnesses or ask the judge to rule that there is no case to answer. All the defendants deny all the charges.#nt[22] As this book closes there is no verdict.

#section[After the unveiling]

#flushp[#nh[Festus] #nh[Keyamo], who followed #nh[Sirika] as minister, suspended the project in #nh[August] 2023.#nt[16] The following May he told reporters what he thought of it. “It was only painted #nh[Nigeria] Air. It was #nh[Ethiopian] #nh[Airlines] trying to flag our flag.”#nt[27]]

The idea has not gone away, and in #nh[February] 2026 #nh[Keyamo] said that it remained open. “#nh[However], the FG will not invest in such a venture,” he added.#nt[28]

The workers of #nh[Nigeria] #nh[Airways], whose story is told in #nh[Chapter] 3, waited through every one of these attempts. In #nh[September] 2026 the finance minister announced 18 billion naira in benefits for 2,700 of them, and apologised for the delay.#nt[29]

#nh[Later] that year, at a conference in #nh[Lagos], #nh[Harold] #nh[Demuren], the former head of the regulator, called for a new national carrier, professionally managed and backed by political will.#nt[30] On 7 #nh[December] #nh[Keyamo] said on television that private investors could apply. A government commission would test whether they had the money, and the name of #nh[Nigeria] #nh[Airways] would be made available to those who qualified.#nt[31,30] The government would not run one itself. “Who will authorise the pilot to take off when the minister has not come?” he asked.#nt[30]

#chapter([18], [A Nigerian Century in the Air])

#flushp[#lead[THE CONTROLLERS, WHO COULD] not get out, had guided aircraft into the busiest airport in #nh[Nigeria] from a tower that stood on top of the old international terminal at #nh[Lagos], and on the afternoon of #nh[Monday] 23 #nh[February] 2026 the building beneath them filled with smoke. “#nh[There] are roughly 10 people trapped at the control tower on the 6th floor and we are making efforts to get them to safety,” an airport official, whom the ministry of information did not name, told reporters. At a quarter past five a helicopter circled the building, and nobody on the ground seemed to know what it was there to do.#nt[1]]

The number turned out to be 14, and when a crane was brought up to the tower all of them were taken off alive. Six people were hurt. The first finding of the fire service was that the fire had begun in a computer room on the first floor.#nt[2]

The sky over #nh[Lagos] was closed that afternoon. #nh[Farouk] Umar, who runs the #nh[Nigerian] #nh[Airspace] #nh[Management] #nh[Agency], went to look at the damage two days later. “The fire has affected our air to ground communication completely,” he said. #nh[Flights] bound for #nh[Lagos] had been stopped because there had been no other choice.#nt[3] What kept the airport open now was backup equipment carried in from elsewhere.#nt[4]

The controllers moved to the tower of the airport fire station. A mobile control tower was to follow, and the agency had not expected it to take three weeks. It took until 18 #nh[March], because the concrete platform it was to stand on had to set.#nt[3]

#nh[Nobody] died. The fire had taken away the voices of the controllers, and their screens were already in question.

#section[The screens]

#flushp[TRACON, the radar network that covers #nh[Nigeria], was approved by the federal cabinet in #nh[April] 2003 and was meant to take 36 months. It took seven years, and in that time there were seven ministers of aviation and seven project teams.#nt[5,6,7] It was bought from the #nh[French] company #nh[Thales] for 66.5 million euros and opened in 2010, with an expected life of ten years. The support contract ended in 2014 and was not renewed.#nt[8,9] Four years later ThisDay reported that stations at Kano and #nh[Talata] #nh[Mafara] had been stripped to keep others going. The agency denied that the network had broken down, and said that it was working well and that spare parts were bought regularly.#nt[8,9] By 2026 the network was in its sixteenth year. “The components are becoming obsolete with no spare parts,” Umar said. “The airspace is at risk of losing surveillance service.”#nt[10]]

When radar fails controllers go back to an older method, in which pilots report where they are by radio and are kept a long way apart. That is slow, and it leaves more to memory and to the quality of the radio.#nt[10]

In #nh[April] the #nh[Nigerian] Air #nh[Traffic] #nh[Controllers] #nh[Association] said that it could no longer guarantee the safety of the airspace, given the state of the equipment and the conditions of work. The #nh[Nigerian] #nh[Airspace] #nh[Management] #nh[Agency] replied that the airspace was safe, but it did not claim that the radar was modern. It said the system was out of date and that a replacement was on the way. In the meantime another system had begun to be installed as a backup, in which each aircraft broadcasts its own position.#nt[11] The #nh[National] #nh[Association] of Air #nh[Traffic] #nh[Engineers], whose members maintain the equipment, sided with the agency and said the concerns raised by the controllers were “uncalled for”.#nt[12]

By #nh[September] no contract had been announced, and I have found no report of one since. ThisDay reported that the agency had settled on a #nh[Spanish] supplier, #nh[Indra], and that some of its own staff believed the #nh[French] system could have been upgraded for less. The same report described a landing system for very poor visibility, bought for #nh[Lagos] and #nh[Abuja] in 2019 at a cost of 7.58 billion naira so that the harmattan dust would no longer close the airports at #nh[Christmas]. The lights and the uninterrupted power that it depends on were never provided, and it has not been used.#nt[13]

#section[The score]

#flushp[In the middle of all this #nh[Nigeria] sat an examination, and did very well.]

In 2023 inspectors from the #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization] had given the country 70.12 percent.#nt[14] For the part that measures how well a state watches its airlines from day to day, the mark was 42.22 percent.#nt[15] The #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] went through the failures one at a time. In #nh[April] 2026 a team from the organization came back for a week to check, and on 22 #nh[April] the new figure was read out in #nh[Abuja]. It was 91.45 percent. The director general, #nh[Chris] #nh[Najomo], noted that it had still to pass a further review inside the organization.#nt[14]

The mark was won by tedious work. What it measures is the laws, procedures, people and records that a government can show to a visitor.

#nh[About] the inspectors behind the score, the trade journal #nh[Aviation] #nh[Metric] reported this year that the authority was desperately short of them, that senior pilots would have to take a pay cut of 60 to 70 percent to join, and that airlines hired away the young ones once they were trained.#nt[16] By #nh[October] the staff unions said that training for the year had been halted. The authority blamed late budgets and debts owed by the airlines. A mark like this one, said #nh[Gbenga] #nh[Onitilo], an analyst quoted in the same report in #nh[Leadership], shows that corrections have been made, and only time shows whether they last. The same analyst stressed that the allegations had not been proved.#nt[15]

#section[The passengers]

#flushp[#nh[About] 17.9 million passengers used #nh[Nigerian] airports in 2025, by the report of the #nh[Federal] #nh[Airports] #nh[Authority], and some 13.1 million of them travelled inside the country.#nt[17] The head of the same authority has given a different total of more than 18.8 million.#nt[18] #nh[Because] airports do the counting, a traveller from #nh[Lagos] to #nh[Abuja] can appear in the figures twice, once at each end. By a count in ThisDay the country had already reached 18.1 million in 2019.#nt[19]]

Set beside that the forecast for people. The #nh[United] #nh[Nations] estimates that #nh[Nigeria] had 232.7 million inhabitants in 2024 and projects 359.2 million by 2050.#nt[20] The airports handled 16.9 million passengers in 2024. If #nh[Nigerians] in 2050 flew exactly as rarely as they did then, the airports would still have to handle about 26 million a year, by a sum of my own.#nt[17,20]

#nh[Boeing], which sells aircraft and is more confident, expects passenger traffic in #nh[Africa] to grow by nearly 6 percent a year until 2045 and the number of airliners to rise from 755 to 1,625. It says the continent will need 22,000 more pilots and 25,000 more technicians.#nt[21] #nh[Boeing] has aircraft to sell, but if it is even half right, #nh[Nigeria] will need many more of the inspectors it cannot now recruit.

#section[The open sky]

#flushp[Much of that growth may be carried by airlines from somewhere else, although the traffic can run the other way. On 30 #nh[March] 2024 Air #nh[Peace], a private #nh[Nigerian] airline, began flying from #nh[Lagos] to #nh[London] #nh[Gatwick].#nt[22]]

In 2018 the #nh[African] #nh[Union] launched the #nh[Single] #nh[African] Air #nh[Transport] #nh[Market], usually called SAATM. The idea is that an #nh[African] airline should be able to fly between any two #nh[African] cities without a separate treaty for each route. By early 2026, 38 of the 55 member states had signed the commitment, but only 26 had signed the document that puts it into effect. #nh[Nigeria] was among 18 that volunteered to go first, but #nh[Nigerian] airlines complain of high fees and slow permits when they try to fly to their neighbours.#nt[23]

The scale of the competition explains the unease in #nh[Lagos]. #nh[Ethiopian] #nh[Airlines] alone carried 20.7 million passengers in the year to July 2026.#nt[24] That is more than the whole number who passed through the airports of #nh[Nigeria] in 2025. The two counts are not made in the same way, but the gap is plain.

In Lome in June 2026 #nh[Festus] #nh[Keyamo] made a promise with a date on it. “Over the next 24 months, #nh[Nigeria] will streamline permits for #nh[African] carriers, align air agreements,” he said, and West #nh[Africa] would come to be treated as a single domestic market. “The real test of our success is no longer how many declarations we adopt, but how many #nh[African] routes we open,” he added.#nt[25] The 24 months end in June 2028.

#section[Who will do the work]

#flushp[#nh[Women], who are half the country, are almost missing from the cockpit. In 2015 there were reported to be 127 women among the 2,958 licensed pilots.#nt[26] In 2017 a document from the regulator showed 107 among 2,673 active pilots, or 4 percent.#nt[27] The president of the #nh[Nigerian] chapter of #nh[Women] in #nh[Aviation] #nh[International], #nh[Rejoice] #nh[Ndudinachi], said in June 2026 that girls are held back by the price of training, by the lack of scholarships, by shift work and by the scarcity of women to learn from.#nt[28]]

#nh[Young] men too are kept out by the price. In the control rooms there has been some movement. The airspace agency says that about 40 new controllers have graduated and 30 more are in training.#nt[11] The engineers say that nearly all the controllers who had retired have been hired back on contract.#nt[12] Read together, those statements describe a profession in which the old hold a place until the young arrive.

The median #nh[Nigerian] is 18 years old.#nt[20] The people who will keep the aircraft of 2050 apart from one another are, most of them, already born.

#section[Benin City, 23 July 2026]

#flushp[The most recent evidence I have is a report of 33 pages published in #nh[August] 2026.#nt[29] It is a preliminary report on one landing, and it cannot stand for a whole industry, but it was made by the people, the rules and the airports that #nh[Nigeria] has now.]

On #nh[Thursday] 23 July an #nh[Embraer] 170 of #nh[Enugu] Air left #nh[Lagos] for #nh[Benin] City. It was #nh[Flight] 4264, with 63 passengers and five crew. The airline had been founded the year before and had held its certificate for four months. The captain was 41 and had flown more than 7,000 hours, of them 86 on this type of aircraft. The first officer, who was 35, was flying. The briefing before the descent mentioned that the automatic brakes did not work and that they would have to brake by foot.#nt[29]

It was raining at #nh[Benin], and the screen that should have shown the tower the current weather was out of order, and the last official report supplied to the controller was nearly an hour old by the time of the landing. The tower told the crew that the approach from the other end of the runway looked better. They acknowledged and carried on. The tower told them that the runway was wet. What it did not give them was the coded measure of how slippery it was, which international practice now provides for.#nt[29]

The aircraft came over the start of the runway at about 93 feet, with a wind of 12 knots behind it. It touched down 1,641 metres along a runway 2,400 metres long. At 2.54 in the afternoon the captain called for maximum reverse. Six seconds later the cockpit recorder picked up voices and a loud noise.#nt[29]

The #nh[Embraer] ran off the end, broke through the approach lights and struck two blocks of concrete. They had been the base of a landing aid that was no longer in use, and nobody had taken them away. The nose wheel was torn off, then the right main wheels, then the left. The aircraft slid on its belly and its engines and stopped 325 metres past the end of the runway.#nt[29]

At Port #nh[Harcourt] in #nh[December] 2005 an airliner of #nh[Sosoliso] #nh[Airlines] came down beside the runway and hit a concrete drain. It broke up and burned, and 108 people died. The report on that crash called the drain “badly located” and said that it “poses a real danger to aircraft”.#nt[30] #nh[Another] airliner had met such a drain ten years before that. On 24 June 1995 a #nh[Tupolev] of #nh[Harka] Air landed long at #nh[Lagos] in heavy rain, ran off the end and hit a concrete culvert 500 metres beyond it, and 16 of the 80 people aboard were killed.#nt[31]

At #nh[Benin] the fuselage held, and there was no fire. The fire service had already been placed on standby because of the weather, and it came. The slide opened at the back door on the left, and 63 passengers and five crew went down it. When they were counted, there were 68. None of them was hurt.#nt[29] The speeds and the angles were different, and luck had a part in it.

The two flight recorders were read at the laboratory of the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau] in #nh[Abuja] four days later.#nt[29] The director general, Alex #nh[Badeh], had promised a preliminary report within 30 days,#nt[32] and it was in the newspapers on the twenty ninth.#nt[33] It does not name a cause. It says that the investigation continues.#nt[29]

It also lists what was wrong at the airport that day. A radio beacon was out of service, and so was the rotating light that marks the field. The weather screen in the tower was dead. An unfinished building blocked the view of the controller to the very end of the runway where the aircraft ran off. And there was the concrete.#nt[29]

At Muan in #nh[South] #nh[Korea], 19 months before, a Jeju Air #nh[Boeing] 737 that had landed on its belly hit a concrete mound that carried a landing aid, and 179 people died. The cause of that crash has not been settled.#nt[34,35]

More than twenty years separate the drain at Port #nh[Harcourt] from the blocks at #nh[Benin]. In that time #nh[Nigeria] built a bureau that can read recorders in #nh[Abuja] and publish its first facts inside a month. The concrete was still in the grass.

The report makes four recommendations, to be acted on at once. The first has the number A\-2026\-039. It asks the regulator to make sure that the airports authority removes the blocks.#nt[29]

I am finishing this book on 23 #nh[December] 2026, five months to the day after the landing.#nt[29] I have looked for a public statement that the concrete is gone, and I have not found one.

#chapter([], [Questions Still Open], kicker: [Afterword])

#flushp[#lead[SOME OF THE QUESTIONS] left in this book could be settled by somebody opening a drawer. What did the panel on the #nh[Hercules] at #nh[Ejigbo] report?#nt[1] What did the civilian investigators tell the air force about the King Air crash at #nh[Kaduna] that killed #nh[General] #nh[Attahiru] in May 2021?#nt[2] Will the findings on the ATR 42 lost at #nh[Igbokoda] be published?#nt[3] How many people died on the ground in Kano when the EAS jet fell there in 2002?#nt[4,5] #nh[Which] of its former workers does #nh[Nigeria] #nh[Airways], an airline that no longer exists, still owe?#nt[6]]

Two lists would answer much of the rest, and each would fit on a web page. One is the names of the former workers of #nh[Nigeria] #nh[Airways], with sums and dates. The other is every safety recommendation made in #nh[Nigeria], the body it was sent to, the date, and what was done. #nh[Anthony] #nh[Awunor], a columnist of the #nh[Nigerian] #nh[Tribune], asked for almost exactly that in #nh[December] 2026.#nt[7] The #nh[Freedom] of #nh[Information] Act has been in force since 2011, and any citizen can use it, although the #nh[Media] #nh[Rights] #nh[Agenda], whose attempt is described in #nh[Chapter] 15, failed.#nt[8]

#chapter([], [How This Book Was Made], kicker: [])

#section[The order of trust]

#flushp[#lead[THE FACTS HERE DO] not all weigh the same. I put official accident reports first, because their authors had the wreckage, the recordings and the files in front of them. Laws and court records come next. #nh[After] them come reports written by journalists at the time, and then memoirs, columns and later retellings. #nh[Where] two sources conflict, the text either follows the higher one or tells the reader about the conflict.]

For several of the worst accidents an official report could be read directly, in whole or in large part. That is so for #nh[Jeddah], for the ADC crashes of 1996 and 2006, for Kano in 2002, for #nh[Bellview], #nh[Sosoliso] and Dana, for #nh[Associated] #nh[Airlines], and, in a preliminary form only, for the landing at #nh[Benin] City in 2026.#nt[1,2,3,4,5,6,7,8,9]

#section[Where the ground is softer]

#flushp[I could not open the original reports on the VC10 at #nh[Lagos] in 1969 or the #nh[Boeing] 707 at Kano in 1973. #nh[Those] pages rest on accounts by others who had read them, and on newspapers of the day.#nt[10,11]]

No report on the #nh[Hercules] at #nh[Ejigbo] has ever been published. The account in #nh[Chapter] 5 leans on the military historian Nowa #nh[Omoigui], on newspapers, on the #nh[Oputa] commission and on the memoir of #nh[Ibrahim] #nh[Babangida], who was head of state. The article in #nh[Newswatch] that first set out the findings was available to me only in a summary on a public #nh[Facebook] page.#nt[12,13,14]

I have read the court rulings in this book only through the press. Two matter most. One is the 2009 ruling on the ADC crash, quoted by J. K. #nh[Randle] in BusinessDay. The other is the 2024 ruling that stopped #nh[Nigeria] Air.#nt[15,16] I do not know whether either was appealed.

The history of #nh[Nigeria] #nh[Airways] in Part One leans heavily on one book, by #nh[Tunde] #nh[Decker], which I read in a scanned copy and could not check against the archives he used.#nt[17] The list of airlines that passed the test of 2007 comes from a ThisDay report of 1 May 2007 preserved on PPRuNe, a forum for pilots.#nt[18] Some figures for the fleet, staff and debts of #nh[Nigeria] #nh[Airways], and a few dates and names elsewhere, come through #nh[Wikipedia].#nt[19] A few facts were seen only in a search result or an abstract, and the source list says so each time.

#nh[Chris] #nh[Aligbe], whose columns are used in #nh[Chapters] 3, 14 and 17, was the spokesman of #nh[Nigeria] #nh[Airways]. He was a player in the events he describes and has strong views about the ministers. #nh[American] diplomatic cables record what officials were told, which is not always what was so. The statement that no scheduled airliner has had a fatal accident since 2012 rests on a survey by The #nh[Atlantic] #nh[Digest], which is a newspaper article and not a complete census.#nt[20]

#nh[Chapter] 13 is about living people and companies who dispute what is said of them. I have put to none of them a question of my own. Each criticism is given to the person or the newspaper that made it, and where an answer was printed the answer stands beside it. Some of the dates at which small airlines closed rest on a single report. Of the six studies named there, three were open in full and the other three only through a summary or a newspaper report. The case over Arik Air was still in court when this was written.

#nh[Where] naira are turned into dollars I have used the average official rate of the year from the #nh[World] Bank. The street rate was often much worse, so the dollar figures are if anything too high.#nt[21]

#section[What is not here]

#flushp[Only photographs that are free of copyright, or whose owners have already given leave for anybody to print them, appear here, and the list at the back says which is which. That is why some of the worst days in the book have no picture. I found none that I could use of the wreck of the VC10 in 1969, of #nh[Ejigbo], of the lagoon at #nh[Ejirin] or of Kano in 2002. #nh[Where] a photograph shows an aircraft of the same type and not the one that was lost, the caption says so. The charts and diagrams were drawn for this book. The diagrams of windshear and maintenance are general explanations and do not show one particular event.]

The largest gap could still be filled. #nh[Hardly] any of the engineers who sign for aircraft are heard in these pages, because hardly any have spoken in public. The widows of #nh[Ejigbo], the retired controllers, the engineers of #nh[Nigeria] #nh[Airways] and the families of Dana have told their stories to reporters for years. They could tell more.

#chapter([], [Chronology], kicker: [Appendix A])

#tbl2([Date], [#nh[Event]], [1 #nh[November] 1925], [#nh[Aircraft] of the #nh[Royal] Air #nh[Force] land at Kano, having touched #nh[Maiduguri] earlier the same day.#nt[1]], [5 #nh[February] 1955], [A #nh[Bristol] #nh[Freighter] of the West #nh[African] #nh[Airways] #nh[Corporation] crashes near #nh[Calabar]. #nh[Thirteen] die.#nt[2]], [24 June 1956], [A BOAC #nh[Argonaut] crashes in a storm after takeoff from Kano. #nh[Thirty] two die.#nt[3]], [1 #nh[October] 1958], [The company that becomes #nh[Nigeria] #nh[Airways] begins flying.#nt[4,5]], [1 May 1961], [The government buys out its partners in the airline.#nt[4]], [5 June 1969], [A #nh[Nigerian] fighter shoots down a Red #nh[Cross] aircraft on its way to #nh[Biafra] with relief.#nt[6]], [20 #nh[November] 1969], [A VC10 of #nh[Nigeria] #nh[Airways] crashes on approach to #nh[Lagos]. All 87 aboard die.#nt[7]], [22 #nh[January] 1973], [A pilgrim charter burns on landing at Kano. The toll is 176.#nt[8]], [1 #nh[March] 1978], [A #nh[Fokker] of #nh[Nigeria] #nh[Airways] and an air force jet collide near Kano. #nh[Eighteen] die.#nt[9]], [#nh[September] 1983], [#nh[Okada] Air, owned by #nh[Gabriel] #nh[Igbinedion], begins to fly.#nt[10]], [28 #nh[November] 1983], [A #nh[Fokker] of #nh[Nigeria] #nh[Airways] crashes in fog at #nh[Enugu]. #nh[Fifty] three die.#nt[11]], [10 #nh[January] 1987], [A DC\-10 of #nh[Nigeria] #nh[Airways] burns on a training flight at #nh[Ilorin]. #nh[Nobody] dies.#nt[11]], [10 to 11 July 1991], [#nh[Nationair] #nh[Flight] 2120 is flown to #nh[Jeddah] on soft tyres and burns the next morning with 261 aboard.#nt[12]], [26 #nh[September] 1992], [An air force #nh[Hercules] falls into a swamp at #nh[Ejigbo], #nh[Lagos]. #nh[Databases] give 159 dead.#nt[13]], [25 #nh[October] 1993], [Four young men hijack a #nh[Nigeria] #nh[Airways] #nh[Airbus] to #nh[Niamey]. One member of the crew dies when it is stormed.#nt[14]], [24 June 1995], [A #nh[Tupolev] of #nh[Harka] Air overruns at #nh[Lagos]. #nh[Sixteen] die.#nt[15]], [13 #nh[November] 1995], [A #nh[Boeing] 737 of #nh[Nigeria] #nh[Airways] burns on landing at #nh[Kaduna]. #nh[Eleven] die.#nt[11]], [7 #nh[November] 1996], [ADC #nh[Flight] 086 dives into the #nh[Lagos] lagoon. All 144 aboard die.#nt[16]], [#nh[January] 2000], [The #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] dates its history from this month.#nt[17]], [4 May 2002], [EAS #nh[Flight] 4226 crashes into the #nh[Gwammaja] district of Kano.#nt[18]], [17 #nh[April] 2003], [An #nh[Airbus] in the colours of #nh[Nigerian] #nh[Global] arrives in #nh[Nigeria].#nt[19]], [May 2003], [The federal cabinet orders the liquidation of #nh[Nigeria] #nh[Airways].#nt[20]], [22 #nh[October] 2005], [#nh[Bellview] #nh[Flight] 210 crashes at Lisa. All 117 aboard die.#nt[21]], [10 #nh[December] 2005], [#nh[Sosoliso] #nh[Flight] 1145 burns at Port #nh[Harcourt]. The dead number 108.#nt[22]], [17 #nh[September] 2006], [An air force #nh[Dornier] hits a hill in #nh[Benue] #nh[State]. #nh[Thirteen] die.#nt[23]], [29 #nh[October] 2006], [ADC #nh[Flight] 053 crashes after takeoff from #nh[Abuja]. #nh[Ninety] six die.#nt[24]], [14 #nh[November] 2006], [The #nh[Civil] #nh[Aviation] Act takes effect.#nt[25]], [30 #nh[April] 2007], [#nh[Airlines] must show new capital. #nh[Thirteen] pass and seven lose their licences.#nt[26]], [#nh[March] 2010], [The #nh[Central] Bank sets up a fund of 300 billion naira for power companies and airlines.#nt[27]], [23 #nh[August] 2010], [#nh[Nigeria] is granted #nh[Category] 1 by the #nh[United] #nh[States].#nt[28]], [3 June 2012], [Dana Air #nh[Flight] 992 crashes at Iju #nh[Ishaga], #nh[Lagos]. The report counts 153 dead aboard and six on the ground.#nt[29]], [10 #nh[September] 2012], [Air #nh[Nigeria], once #nh[Virgin] #nh[Nigeria], closes.#nt[30]], [15 #nh[December] 2012], [A Navy helicopter crashes in #nh[Bayelsa] #nh[State]. #nh[Governor] #nh[Yakowa], #nh[General] #nh[Azazi] and four others die.#nt[31]], [16 #nh[February] 2013], [The reports on #nh[Bellview] and ADC 053 are released.#nt[32]], [#nh[March] 2013], [#nh[Harold] #nh[Demuren] is removed as head of the regulator.#nt[33]], [3 #nh[October] 2013], [A charter of #nh[Associated] #nh[Airlines] crashes at #nh[Lagos]. #nh[Sixteen] die.#nt[34]], [12 #nh[August] 2015], [A #nh[Bristow] helicopter falls into the #nh[Lagos] lagoon. Six die.#nt[35]], [9 #nh[February] 2017], [The state debt agency takes over Arik Air.#nt[36]], [13 #nh[March] 2017], [The final report on Dana 992 is published.#nt[37]], [21 May 2021], [An air force aircraft crashes at #nh[Kaduna]. #nh[General] #nh[Attahiru] and ten others die.#nt[38]], [#nh[September] 2022], [#nh[Nigeria] drops off the #nh[American] list, because no #nh[Nigerian] airline had flown there for two years.#nt[39]], [5 #nh[August] 2024], [A #nh[Federal] High #nh[Court] voids the #nh[Nigeria] Air sale.#nt[40]], [24 #nh[October] 2024], [An #nh[Eastwind] #nh[Aviation] helicopter crashes in the #nh[Bight] of #nh[Bonny]. #nh[Eight] die.#nt[41]], [#nh[April] 2026], [An international mission scores #nh[Nigerian] oversight at 91.45 percent, subject to review.#nt[42]], [23 July 2026], [An #nh[Enugu] Air jet overruns at #nh[Benin] City. All 68 aboard are unhurt.#nt[43]], [5 #nh[October] 2026], [An air force ATR 42 crashes at #nh[Igbokoda]. All 25 aboard die.#nt[44]])

#chapter([], [The Institutions], kicker: [Appendix B])

#entry[#strong[The regulator.] The #nh[Nigerian] #nh[Civil] #nh[Aviation] #nh[Authority] licenses pilots, airlines and aircraft, and can ground them. It lives on a share of a five percent charge on tickets and gets nothing from the federal budget.#nt[45]]

#entry[#strong[The investigator.] #nh[Crashes] were once investigated by a unit inside the ministry. The Act of 2006 turned it into the #nh[Accident] #nh[Investigation] #nh[Bureau].#nt[25] In 2022 it became the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau] and took on trains, ships and roads.#nt[46] It cannot look into a military crash without a written request from the armed forces.#nt[47]]

#entry[#strong[The airspace agency.] The #nh[Nigerian] #nh[Airspace] #nh[Management] #nh[Agency] runs the control towers, the radar and the radios.#nt[48]]

#entry[#strong[The airports authority.] The #nh[Federal] #nh[Airports] #nh[Authority] of #nh[Nigeria] is responsible for terminals, runways and the airport fire service.#nt[49]]

#entry[#strong[The emergency agency.] The #nh[National] #nh[Emergency] #nh[Management] #nh[Agency] coordinates the response to disasters. A national body of that kind was one of the recommendations made after the ADC crash of 1996.#nt[16]]

#entry[#strong[The ministry.] The minister of aviation sets policy and has often had a hand in who runs the agencies. #nh[Chapter] 12 follows what that has meant for the head of the regulator.]

#entry[#strong[The international bodies.] The #nh[International] #nh[Civil] #nh[Aviation] #nh[Organization], known as ICAO, belongs to the #nh[United] #nh[Nations]. It writes the standards and checks how well each state supervises its own industry.#nt[50] The #nh[Federal] #nh[Aviation] #nh[Administration] is the #nh[American] regulator. It assesses other states too, and a pass is called #nh[Category] 1.#nt[51]]

#chapter([], [Glossary], kicker: [Appendix C])

#entry[#strong[A check, C check, D check.] #nh[Layers] of planned maintenance, from light and frequent to heavy and rare. See #nh[Chapter] 14.]

#entry[#strong[Aileron.] The hinged panel near the tip of each wing that rolls the aircraft to the left or the right.]

#entry[#strong[AMCON.] The #nh[Asset] #nh[Management] #nh[Corporation] of #nh[Nigeria], a state company created to take over the bad debts of the banks and collect them. See #nh[Chapter] 13.]

#entry[#strong[Annex 13.] The international rules for investigating accidents.#nt[52] See #nh[Chapter] 15.]

#entry[#strong[Approach.] The last part of a flight, when the aircraft lines up with the runway and comes down towards it.]

#entry[#strong[Balance.] How the weight in an aircraft is spread from front to back. See #nh[Chapter] 5.]

#entry[#strong[Category 1.] The passing grade given by the #nh[American] regulator to a country and not to an airline. It allows the airlines of that country to apply to fly to the #nh[United] #nh[States] with their own aircraft.#nt[51,53]]

#entry[#strong[Charter.] An aircraft hired for a particular job. The pilgrim flights in #nh[Chapters] 2 and 4 were charters.]

#entry[#strong[Checklist.] A written list that pilots read aloud and follow, in ordinary flying and in emergencies. See #nh[Chapter] 10.]

#entry[#strong[Cockpit voice recorder.] The device that records what is said on the flight deck. A second recorder stores data such as speed and height. #nh[Together] they are often called the black box.]

#entry[#strong[Credence good.] #nh[Something] whose quality the buyer cannot judge even after using it. The safety of a flight is one.#nt[54]]

#entry[#strong[Crew resource management.] #nh[Training] that teaches a crew to share what they know and to speak up. See #nh[Chapter] 10.]

#entry[#strong[Culvert.] A drain, usually of concrete. One beside the runway broke open the #nh[Sosoliso] jet in 2005.#nt[22]]

#entry[#strong[Decision speed.] The speed on the runway, called V1 by pilots, after which a crew must take off and can no longer safely stop. See the pages before #nh[Chapter] 1.]

#entry[#strong[Flaps.] #nh[Panels] that extend from the back of the wing at takeoff and landing, so that the aircraft can fly slowly without falling.]

#entry[#strong[Go around.] To give up a landing, climb away and try again.]

#entry[#strong[Harmattan.] The dry wind that carries dust off the #nh[Sahara] and can hide a runway.]

#entry[#strong[Knot.] A measure of speed used at sea and in the air, a little under two kilometres an hour.]

#entry[#strong[Mayday.] The international distress call.]

#entry[#strong[Microburst.] A small and violent downward rush of air under a storm. It gives an aircraft a headwind first and then takes it away.#nt[55]]

#entry[#strong[Minimum height.] The published height at which a crew must see the runway or climb away. See #nh[Chapter] 8.]

#entry[#strong[Overrun.] What happens when an aircraft runs off the far end of the runway.]

#entry[#strong[Radar.] #nh[Equipment] that lets a controller see aircraft on a screen.]

#entry[#strong[Receivership.] A legal state in which control of a company in debt is taken from its owners and given to somebody appointed to recover the money. See #nh[Chapter] 13.]

#entry[#strong[Safety management system.] The way an airline is required to look for its own dangers and deal with them before they cause an accident. See #nh[Chapter] 12.]

#entry[#strong[Separation.] The least distance, up and down or across the ground, that controllers must keep between aircraft. See #nh[Chapter] 6.]

#entry[#strong[Spoilers.] #nh[Panels] that rise from the top of the wing to destroy its lift and help an aircraft slow down.]

#entry[#strong[Stall.] The sharp loss of lift when a wing meets the air at too steep an angle. It has nothing to do with the engines stopping. See #nh[Chapters] 6 and 9.]

#entry[#strong[TCAS.] A device in the cockpit that listens for other aircraft and tells the pilots how to avoid them.#nt[16]]

#entry[#strong[Technical log.] The book in which pilots write down what is wrong with an aircraft and engineers write what they did about it.]

#entry[#strong[Thrust reverser.] The device that turns the push of an engine forward to slow the aircraft after landing.]

#entry[#strong[TRACON.] The national radar network, taken into use at #nh[Lagos] in 2009 and commissioned in 2010.#nt[56,57]]

#entry[#strong[Windshear.] A sudden change in the speed or direction of the wind over a short distance. See #nh[Chapter] 9.]

#chapter([], [The Photographs], kicker: [Appendix D])

#flushp[Each photograph is listed here with its owner and the terms on which it is used. All were converted to black and white for printing, and some were cropped. #nh[Nothing] else was changed. The numbers at the end lead to the page of the picture on #nh[Wikimedia] #nh[Commons], at commons.wikimedia.org, where the original can be seen.]

#entry[#strong[Free of copyright.] The Emir of Kano, and the two emirs, #nh[December] 1930, #nh[Walter] #nh[Mittelholzer], ETH #nh[Library], #nh[Zurich] (?curid\=50746267 and ?curid\=50746281). The wing of the #nh[Bristol] #nh[Freighter], 1955, #nh[Government] of the #nh[Federation] of #nh[Nigeria] (?curid\=175111023). #nh[Cabin] crew at #nh[Schiphol], 1962, Jac. de Nijs, #nh[Anefo], #nh[National] #nh[Archives] of the #nh[Netherlands], released under CC0 (?curid\=74099375).]

#entry[#strong[From published accident reports.] The crater at Lisa (?curid\=112433812), the field near #nh[Abuja] (?curid\=112407977), the tail of flight 992 (?curid\=115626608) and its two recorders (?curid\=115835276), #nh[Accident] #nh[Investigation] #nh[Bureau], #nh[Nigeria], now the #nh[Nigerian] #nh[Safety] #nh[Investigation] #nh[Bureau]. The reports say that readers may copy and reprint them if the bureau is named as the source.]

#entry[#strong[Creative Commons, earlier versions.] The #nh[Argonaut] (?curid\=6019572) and the #nh[Boeing] 707 of Alia (?curid\=31266053), RuthAS, BY 3.0. #nh[Nigeria] #nh[Airways] at #nh[Calabar] (?curid\=7438737), RuthAS, BY\-SA 3.0. The #nh[Airbus] 5N\-AUH (?curid\=26983839), #nh[Pedro] Aragão, BY\-SA 3.0. The #nh[Boeing] 707 at #nh[Dublin] (?curid\=11574124), #nh[Ardfern], BY\-SA 3.0. The C\-130 (?curid\=36411023), Bob #nh[Adams], BY\-SA 2.0. #nh[Bellview] at #nh[Lagos] (?curid\=5694204), oneVillage #nh[Initiative], BY\-SA 2.0. The DC\-9 at #nh[Zurich] (?curid\=26738236), Aero #nh[Icarus], BY\-SA 2.0.]

#entry[#strong[Creative Commons, version BY\-SA 4.0.] The DC\-8 at #nh[Gatwick] (?curid\=171702874), #nh[Lewis] #nh[Grant]. The memorial garden (?curid\=149174014), #nh[Taoheedah]. The ATR 42 (?curid\=201179412), Tom #nh[Kowalski].]

The words of the licences are at creativecommons.org\/licenses, under by\/3.0, by\-sa\/2.0, by\-sa\/3.0 and by\-sa\/4.0. #nh[Anyone] may copy these photographs on the same terms, and nothing in the copyright notice of this book takes that right away. The photographers have not endorsed the book.

#chapter([], [Acknowledgments], kicker: [])

#flushp[#lead[THIS BOOK STANDS ON] the work of other people. It could not exist without the investigators who wrote the reports, including those whose work was left unpublished for years, or without the #nh[Nigerian] reporters who went to #nh[Ejigbo] and Lisa and #nh[Gwammaja] and Iju #nh[Ishaga] and wrote down what they saw. It owes a great deal to the survivors and the families who agreed to speak in public about the worst day of their lives, and who kept speaking when nobody in authority was listening.]

Any mistakes that remain are my own. The sources are listed so that readers can find them.

#chapter([], [Sources by Chapter], kicker: [])
#srcs[

#srchead[Front matter]
#src(1, [Associated Press in the Los Angeles Times, “Nigeria Military Plane Crashes; All 163 Aboard Die”, 28 September 1992. #url("https://www.latimes.com/archives/la-xpm-1992-09-28-mn-120-story.html")])
#src(2, [Human Rights Violations Investigation Commission (Oputa Panel), Report, Volume Four, Petitions No. 725 and No. 122. #url("https://atjhub.csvr.org.za/wp-content/uploads/2021/08/Oputa-Panel-Report-Volume-4.pdf") (pages 24 to 25, 311 to 313 and 321 to 322)])
#src(3, [Reuters, “Nigerian military aircraft crashes, killing 25”, 5 October 2026, updated 6 October 2026. #url("https://www.reuters.com/world/africa/nigerian-military-helicopter-carrying-32-passengers-crew-members-crashes-2026-10-05/")])
#src(4, [The Nation (Nigeria), “Tragedies of the year: Deaths of 37 alleged illegal miners; Igbokoda NAF air crash”, 13 December 2026. #url("https://thenationonlineng.net/tragedies-of-the-year-deaths-of-37-alleged-illegal-miners-igbokoda-naf-air-crash")])
#src(5, [Erizia Rubyjeana, Arise News, “NAF Names 25 People Killed In ATR 42 Crash In Ondo”, 7 October 2026, giving the air force statement of 6 October. #url("https://www.arise.tv/naf-names-25-people-killed-in-atr-42-crash-in-ondo/") (initials are placed before surnames here)])
#src(6, [Falmata Daniel, Premium Times, “EFCC Closes Case Against Sirika in Aviation Corruption Trial, Sets Stage for Defence to Open”, 17 December 2026, carried by allAfrica. #url("https://allafrica.com/stories/202612180117.html")])
#src(7, [Kayode Lawal, Daily Post, “Hadi Sirika trial: My testimony based on documents”, 17 December 2026. #url("https://dailypost.ng/2026/12/17/my-evidence-on-hadi-sirikas-trial-based-on-documents-not-personal-accounts-efcc-witness-admits-in-court")])
#src(8, [Olusegun Koiki, The Guardian (Nigeria), “Nigeria Airways retirees, PICA begins verification of next\-of\-kin claims”, 30 October 2026. #url("https://guardian.ng/saturday-magazine/travel-a-tourism/nigeria-airways-retirees-pica-begins-verification-of-next-of-kin-claims")])
#src(9, [Presidency of Civil Aviation, Kingdom of Saudi Arabia, report on “McDonnell\-Douglas DC\-8\-61, C\-GMXQ, accident at King Abdulaziz International Airport, Jeddah, Saudi Arabia, on 11 July 1991”, as released in an ICAO Circular (93 pages, names of personnel removed by ICAO). #url("https://asn.flightsafety.org/reports/1991/19910711_DC86_C-GMXQ.pdf") (history of flight 1.1, personnel 1.5, maintenance during the deployment 1.6.2.4, radio log 1.9.2, identification 1.13.2, tyre tests 1.16.3 and 1.16.4, contracts 1.17.8.1, Transport Canada surveillance 1.17.10, analysis 2.1 to 2.3, findings 3.2, recommendations 4)])
#src(10, [Olusegun Koiki, The Guardian (Nigeria), “Presidential approval for payment of N36b to Nigeria Airways ex\-workers missing”, 26 June 2026. #url("https://guardian.ng/news/presidential-approval-for-payment-of-n36b-to-nigeria-airways-ex-workers-missing")])
#src(11, [Olusegun Koiki, The Guardian (Nigeria), “Nigeria Airways, 23 years of waiting for 50% severance benefits”, 28 August 2026. #url("https://guardian.ng/business-services/aviation-business/nigeria-airways-23-years-of-waiting-for-50-severance-benefits")])
#src(12, [The Journal Nigeria, “After 23 Years, Ex\-Nigeria Airways Workers Still Await Final Benefits”, 26 August 2026. #url("https://thejournalnigeria.com/after-23-years-ex-nigeria-airways-workers-still-await-final-benefits")])
#src(13, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(14, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(15, [International Civil Aviation Organization, “Current Status of Implementation of the Safety Critical Elements of Safety Oversight Systems in the Region”, working paper SP AFI\/08 WP\/24, 2 September 2008. #url("https://www.icao.int/sites/default/files/Meetings/AMC/MA/Special%20Africa-Indian%20Ocean%20%28AFI%29%20Regional%20Air%20Navigation%20%28RAN%29%20Meeting/sp-afi_wp24_en.pdf") (section 3 and appendix B; a correlation across the first 53 states audited, published without its coefficients)])
#src(16, [Khadijah Abdullahi Habib and Cengiz Turkoglu, “Analysis of Aircraft Maintenance Related Accidents and Serious Incidents in Nigeria”, Aerospace, volume 7, number 12, article 178, 2020. #url("https://www.mdpi.com/2226-4310/7/12/178")])
#src(17, [Nigerian Civil Aviation Authority, “The Journey So Far”. #url("https://ncaa.gov.ng/about/the-journey-so-far")])
#src(18, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])
#src(19, [Peter Schineller SJ, “From Grief to Hope”, America magazine, 8 May 2006. #url("https://www.americamagazine.org/faithinfocus/2006/05/08/grief-hope/")])
#src(20, [IRIN (The New Humanitarian), “Crash victims given mass burial”, 7 May 2002. #url("https://www.thenewhumanitarian.org/news/2002/05/07/crash-victims-given-mass-burial")])
#src(21, [Nowa Omoigui, “The Crash of NAF 911 on September 26, 1992”, about 2002. #url("http://www.gamji.com/nowa/nowa117.htm") (the fullest account, by a historian, partly from unnamed air force contacts)])
#src(22, [Aviation Safety Network, “Accident Lockheed C\-130H Hercules NAF911, 26 September 1992”. #url("https://aviation-safety.net/wikibase/325429")])
#src(23, [Wikipedia, “SEC classification of goods and services”, on search, experience and credence goods. #url("https://en.wikipedia.org/wiki/Credence_good")])
#src(24, [George A. Akerlof, “The Market for ‘Lemons’: Quality Uncertainty and the Market Mechanism”, Quarterly Journal of Economics, 1970, as described, with his Nobel prize, in Wikipedia, “The Market for Lemons”. #url("https://en.wikipedia.org/wiki/The_Market_for_Lemons") (paper itself not opened)])
#src(25, [Nigerian Civil Aviation Authority, “Nigeria Civil Aviation Regulations, Part 5, Airworthiness”, April 2023, Amendment 4, section 5.6.1.4 and the rules on maintenance release. #url("https://ncaa.gov.ng/media/gropb1a2/nig-cars-part-5-airworthiness.pdf")])
#src(26, [Federal Republic of Nigeria, Civil Aviation Act, 2022 (Act No. 30). #url("https://ncaa.gov.ng/media/sxxn42yu/civil-aviation-act-2022-publi9cation.pdf") (section 4(3) on directives, section 11 on the Director\-General, section 23 on the ticket charge)])
#src(27, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 5, “Aerodynamics of Flight”. #url("https://www.faa.gov/sites/faa.gov/files/07_phak_ch5_0.pdf") (forces page 5\-1, stalls and the critical angle in the section on stalls)])
#src(28, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 4, “Principles of Flight”. #url("https://www.faa.gov/sites/faa.gov/files/06_phak_ch4_0.pdf")])
#src(29, [Federal Aviation Administration (United States), “Airplane Flying Handbook”, FAA\-H\-8083\-3C, chapter 16, “Transition to Jet\-Powered Airplanes”. #url("https://faa.gov/sites/faa.gov/files/regulations_policies/handbooks_manuals/aviation/airplane_handbook/17_afh_ch16.pdf") (takeoff speeds, duties of the two pilots, stabilised approach)])
#src(30, [Federal Aviation Administration (United States), “Airplane Flying Handbook”, FAA\-H\-8083\-3C, glossary, entries for flaps and go\-around. #url("https://faa.gov/sites/faa.gov/files/regulations_policies/handbooks_manuals/aviation/airplane_handbook/20_afh_glossary.pdf")])
#src(31, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 14, “Airport Operations”, section on air traffic control. #url("https://www.faa.gov/sites/faa.gov/files/16_phak_ch14.pdf")])
#src(32, [Boeing, “Statistical Summary of Commercial Jet Airplane Accidents, Worldwide Operations, 1959 to 2025”, April 2026, fatal accidents by phase of flight, 2016 to 2025. #url("https://www.boeing.com/content/dam/boeing/v2/safety/statsum.pdf") (time in each phase is estimated for a flight of an hour and a half)])

#srchead[Chapter 1. The Runways of Empire]
#src(1, [Air of Authority, “Air Marshal Sir Arthur Coningham”, with crew list from National Archives file Air 30\/62 and RAF press release of about 1950. #url("https://rafweb.org/Biographies/Coningham.htm")])
#src(2, [Extract from Vincent Orange, “Coningham, A Biography of Air Marshal Sir Arthur Coningham” (pages 44 to 46), reprinted from Premium Times by Balogun Muhammed J., “How and where first aircraft landed in Nigeria”, 13 December 2015. #url("https://thenectars.blogspot.com/2015/12/history-how-and-where-first-aircraft.html") (a long extract on a blog, the book itself was not opened)])
#src(3, [Tunde Decker, “A History of Aviation in Nigeria from 1925 to 2005”, Dele\-Davis Publishers, Lagos, 2008. #url("https://www.slideshare.net/slideshow/a-history-of-aviation-in-nigeria-from-1925-to-2005-tunde-decker/267402859") (chapters on 1925, landing fields, air route development, early professionals and Nigeria Airways, read as machine text of the scanned book)])
#src(4, [Evening Post (Wellington), “Aviation Notes”, London letter dated 7 October, 21 November 1925, page 7. #url("https://paperspast.natlib.govt.nz/newspapers/EP19251121.2.23")])
#src(5, [New Zealand Herald, “Flight to Nigeria”, 17 November 1925, page 9. #url("https://paperspast.natlib.govt.nz/newspapers/NZH19251117.2.62")])
#src(6, [Kwei Quartey, “How West Africa Helped Win World War II”, Foreign Policy In Focus, 6 June 2012. #url("https://fpif.org/how_west_africa_helped_win_world_war_ii/")])
#src(7, [International Bomber Command Centre Digital Archive, “African airmen in RAF Bomber Command”, 24 October 2017. #url("https://ibccdigitalarchive.blogs.lincoln.ac.uk/2017/10/24/african-airmen-in-raf-bomber-command/")])
#src(8, [Wikipedia, “Emanuel Peter John Adeniyi Thomas”, citing the RAF Museum and the Oxford Dictionary of National Biography. #url("https://en.wikipedia.org/wiki/Emanuel_Peter_John_Adeniyi_Thomas")])
#src(9, [Wikipedia, “West African Airways Corporation”, citing Flight magazine 1949 to 1959, including “W.A.A.C. Accident Report”, 1 July 1955. #url("https://en.wikipedia.org/wiki/West_African_Airways_Corporation")])
#src(10, [Aviation Safety Network, “Bristol 170 Freighter 21E VR\-NAD, 5 February 1955”. #url("https://aviation-safety.net/wikibase/334949")])
#src(11, [National Archives of Nigeria, report on the accident to VR\-NAD, reference CE\/C10. #url("https://nationalarchives.gov.ng/api/media/file/CE-C10_wm.pdf") (scanned report of the board of inquiry, read in full from a machine transcription)])
#src(12, [Hansard, House of Commons written answers, “Nigeria (Aircraft Accident Inquiry)”, 3 May 1955, volume 540, columns 107 to 108. #url("https://api.parliament.uk/historic-hansard/written-answers/1955/may/03/nigeria-aircraft-accident-inquiry-1")])
#src(13, [International Civil Aviation Organization, Circular 54\-AN\/49, summary of the report of the Federation of Nigeria on Argonaut G\-ALHE, Kano, 24 June 1956. #url("https://asn.flightsafety.org/reports/icaosum/19560624_argt_G-ALHE.pdf")])
#src(14, [Wikipedia, “Nigeria Airways”, citing Flight magazine 1958 to 1961. #url("https://en.wikipedia.org/wiki/Nigeria_Airways")])
#src(15, [Nigerian Civil Aviation Authority, “History of NCAA”. #url("https://ncaa.gov.ng/about/history-of-ncaa")])

#srchead[Chapter 2. A Flag in the Sky]
#src(1, [vc10.net, “Nigeria Airways and the VC10”, drawn from Scott Henderson, “Silent Swift Superb, The Story of the Vickers VC10”, 1998, pages 88 to 93. #url("https://vc10.net/History/nigeria_airways_and_the_vc10.html")])
#src(2, [Wikipedia, “Nigeria Airways”, citing Flight International airline directories 1958 to 1981 and Guttery, “Encyclopedia of African Airlines”, 1998. #url("https://en.wikipedia.org/wiki/Nigeria_Airways")])
#src(3, [Tunde Decker, “A History of Aviation in Nigeria from 1925 to 2005”, Dele\-Davis Publishers, Lagos, 2008. #url("https://www.slideshare.net/slideshow/a-history-of-aviation-in-nigeria-from-1925-to-2005-tunde-decker/267402859") (chapters on early professionals, the civil war, airports, and “Nigeria Airways and the Aftermath”, pages 120 to 180, including the quotation from Joe Garba)])
#src(4, [Concern Worldwide, “The Biafran airlift”. #url("https://concernusa.org/news/biafran-airlift/")])
#src(5, [George Washington University, Elliott School, Biafra blog, “Joint Church Aid (JCA) forms”, 5 August 2022. #url("https://blogs.gwu.edu/elliott-biafra/2022/08/05/joint-church-aid-jca-forms/")])
#src(6, [Office of the Historian, United States Department of State, Foreign Relations of the United States, 1969 to 1976, Volume E\-5, Part 1, Document 71. #url("https://history.state.gov/historicaldocuments/frus1969-76ve05p1/d71")])
#src(7, [Aviation Safety Network, “Vickers VC10\-1101 5N\-ABD, 20 November 1969”, quoting accident report CA\/04\/151\/C. #url("https://asn.flightsafety.org/database/record.php?id=19691120-0") (the linked report itself would not open)])
#src(8, [Wikipedia, “Nigeria Airways Flight 925”, citing Flight International, “Nigeria Report Soon?”, 13 August 1970. #url("https://en.wikipedia.org/wiki/Nigeria_Airways_Flight_925")])
#src(9, [Federal Airports Authority of Nigeria, “Murtala Muhammed International Airport, Lagos”. #url("https://faan.gov.ng/mmia-lagos")])
#src(10, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])
#src(11, [Thomas A. Johnson, The New York Times, “Pilgrims’ Jet Crashes in Nigeria, 180 Are Feared Dead, a Record”, 23 January 1973, with Associated Press reports from Amman and Beirut. #url("https://web.archive.org/web/20240531163533/https://www.nytimes.com/1973/01/23/archives/pilgrims-jet-crashes-in-nigeria180-are-feared-dead-a-record-180-are.html")])
#src(12, [Aviation Safety Network, “Boeing 707\-3D3C JY\-ADO, 22 January 1973”. #url("https://asn.flightsafety.org/database/record.php?id=19730122-0")])
#src(13, [Time, “Disasters, End of a Pilgrimage”, 5 February 1973. #url("https://time.com/archive/6840657/disasters-end-of-a-pilgrimage/")])
#src(14, [Bureau of Aircraft Accidents Archives, “Crash of a Boeing 707\-3D3C in Kano, 176 killed”. #url("https://www.baaa-acro.com/crash/crash-boeing-707-3d3c-kano-176-killed")])
#src(15, [The New York Times (Reuters, Lagos, 17 September), “U.S. Pilot Blamed for Crash That Killed 157 in Nigeria”, 18 September 1975, page 11. #url("https://web.archive.org/web/20230122083933/https://www.nytimes.com/1975/09/18/archives/us-pilot-blamed-for-crash-that-killed-157-in-nigeria.html")])
#src(16, [Aviation Safety Network, “Ilyushin Il\-62 CCCP\-86671, 13 October 1972”. #url("https://asn.flightsafety.org/asndb/330358")])
#src(17, [Wikipedia, “1973 Kano Nigeria Airways Boeing 707 crash”, citing UK Civil Aviation Authority Paper 2002\/04 on fire deaths. #url("https://en.wikipedia.org/wiki/1973_Kano_Nigeria_Airways_Boeing_707_crash")])
#src(18, [SOAS Development Leadership Dialogue, “Flying High: A Case Study of Ethiopian Airlines”, March 2025. #url("https://www.soas.ac.uk/sites/default/files/2025-04/SOAS%20Ethiopian%20Airlines%20Case%20Study.pdf")])

#srchead[Chapter 3. The Long Descent Begins]
#src(1, [Federal Ministry of Civil Aviation, Nigeria, “Civil Aircraft Accident Report No. CIA 129 on Airbus A\-310 at Port\-Harcourt Airport”, 16 February 1988. #url("https://asn.flightsafety.org/reports/1987/19870908_A310_5N-AUG.pdf") (sections 1.8, 1.9, 1.14, 2.5, 2.6 and 3)])
#src(2, [World Bank, “Project Completion Report, Nigeria, Trade Policy and Export Development Loan”, Report 12611, 16 December 1993. #url("https://documents1.worldbank.org/curated/en/948871468290726167/text/multi0page.txt") (paragraph 11, on the September 1986 currency auction)])
#src(3, [World Bank, “Nigeria, Macroeconomic Risk Management, Issues and Options”, Report 11983\-UNI, 9 August 1994. #url("https://documents1.worldbank.org/curated/en/581691468780899724/text/multi0page.txt") (table of currency equivalents)])
#src(4, [Tunde Decker, “A History of Aviation in Nigeria from 1925 to 2005”, Dele\-Davis Publishers, Lagos, 2008. #url("https://www.slideshare.net/slideshow/a-history-of-aviation-in-nigeria-from-1925-to-2005-tunde-decker/267402859") (pages 115 to 138 and 155 to 175)])
#src(5, [Wikipedia, “Nigeria Airways”, citing Flight International, The New York Times and Airline Business. #url("https://en.wikipedia.org/wiki/Nigeria_Airways")])
#src(6, [World Bank, World Development Indicators, merchandise exports of Nigeria in current dollars, 1978 to 1990. #url("https://api.worldbank.org/v2/country/NGA/indicator/TX.VAL.MRCH.CD.WT?format=json&per_page=100&date=1978:1990")])
#src(7, [Aviation Safety Network, “Accident Fokker F28 of Nigeria Airways, Kano, 1 March 1978”. #url("https://aviation-safety.net/wikibase/328918") (another archive gives 2 March)])
#src(8, [Bureau of Aircraft Accidents Archives, “Nigeria Airways”. #url("https://www.baaa-acro.com/operator/nigeria-airways") (a compilation that summarises the official reports; the reports themselves were not seen)])
#src(9, [Gbolade Akinwale, Historical Nigeria, “Okada Air History”, 16 August 2026, citing Tom Forrest. #url("https://historicalnigeria.com/okada-air-history-the-powerful-rise-of-a-nigerian-aviation-pioneer")])
#src(10, [Nigerian Civil Aviation Authority, “History of NCAA”. #url("https://ncaa.gov.ng/about/history-of-ncaa")])
#src(11, [SKYbrary, “Airworthiness”, quoting Annex 8 of the International Civil Aviation Organization. #url("https://skybrary.aero/articles/airworthiness") (read as a search extract, since the page would not open)])
#src(12, [Chris Aligbe, Vanguard, “Aviation regulation in Nigeria, The chequered history”, 18 June 2016. #url("https://vanguardngr.com/2016/06/aviation-regulation-nigeria-chequered-history")])
#src(13, [David Learmount, FlightGlobal, “Air transport industry serves notice on ‘dangerous’ Africa”, 27 November 1996. #url("https://flightglobal.com/ops-safety/1996/11/air-transport-industry-serves-notice-on-dangerous-africa")])
#src(14, [Tofarati Ige, The Punch, “I’m happy not sacrificing my family for career”, interview with Chinyere Kalu, 11 October 2020. #url("https://punchng.com/im-happy-not-sacrificing-my-family-for-career-chinyere-kalu")])
#src(15, [Ben Agande, Vanguard, “Dangerous Flight, I flew plane with water in the engine”, interview with Chinyere Kalu, 1 December 2012. #url("http://vanguardngr.com/2012/12/dangerous-flight-i-flew-plane-with-water-in-the-engine-chinyere-kalu-first-female-commercial-pilot")])
#src(16, [Wikipedia, “Chinyere Kalu”. #url("https://en.wikipedia.org/wiki/Chinyere_Kalu") (supported by the Reporters At Large article below)])
#src(17, [Reporters At Large, “Chinyere Kalu, Inspiring Story Of Nigeria’s First Female Commercial Pilot”, 13 November 2025. #url("https://reportersatlarge.com/first-female-commercial-pilot-chinyere-kalu")])
#src(18, [Gbolade Akinwale, Historical Nigeria, “Hadiza Lantana Oboh and Her Place in Nigerian Aviation History”, 25 September 2026. #url("https://historicalnigeria.com/hadiza-lantana-oboh-and-her-place-in-nigerian-aviation-history")])
#src(19, [HistoryVille, “The Tragic Story of Hadiza Oboh, Nigeria Airways’ First Female Pilot”, 5 February 2020. #url("https://thehistoryville.com/hadiza-oboh-nigeria-airways")])
#src(20, [Akin Adewakun, Nigerian Tribune, “How we carried out the 1993 Nigerian Airways hijack”, interview with Richard Ogunderu, 21 November 2020. #url("https://tribuneonlineng.com/how-we-carried-out-the-1993-nigerian-airways-hijack-ogunderu")])
#src(21, [Samson Toromade, Archivi.ng, “Four young Nigerians did not like an election’s outcome, so they hijacked a plane”, 25 October 2024. #url("https://archivi.ng/the-archivist/stories/issue-2/1993-nigeria-airways-plane-hijack")])
#src(22, [United States Department of State, “Background Note, Nigeria”, August 2005. #url("https://2009-2017.state.gov/outofdate/bgn/nigeria/50421.htm")])
#src(23, [BBC News, “Profile: Moshood Abiola”, 7 July 1998. #url("http://news.bbc.co.uk/1/hi/world/africa/119333.stm")])
#src(24, [The New York Times (Associated Press), “Foes of Nigeria Rulers Hijack Plane to Niger”, 26 October 1993, page 12. #url("http://nytimes.com/1993/10/26/world/foes-of-nigeria-rulers-hijack-plane-to-niger.html")])
#src(25, [Aviationline, “Hijacked Nigeria Airways aircraft pilot dies at 84”, 25 March 2024. #url("https://aviationline.ng/hijacked-nigeria-airways-aircraft-pilot-dies-at-84/")])
#src(26, [Aviation Safety Network, “Unlawful Interference Airbus A310\-222, 25 October 1993”. #url("https://aviation-safety.net/wikibase/325149")])
#src(27, [Dalatou Mamane, Associated Press, “Troops Storm Plane To Free Hostages, One Reported Killed”, 27 October 1993. #url("https://apnews.com/69f05ba0533265d40287fc6780cf3ea9")])
#src(28, [The Cayman Compass (Associated Press), “Nigerian hijackers hold 36 hostages”, 27 October 1993. #url("https://caymancompass.com/1993/10/27/nigerian-hijackers-hold-36-hostages")])
#src(29, [Kingsley Obiejesi, International Centre for Investigative Reporting, “Flashback, How four teenagers hijacked a Nigeria Airways plane”, 25 October 2017. #url("https://icirnigeria.org/flashback-how-four-teenagers-hijacked-a-nigeria-airways-plane-for-mko-abiola")])
#src(30, [BBC News, “Nigeria Airways halves workforce”, 4 January 2002. #url("https://news.bbc.co.uk/2/hi/business/1742567.stm")])
#src(31, [Kola Ologbondiyan and Ndubuisi Francis, ThisDay, “FG Liquidates Nigeria Airways”, May 2003, as reposted on PPRuNe, 22 May 2003. #url("https://pprune.org/african-aviation/90830-nigeria-airways-liquidated-fg-ignores-court-injunction.html") (forum copy of the newspaper report)])
#src(32, [Olusegun Koiki, Daily Independent, “Ex\-Nigeria Airways Staff, 20 Years After, FG Yet To Clear N34bn Severance Package”, 22 April 2024. #url("https://independent.ng/20-years-after-fg-yet-to-clear-n34bn-severance-package")])
#src(33, [BBC News, “Nigeria seeks lost airways money”, 24 November 2003. #url("https://news.bbc.co.uk/2/hi/africa/3231462.stm")])
#src(34, [IOL Business Report, “Damning report on Nigeria Airways”, 25 November 2003. #url("https://iol.co.za/business-report/international/2003-11-25-damning-report-on-nigeria-airways")])
#src(35, [Nicholas Ibekwe, Premium Times, “Special Report, The men who embezzled Nigerian Airways to death”, 2013, as copied on 5 December 2018. #url("https://lawakhigbe.com/2018/12/05/special-report-the-men-who-embezzled-nigerian-airways-to-death-by-nicholas-ibekwe-for-premium-times/") (read in this copy)])
#src(36, [Urowayino Jeremiah, Vanguard, “Reps probe indicted looters in N60bn Nigerian Airways fraud”, 24 October 2018. #url("https://vanguardngr.com/2018/10/reps-probe-indicted-looters-in-n60bn-nigerian-airways-fraud")])
#src(37, [allAfrica, “FG Rejects White Paper On Nigeria Airways”, 31 December 2003. #url("https://allafrica.com/stories/200312310440.html") (only the opening could be read)])
#src(38, [Okodili Ndidi, The Nation (Nigeria), “Former Chief Naval Staff, Koshoni, dies at 77”, 30 January 2020. #url("https://thenationonlineng.net/former-chief-naval-staff-koshoni-dies-at-77/")])
#src(39, [Dennis Naku, The Punch, “Former minister Graham\-Douglas dies at 82”, 25 April 2022. #url("https://punchng.com/former-minister-graham-douglas-dies-at-82/")])
#src(40, [Wole Oyebade, The Guardian (Nigeria), “Nigeria Airways retirees, endless wait for a funeral’s closure”, 8 October 2017. #url("https://guardian.ng/saturday-magazine/cover/nigeria-airways-retirees-endless-wait-for-a-funerals-closure")])
#src(41, [Olusegun Koiki, Daily Independent, “Nigeria Airways Records 845th Death Of Staff 14 Years After Liquidation”, 5 August 2018. #url("https://independent.ng/nigeria-airways-records-845th-death-of-staff-14-years-after-liquidation")])
#src(42, [Wole Oyebade, The Guardian (Nigeria), “National carrier project faces fresh hurdle”, 12 April 2022. #url("https://guardian.ng/business-services/national-carrier-project-faces-fresh-hurdle")])
#src(43, [Vanguard, “Ex\-Nigeria Airways staff appeal to FG over unpaid N70bn pension arrears”, 12 December 2013. #url("https://www.vanguardngr.com/2013/12/ex-nigeria-airways-staff-appeal-fg-unpaid-n70bn-pension-arrears-2/")])
#src(44, [Chinelo Obogo, The Sun, “ATSSSAN vows to mobilise against agencies stalling N36bn Nigeria Airways ex\-workers’ payment”, 17 April 2026. #url("https://thesun.ng/atsssan-vows-to-mobilise-against-agencies-stalling-%E2%82%A636bn-nigeria-airways-ex-workers-payment")])
#src(45, [Wole Oyebade, The Guardian (Nigeria), “Nigeria Airways ex\-workers accept N22.68b, await N55.62b balance”, 27 September 2018. #url("https://guardian.ng/business-services/nigeria-airways-ex-workers-accept-n22-68b-await-n55-62b-balance")])
#src(46, [Wole Oyebade, The Guardian (Nigeria), “Aviation unions threaten strike over N45b Nigeria Airways pension arrears”, 26 March 2018. #url("http://guardian.ng/news/aviation-unions-threaten-strike-over-n45b-nigeria-airways-pension-arrears")])
#src(47, [Victor Ahiuma\-Young, Vanguard, “Over 900 Ex\-Nigeria Airways workers die awaiting severance pay”, 14 February 2018. #url("https://vanguardngr.com/2018/02/900-ex-nigeria-airways-workers-die-awaiting-severance-pay")])
#src(48, [Aviation Metric, “Anguish, pains of ex\-Nigeria Airways workers”, 19 October 2018. #url("https://aviationmetric.com/anguish-pains-of-ex-nigeria-airways-workers/")])
#src(49, [News Agency of Nigeria in The Punch, “Relations decry exclusion of dead ex\-Nigeria Airways workers from payments”, 15 October 2018. #url("https://punchng.com/relations-decry-exclusion-of-dead-ex-nigeria-airways-workers-from-payments")])
#src(50, [Wole Oyebade, The Guardian (Nigeria), “FG okays N22.6b pension balance for Nigeria Airways ex\-workers”, 31 May 2019. #url("https://guardian.ng/business-services/fg-okays-n22-6b-pension-balance-for-nigeria-airways-ex-workers")])
#src(51, [Daily Independent (Lagos), “FG Begins Final Payment Of N22.5bn Severance Package”, 27 December 2019. #url("https://independent.ng/fg-begins-final-payment-of-n22-5bn-severance-package")])
#src(52, [New Telegraph, “Benefit: Cash crunch scuttles payment of ex\-Airways workers”, 11 June 2021. #url("https://newtelegraphng.com/benefit-cash-crunch-scuttles-payment-of-ex-airways-workers")])
#src(53, [Wole Shadare, Aviation Metric, “13 Yrs After, FG Liquidates Ex\-Airways Workers’ Benefits”, 16 September 2021. #url("https://aviationmetric.com/13-yrs-after-fg-liquidates-ex-airways-workers-benefits")])
#src(54, [Olusegun Koiki, The Guardian (Nigeria), “Presidential approval for payment of N36b to Nigeria Airways ex\-workers missing”, 26 June 2026. #url("https://guardian.ng/news/presidential-approval-for-payment-of-n36b-to-nigeria-airways-ex-workers-missing")])
#src(55, [Olusegun Koiki, The Guardian (Nigeria), “Nigeria Airways, 23 years of waiting for 50% severance benefits”, 28 August 2026. #url("https://guardian.ng/business-services/aviation-business/nigeria-airways-23-years-of-waiting-for-50-severance-benefits")])
#src(56, [The Journal Nigeria, “After 23 Years, Ex\-Nigeria Airways Workers Still Await Final Benefits”, 26 August 2026. #url("https://thejournalnigeria.com/after-23-years-ex-nigeria-airways-workers-still-await-final-benefits")])
#src(57, [Ndubuisi Francis and James Emejo, ThisDay, “FG Begins Payment of N18bn Severance Benefits to Defunct Nigeria Airways Workers After 22 Years”, 12 September 2026. #url("https://www.thisdaylive.com/2026/09/12/fg-begins-payment-of-n18bn-severance-benefits-to-defunct-nigeria-airways-workers-after-22-years/")])
#src(58, [Onyinye Nwachukwu, BusinessDay, “FG pays N18bn to former Nigeria Airways workers after two\-decade wait”, 11 September 2026. #url("https://businessday.ng/business-economy/article/fg-pays-n18bn-to-former-nigeria-airways-workers-after-two-decade-wait")])
#src(59, [The Rio Times, “Nigeria Pays \$13.6m to Ex\-Nigeria Airways Workers”, 13 September 2026. #url("https://riotimesonline.com/nigeria-airways-ex-workers-n18bn-severance-2026")])
#src(60, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])
#src(61, [Federal Ministry of Finance, Nigeria, statement on the second tranche of severance benefits, 19 October 2026. #url("https://www.finance.gov.ng/post?slug=FG%20Releases%20%E2%82%A64.04%20Billion%20Second%20Tranche%20of%20Severance%20Benefits")])
#src(62, [Sami Tunji, The Punch, “FG pays fresh N4.25bn to 600 ex\-Nigeria Airways workers”, 21 October 2026. #url("https://punchng.com/fg-pays-fresh-n4-25bn-to-600-ex-nigeria-airways-workers-2")])
#src(63, [Olusegun Koiki, The Guardian (Nigeria), “Nigeria Airways retirees, PICA begins verification of next\-of\-kin claims”, 30 October 2026. #url("https://guardian.ng/saturday-magazine/travel-a-tourism/nigeria-airways-retirees-pica-begins-verification-of-next-of-kin-claims")])
#src(64, [BusinessDay, editorial, “Nigeria Airways, A reward that came too late”, 26 October 2026. #url("https://businessday.ng/editorial/article/nigeria-airways-a-reward-that-came-too-late?amp=")])
#src(65, [Yusuf Babalola and Andrew Ojiezel, Leadership, “700 Of Our Colleagues Died Waiting For Pensions, Ex\-Nigerian Airways Workers”, 13 September 2026. #url("https://leadership.ng/700-of-our-colleagues-died-waiting-for-pensions-ex-nigerian-airways-workers")])
#src(66, [Victor Ahiuma\-Young, Vanguard, “Nigeria Airways pensioners: PenCom to probe unpaid entitlements”, 30 November 2026. #url("https://vanguardngr.com/2026/11/nigeria-airways-pensioners-pencom-to-probe-unpaid-entitlements")])

#srchead[Chapter 4. Fire Over Jeddah]
#src(1, [Presidency of Civil Aviation, Kingdom of Saudi Arabia, report on “McDonnell\-Douglas DC\-8\-61, C\-GMXQ, accident at King Abdulaziz International Airport, Jeddah, Saudi Arabia, on 11 July 1991”, as released in an ICAO Circular (93 pages, names of personnel removed by ICAO). #url("https://asn.flightsafety.org/reports/1991/19910711_DC86_C-GMXQ.pdf") (history of flight 1.1, personnel 1.5, maintenance during the deployment 1.6.2.4, radio log 1.9.2, identification 1.13.2, tyre tests 1.16.3 and 1.16.4, contracts 1.17.8.1, Transport Canada surveillance 1.17.10, analysis 2.1 to 2.3, findings 3.2, recommendations 4)])
#src(2, [Tailstrike, “Nigeria Airways 2120 CVR Transcript”. #url("https://tailstrike.com/database/11-july-1991-nigeria-airways-2120/") (used only for the names of the cockpit crew. Where it differs from the official report, the report is followed)])
#src(3, [Nationair Canada Memorial, “Jeddah, Saudi Arabia, July 11, 1991”. #url("http://nationaircanada.blogspot.com/2016/06/") (page kept by former staff, names the crew, project manager and lead mechanic among the dead, describes the Toronto memorial)])
#src(4, [Flight Safety Foundation, “Tire Failure on Takeoff Sets Stage for Fatal Inflight Fire and Crash”, Accident Prevention, September 1993. #url("https://flightsafety.org/ap/ap_sep93.pdf") (summarises the Saudi report AAR 2\-91 of June 1993 and the NTSB letter of 27 May 1993, and gives brake release at 0827.58 and the crash at 0838)])
#src(5, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 7, “Aircraft Systems”, sections on hydraulic systems and pressurized aircraft. #url("https://www.faa.gov/sites/faa.gov/files/09_phak_ch7.pdf")])
#src(6, [Deseret News, “Thousands in Nigeria await word of loved ones after Saudi crash”, 12 July 1991. #url("https://www.deseret.com/1991/7/12/18930438/thousands-in-nigeria-await-word-of-loved-ones-after-saudi-crash/") (includes the anger of Nigeria Airways officials over the ended monopoly)])
#src(7, [Deseret News, “Thousands in Nigeria anxiously await word of loved ones after Saudi jet crash”, 12 July 1991. #url("https://www.deseret.com/1991/7/12/18930413/thousands-in-nigeria-anxiously-await-word-of-loved-ones-after-saudi-jet-crash/")])
#src(8, [Newswatch, 29 July 1991, page 24. #url("https://archivi.ng/page/7212Vv7R4ysQIst1Zkl3sc/newswatch-1991-07-29-p24") (archive summary read, which the archive says was generated by machine, page image not legible to the author)])
#src(9, [CityNews Toronto, “20th anniversary of worst\-ever Canadian\-registered plane crash”, 10 July 2011. #url("https://toronto.citynews.ca/2011/07/10/20th-anniversary-of-worst-ever-canadian-registered-plane-crash/")])
#src(10, [Simple Flying, “What Happened To Nationair Canada?”, 6 November 2022. #url("https://simpleflying.com/nationair-canada-what-happened/") (bankruptcy dates and the denials by Robert Obadia)])
#src(11, [PAX Global Media, “Histoire de l’industrie du voyage”. #url("https://www.paxglobalmedia.com/fr/histoire-de-lindustrie-du-voyage") (a Canadian travel trade publisher, for the guilty plea to eight counts)])
#src(12, [Wikipedia, “Nigeria Airways Flight 2120”. #url("https://en.wikipedia.org/wiki/Nigeria_Airways_Flight_2120") (dates of the lockout, the bankruptcy and the 1997 guilty plea, citing CBC and Radio\-Canada. CityNews dates the court order to 1993)])

#srchead[Chapter 5. The Swamp at Ejigbo]
#src(1, [Nowa Omoigui, “The Crash of NAF 911 on September 26, 1992”, about 2002. #url("http://www.gamji.com/nowa/nowa117.htm") (the fullest account, by a historian, partly from unnamed air force contacts)])
#src(2, [Al Jazeera, “Nigerian governor killed in helicopter crash”, 16 December 2012. #url("https://www.aljazeera.com/news/2012/12/16/nigerian-governor-killed-in-helicopter-crash")])
#src(3, [Vanguard, “20 Years After, Families of victims of C\-130 crash at Ejigbo abandoned (1)”, 23 December 2012. #url("https://vanguardngr.com/2012/12/20-years-after-families-of-victims-of-c-130-crash-at-ejigbo-abandoned-1")])
#src(4, [Aviation Safety Network, “Accident Lockheed C\-130H Hercules NAF911, 26 September 1992”. #url("https://aviation-safety.net/wikibase/325429")])
#src(5, [Samson Toromade, “The Year Nigeria Could Not Celebrate Independence Day”, Archivi.ng, 1 October 2024. #url("https://archivi.ng/the-archivist/stories/issue-1/the-year-nigeria-could-not-celebrate-independence-day") (written from Nigerian newspapers of 1992)])
#src(6, [Associated Press in the Los Angeles Times, “Nigeria Military Plane Crashes; All 163 Aboard Die”, 28 September 1992. #url("https://www.latimes.com/archives/la-xpm-1992-09-28-mn-120-story.html")])
#src(7, [Abiyamo, “The Nigerian Air Force C\-130 Hercules Air Crash of 1992”, 9 August 2015. #url("https://drbiggie.wordpress.com/2015/08/09/the-nigerian-air-force-c-130-hercules-air-crash-of-1992") (a blog that does not name the newspapers it took the residents’ words from)])
#src(8, [Associated Press in The Independent, “163 die in Nigerian air crash”, 28 September 1992. #url("https://www.the-independent.com/news/world/163-die-in-nigerian-air-crash-1554158.html")])
#src(9, [Gbenga Adebayo, “Heroes Of 1992 Ejigbo Plane Crash”, New Telegraph, 6 October 2026. #url("https://newtelegraphng.com/heroes-of-1992-ejigbo-plane-crash/") (opinion column)])
#src(10, [“On this day, 26 September 1992, Nigeria’s Ejigbo C\-130 air disaster, what Newswatch uncovered”, public Facebook post, September 2026. #url("https://www.facebook.com/groups/1229858277773062/posts/2309847999774079") (summary of the Newswatch cover story of 17 May 1993, “C\-130 Crash, The Untold Story”, reported by Soji Akinrinade and others. Original story not seen)])
#src(11, [Bureau of Aircraft Accidents Archives, “Crash of a Lockheed C\-130H Hercules in Lagos, 159 killed”. #url("https://www.baaa-acro.com/crash/crash-lockheed-c-130h-hercules-lagos-159-killed")])
#src(12, [Human Rights Violations Investigation Commission (Oputa Panel), Report, Volume Four, Petitions No. 725 and No. 122. #url("https://atjhub.csvr.org.za/wp-content/uploads/2021/08/Oputa-Panel-Report-Volume-4.pdf") (pages 24 to 25, 311 to 313 and 321 to 322)])
#src(13, [Ibrahim B. Babangida, A Journey in Service, 2025, section “The C\-130 Air Crash”, pages 218 to 220. #url("https://nigeriareposit.nln.gov.ng/server/api/core/bitstreams/ff513b9c-508b-44e8-9e08-96d4a3c8828b/content") (copy in the National Library of Nigeria repository. Also quoted at length in The Guardian of Nigeria, 21 February 2025)])
#src(14, [Newswatch, 17 May 1993, page 8. #url("https://archivi.ng/page/7EIrKNUxGmeoOZYuGIuQLk/newswatch-1993-05-17-p8") (archive summary read, which the archive says was generated by machine, page image not legible to the author)])
#src(15, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 10, “Weight and Balance”. #url("https://www.faa.gov/sites/faa.gov/files/12_phak_ch10.pdf")])
#src(16, [Samson Toromade, “Four young Nigerians did not like an election’s outcome, so they hijacked a plane”, Archivi.ng, 25 October 2024. #url("https://archivi.ng/the-archivist/stories/issue-2/1993-nigeria-airways-plane-hijack")])
#src(17, [The Nation, “Forced to be single for 20 years, widows of Ejigbo plane crash victims in pains”, 16 November 2012. #url("https://thenationonlineng.net/forced-to-be-single-for-20-years-widows-of-ejigbo-plane-crash-victims-in-pains/")])
#src(18, [The Sun, “Again, abandoned C\-130 crash victims’ widows cry out, 24 years after”, 21 September 2016. #url("https://thesun.ng/again-abandoned-c-130-crash-victims-widows-cry-out-24-years-after")])
#src(19, [Blueprint, “Widows of Ejigbo plane crash officers lament unfulfilled promise”, 19 August 2021. #url("https://blueprint.ng/widows-of-ejigbo-plane-crash-officers-lament-unfulfilled-promise/")])
#src(20, [The Guardian (Nigeria), “32 years after military plane crash, widows of victims lament neglect”, 12 January 2024. #url("https://guardian.ng/news/32-years-after-military-plane-crash-widows-of-victims-lament-neglect")])
#src(21, [Federal Aviation Administration (United States), “Airplane Flying Handbook”, FAA\-H\-8083\-3C, chapter 13, “Transition to Multiengine Airplanes”. #url("https://www.faa.gov/sites/faa.gov/files/regulations_policies/handbooks_manuals/aviation/airplane_handbook/14_afh_ch13.pdf") (the percentages are for aircraft with two engines)])
#src(22, [Anadolu Agency, “Nigeria recovers cockpit voice recorder from military plane crash that killed 25”, 6 November 2026. #url("https://m.aa.com.tr/en/africa/nigeria-recovers-cockpit-voice-recorder-from-military-plane-crash-that-killed-25/4114643")])

#srchead[Chapter 6. Descent into the Lagoon]
#src(1, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(2, [Associated Press, “Nigerian Plane Crashes, 141 Feared Dead; Route Used By Oil Execs”, 8 November 1996. #url("https://apnews.com/article/dd0cf7436576b32025a78e783d0d3fb2")])
#src(3, [Bashorun J. K. Randle, “United in grief again (1)”, BusinessDay, 15 November 2021. #url("https://businessday.ng/columnist/article/united-in-grief-again-1/") (quotes the judgment of Justice Charles Archibong. Fuller text at #url("https://thealvinreport.com/united-in-grief-again/"))])
#src(4, [Utibe Ukim, “Remembering Flight ADK 086 of November 7, 1996”, Next Edition, 9 November 2021. #url("https://nextedition.com.ng/remembering-flight-adk-086-of-november-7-1996") (author was the spokesman of ADC Airlines in 1996)])
#src(5, [Yale Bulletin and Calendar, obituary of Claude Ake, November 1996. #url("http://archives.news.yale.edu/ybc/v25.n13.obit2.html")])
#src(6, [SKYbrary, “Airborne Collision Avoidance System (ACAS)”. #url("https://skybrary.aero/articles/airborne-collision-avoidance-system-acas")])
#src(7, [SKYbrary, “Separation Standards”, on the minimums in ICAO Doc 4444. #url("https://skybrary.aero/articles/separation-standards")])
#src(8, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 5, “Aerodynamics of Flight”. #url("https://www.faa.gov/sites/faa.gov/files/07_phak_ch5_0.pdf") (forces page 5\-1, stalls and the critical angle in the section on stalls)])
#src(9, [Wikipedia, “ADC Airlines Flight 086”. #url("https://en.wikipedia.org/wiki/ADC_Airlines_Flight_086") (used only for the early fear of sabotage, for which it cites The Guardian of Nigeria)])
#src(10, [Radio Nigeria Lagos, “ADC Crash: Families, Friends remember victims 25 years after, pray, lay wreaths at Itoikin cenotaph”, 7 November 2021. #url("https://radionigerialagos.gov.ng/adc-crash-families-friends-remember-victims-25-years-after-pray-lay-wreaths-at-itoikin-cenotaph")])
#src(11, [Flight International, “Dive from conflict”, 28 May 1997. #url("https://flightglobal.com/ops-safety/1997/05/dive-from-conflict")])
#src(12, [The Punch, “We’ll ensure stampede doesn’t happen again, Wike tells NEMA”, June 2022. #url("https://punchng.com/well-ensure-stampede-doesnt-happen-again-wike-tells-nema") (the head of the agency gives March 1999, Act 12, as amended by Act 50 of 1999)])
#src(13, [Daniel Idonor, “Jonathan commissions TRACON, says good for Nigeria\@50”, Vanguard, 18 October 2010. #url("https://vanguardngr.com/2010/10/jonathan-commissions-tracon-says-good-for-nigeria50")])
#src(14, [Vanguard, “Ejinrin, Iju Ishaga, A tale of two cenotaphs”, 9 July 2013. #url("https://www.vanguardngr.com/2013/07/ejinrin-iju-ishaga-a-tale-of-two-cenotaphs/")])
#src(15, [ThisDay, “Uloma Jide\-Afonja, My Husband’s Death Encouraged Me to Always Assist other Widows”, 6 November 2021. #url("https://www.thisdaylive.com/2021/11/06/uloma-jide-afonja-my-husbands-death-encouraged-me-to-always-assist-other-widows/")])

#srchead[Chapter 7. Kano Again]
#src(1, [ThisDay, reports of 5 to 28 May 2002 reproduced as “The Kano Crash, May 4, 2002”, Dawodu.com. #url("https://dawodu.com/kanocrash02.htm")])
#src(2, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(3, [IRIN (The New Humanitarian), “At least 148 died in Kano plane crash”, 6 May 2002. #url("https://www.thenewhumanitarian.org/news/2002/05/06/least-148-died-kano-plane-crash")])
#src(4, [Associated Press, “145 Dead in Nigerian Plane Crash”, 5 May 2002. #url("https://apnews.com/edc39077b18ac88349849719e5efa1be")])
#src(5, [Sydney Morning Herald, “General tells of surviving air crash horror”, 7 May 2002. #url("https://www.smh.com.au/world/general-tells-of-surviving-air-crash-horror-20020507-gdf9bb.html")])
#src(6, [IRIN (The New Humanitarian), “Crash victims given mass burial”, 7 May 2002. #url("https://www.thenewhumanitarian.org/news/2002/05/07/crash-victims-given-mass-burial")])
#src(7, [Aviation Safety Network, “BAC One\-Eleven 525FT 5N\-ESF, 4 May 2002”. #url("https://asn.flightsafety.org/asndb/323061")])
#src(8, [M. Kabir, Z. Iliyasu, I. S. Abubakar and H. Dambazau, “Medico\-Social Problems Of Victims On The Ground Of The E.A.S. Plane Crash In Kano”, Highland Medical Research Journal 2(1), 2004, pages 70 to 74. #url("https://www.ajol.info/index.php/hmrj/article/view/33843") (abstract only, full paper not opened)])
#src(9, [BBC News, “Mass burial after Nigerian crash”, 7 May 2002. #url("http://news.bbc.co.uk/2/hi/africa/1972430.stm")])
#src(10, [CBS News with Reuters, “Anger At Nigerian Crash Site”, 6 May 2002. #url("https://www.cbsnews.com/news/anger-at-nigerian-crash-site/")])
#src(11, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 7, “Aircraft Systems”, section on turbine engines. #url("https://www.faa.gov/sites/faa.gov/files/09_phak_ch7.pdf")])
#src(12, [IRIN (The New Humanitarian), “BAC\-1\-11 aircraft grounded after crash”, 9 May 2002. #url("https://www.thenewhumanitarian.org/news/2002/05/09/bac-1-11-aircraft-grounded-after-crash")])
#src(13, [BBC News, “Nigeria grounds ageing aircraft”, 9 May 2002. #url("http://news.bbc.co.uk/1/hi/world/africa/1977675.stm")])
#src(14, [BBC News, “Nigeria leader visits crash site”, 6 May 2002. #url("http://news.bbc.co.uk/2/hi/africa/1970472.stm")])
#src(15, [Wole Shadare, Aviation Metric, “Accidents, aircraft age, an unending discourse”, 1 May 2018. #url("https://aviationmetric.com/accidents-aircraft-age-an-unending-discourse/")])
#src(16, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 5N\-BFD”, July 2006. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (section 1.6, date of entry on the register)])

#srchead[Chapter 8. The Year of Weeping]
#src(1, [Accident Investigation Bureau, “Aircraft Accident Report 2\/2009, Bellview Airlines B737\-200 5N\-BFN at Lisa Village, 22 October 2005”. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFN.pdf") (read through an outside page reader, with the analysis and findings. Checks and defects, pages 14 to 18, 48 to 51 and 60 to 63. Text of causal factor also at #url("https://www.baaa-acro.com/crash/crash-boeing-737-2l9-lisa-117-killed"))])
#src(2, [Vanguard, “Industrial Court dismisses Bellview’s objection challenging suit over 2005 crash”, 28 May 2014. #url("https://www.vanguardngr.com/2014/05/industrial-court-dismisses-bellviews-objection-challenging-suit-2005-crash/")])
#src(3, [Daily Times of Nigeria, reproduced by News Ghana, “Consultant indicts Nigerian aviation industry”, 15 August 2012. #url("https://newsghana.com.gh/consultant-indicts-nigerian-aviation-industry")])
#src(4, [Ifeoma Okeke, “48yrs since Nigeria’s first air crash, inadequate equipment haunts safety”, BusinessDay, 10 November 2021. #url("https://businessday.ng/aviation/article/48yrs-since-nigerias-first-air-crash-inadequate-equipment-haunts-safety/")])
#src(5, [Associated Press, “All 117 Feared Dead in Nigeria Plane Crash”, AviationPros, 24 October 2005. #url("https://www.aviationpros.com/home/news/10405650/all-117-feared-dead-in-nigeria-plane-crash")])
#src(6, [Al Jazeera with Reuters, “No survivors found in Nigeria air crash”, 23 October 2005. #url("https://www.aljazeera.com/news/2005/10/23/no-survivors-found-in-nigeria-air-crash")])
#src(7, [Al Jazeera, “Nigerian channel shut for crash report”, 24 October 2005. #url("https://www.aljazeera.com/news/2005/10/24/nigerian-channel-shut-for-crash-report")])
#src(8, [US Embassy Abuja, cable 05ABUJA2032, “Abuja Sitrep 3, Crash of Bellview Flight 3210”, 23 October 2005. #url("https://www.scoop.co.nz/stories/WL0510/S00153.htm")])
#src(9, [BBC News, “All killed in Nigeria plane crash”, 23 October 2005. #url("http://news.bbc.co.uk/2/hi/africa/4368516.stm")])
#src(10, [ABC News Australia with AFP, “Rescuers sift through plane wreck”, 24 October 2005. #url("https://www.abc.net.au/news/2005-10-24/rescuers-sift-through-plane-wreck/2130580")])
#src(11, [Committee to Protect Journalists, “Private broadcasters forced off\-air after reporting on deadly plane crash”, 24 October 2005. #url("https://cpj.org/2005/10/private-broadcasters-forced-offair-after-reporting/")])
#src(12, [BBC News, “Nigeria mourns air crash victims”, 24 October 2005. #url("http://news.bbc.co.uk/2/hi/africa/4370572.stm")])
#src(13, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 6, “Flight Controls”, section on the autopilot. #url("https://www.faa.gov/sites/faa.gov/files/08_phak_ch6.pdf")])
#src(14, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 7, “Aircraft Systems”, section on turbine engines. #url("https://www.faa.gov/sites/faa.gov/files/09_phak_ch7.pdf")])
#src(15, [Vanguard, “Doctoring Investigation Reports, Between the NTSB Report and aviation ministry’s gambit”, 10 June 2012. #url("https://www.vanguardngr.com/2012/06/doctoring-investigation-reports-between-the-ntsb-report-and-aviation-ministrys-gambit/")])
#src(16, [Aviation Herald, reproduced by AeroInside, “Bellview B732 near Lagos on Oct 22th 2005, near vertical impact shortly after takeoff for unknown reasons”, 17 February 2013. #url("https://www.aeroinside.com/2024/bellview-b732-near-lagos-on-oct-22th-2005-near-vertical-impact-shortly-after-takeoff-for-unknown-reasons") (summary of the analysis section of the official report)])
#src(17, [The Nation, editorial, “Old wounds”, 22 February 2013. #url("https://thenationonlineng.net/old-wounds/")])
#src(18, [Peter Moses, Daily Trust, “Bellview crash site: Built for remembrance, left to rot”, 15 November 2025. #url("https://dailytrust.com/bellview-crash-site-built-for-remembrance-left-to-rot/")])
#src(19, [Peter Schineller SJ, “From Grief to Hope”, America magazine, 8 May 2006. #url("https://www.americamagazine.org/faithinfocus/2006/05/08/grief-hope/")])
#src(20, [Jesuit Memorial College, “History and Profile”. #url("https://jesuitmemorial.org/history-profile/")])
#src(21, [Daily Trust, interview by Amina Alhassan, “Six years after, Sosoliso crash survivor opens up”, 17 December 2011. #url("https://dailytrust.com/six-years-after-sosoliso-crash-survivor-opens-upi-never-knew-id-lose-60-schoolmates-at-a-blow/")])
#src(22, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 5N\-BFD at Port Harcourt, 10 December 2005”, report 424, July 2006. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (weather 1.1, 1.7 and 2.3, lights 1.10 and 2.1, fire cover 1.10.1 and finding xx, recorders 2.2, training 1.17, findings 3.1, cause 3.2)])
#src(23, [Federal Aviation Administration (United States), “Instrument Procedures Handbook”, FAA\-H\-8083\-16B, chapter 4, “Approaches”. #url("https://www.faa.gov/sites/faa.gov/files/regulations_policies/handbooks_manuals/aviation/instrument_procedures_handbook/FAA-H-8083-16B_Chapter_4.pdf")])
#src(24, [BBC News, “Big shake\-up for Nigeria airlines”, 13 December 2005. #url("http://news.bbc.co.uk/2/hi/africa/4523766.stm")])
#src(25, [Associated Press via NBC News, “Families ID young victims of Nigerian crash”, 12 December 2005. #url("https://www.nbcnews.com/id/wbna10437998")])
#src(26, [International Civil Aviation Organization, Doc 9137, Airport Services Manual, Part 1, Rescue and Fire Fighting, fourth edition. #url("https://sar.mot.go.th/document/ICAO/ICAO%20Doc%209137-AN898%20Part1%20Rescue%20and%20Fire%20Fighting.pdf") (paragraph 2.7.1, the guidance to Annex 14)])
#src(27, [US Consulate Lagos, cable 05LAGOS1869, “Sosoliso Airplane Crash, Consular and NTSB Officials on Site”, 11 December 2005. #url("https://www.scoop.co.nz/stories/WL0512/S00575.htm")])
#src(28, [Al Jazeera, “Police use teargas on Nigerian mothers”, 16 December 2005. #url("https://www.aljazeera.com/news/2005/12/16/police-use-teargas-on-nigerian-mothers")])
#src(29, [Emmanuel Ugwejeh SJ, The Guardian (Nigeria), “Loyola College 60, We Will Always Remember Them”, 6 December 2015. #url("https://guardian.ng/sunday-magazine/c104-sunday-magazine/loyola-college-60-we-will-always-remember-them/")])
#src(30, [Donu Kogbara, Vanguard, “A tragic anniversary”, 11 December 2015. #url("https://www.vanguardngr.com/2015/12/a-tragic-anniversary/")])
#src(31, [The Nigerian Voice, “Sosoliso, ADC Plane Crashes, Final Compensation This Week, DG NCAA”, 13 December 2010. #url("https://www.thenigerianvoice.com/news/40780/sosoliso-adc-plane-crashes-final-compensation-this-week-d.html")])
#src(32, [The Guardian (Nigeria), reproduced by New Nigerian Politics, “Not yet relief for Sosoliso crash victims’ relations, six years on”, 30 July 2012. #url("https://newnigerianpolitics.com/not-yet-relief-for-sosoliso-crash-victims%E2%80%99-relations-six-years-on/")])
#src(33, [Vanguard, “7 yrs after, Belview crash report not ready”, 21 June 2012. #url("https://www.vanguardngr.com/2012/06/7-yrs-after-belview-crash-report-not-ready-aib/")])
#src(34, [Agwu Enekwachi, ThisDay, “Tears for the Departed”, 18 December 2016. #url("https://www.thisdaylive.com/2016/12/18/tears-for-the-departed/")])
#src(35, [Wikipedia, “Sosoliso Airlines Flight 1145”. #url("https://en.wikipedia.org/wiki/Sosoliso_Airlines_Flight_1145") (snippet only, for the names of the two survivors, which the Daily Trust interview supports)])
#src(36, [Amina Alhassan, Daily Trust, “Six years after, Sosoliso crash survivor opens up”, 17 December 2011. #url("https://dailytrust.com/six-years-after-sosoliso-crash-survivor-opens-upi-never-knew-id-lose-60-schoolmates-at-a-blow/")])
#src(37, [Ryan Bergeron, CNN, “America’s Got Talent finalist proves there is life after tragedy”, 28 June 2019. #url("https://www.cnn.com/2019/06/28/health/turning-points-kechi-okwuchi-plane-crash-survivor-americas-got-talent")])
#src(38, [A. O. Oladele and J. K. Olabanji, “Burns in Nigeria: a Review”, Annals of Burns and Fire Disasters, September 2010. #url("https://pmc.ncbi.nlm.nih.gov/articles/PMC3188264/")])
#src(39, [The Punch, interview by Adebimpe Olajiga, “I wish to explore the world, no fear of flying”, 14 December 2019. #url("https://punchng.com/i-wish-to-explore-the-world-no-fear-of-flying-okwuchi-sosoliso-plane-crash-survivor/")])
#src(40, [Essence, “Kechi Okwuchi Talks Survival, Singing and Self\-Love for Face Equality Month”, 4 June 2021. #url("https://www.essence.com/entertainment/kechi-okwuchi-talks-survival-singing-and-self-love-for-face-equality-month/")])
#src(41, [The Sun, interview by Tony Ogada, “How I cope 12 years after Sosoliso plane crash”, 21 July 2018. #url("https://thesun.ng/burn-survivor-kechi-okwuchi-music/")])
#src(42, [Legit.ng, “Plane crash survivor Kechi recalls what happened during Sosoliso plane accident”, 10 December 2025. #url("https://www.legit.ng/nigeria/1687445-sosoliso-plane-crash-survivor-kechi-okwuchior-narrates-what-aircraft-down/")])

#srchead[Chapter 9. The Last Flight of the Sultan]
#src(1, [Accident Investigation Bureau (Nigeria), “Report on the Accident to ADC Airlines, Boeing 737\-2B7, Registration 5N\-BFK at Tungar Madaki, Abuja on 29th October, 2006”, report 4\/2008. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFK.pdf") (pages 2 to 73 read; history of flight page 5, survival page 21, manual page 30, handling page 34, radar page 54, crew records pages 64 to 67, findings pages 68 to 71)])
#src(2, [SKYbrary, “Performance Shear”. #url("https://skybrary.aero/articles/performance-shear")])
#src(3, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 12, “Weather Theory”, section on low\-level wind shear. #url("https://www.faa.gov/sites/faa.gov/files/14_phak_ch12.pdf")])
#src(4, [Federal Aviation Administration (United States), “Pilot’s Handbook of Aeronautical Knowledge”, FAA\-H\-8083\-25, chapter 5, “Aerodynamics of Flight”. #url("https://www.faa.gov/sites/faa.gov/files/07_phak_ch5_0.pdf") (forces page 5\-1, stalls and the critical angle in the section on stalls)])
#src(5, [The Nation (Nigeria), “Facing death taught me to live, Esther Omojafor, survivor of 2006 ADC Airline plane crash”, 30 October 2021. #url("https://thenationonlineng.net/facing-death-taught-me-to-live-esther-omojafor-survivor-of-2006-adc-airline-plane-crash")])
#src(6, [Naija Good News, “ADC plane survivor shares testimony 20 years after”, 31 October 2026. #url("https://naijagoodnews.com/article/adc-plane-survivor-shares-testimony-20-years-after")])
#src(7, [Vanguard, “From Miracle Girl to Purpose: How Esther Longe turned survival into life of impact”, 30 October 2026. #url("https://www.vanguardngr.com/2026/10/from-miracle-girl-to-purpose-how-esther-longe-turned-survival-into-life-of-impact/")])
#src(8, [BBC News, “Nigeria’s air crash sibling survivors”, 31 October 2006. #url("http://news.bbc.co.uk/2/hi/africa/6102618.stm")])
#src(9, [The Punch, “Avoidable deaths rise as emergency services snub crash, fire victims”, 25 December 2022. #url("https://punchng.com/avoidable-deaths-rise-as-emergency-services-snub-crash-fire-victims")])
#src(10, [BBC News, “Nigeria gets new Islamic leader”, 2 November 2006. #url("https://news.bbc.co.uk/2/hi/africa/6109118.stm")])
#src(11, [The Sun (Nigeria), “Maccido’s death: Family demands stricter aviation safety, accountability 20 years after”, 26 October 2026. #url("https://thesun.ng/maccidos-death-family-demands-stricter-aviation-safety-accountability-20-years-after/")])
#src(12, [BBC News, “Nigerian sultan among crash dead”, 29 October 2006. #url("https://news.bbc.co.uk/2/hi/africa/6096420.stm")])
#src(13, [Kunle Adebajo, International Centre for Investigative Reporting, “Sultan Maccido, Professor Ake, other prominent Nigerian victims of deadly air mishaps”, 11 March 2019. #url("https://www.icirnigeria.org/flashback-sultan-maccido-professor-ake-other-prominent-nigerian-victims-of-deadly-air-mishaps/")])
#src(14, [Hassan Muaz, The Eagle Online, “Sokoto Assembly adopts motion to immortalise 2006 plane crash victims”, 15 October 2020. #url("https://theeagleonline.com.ng/sokoto-assembly-adopts-motion-to-immortalise-2006-plane-crash-victims/")])
#src(15, [BBC News, “Nigerian aviation minister sacked”, 2 November 2006. #url("https://news.bbc.co.uk/2/hi/africa/6110698.stm")])
#src(16, [BBC News, “Nigerian crash airline grounded”, 30 October 2006. #url("https://news.bbc.co.uk/2/hi/africa/6097616.stm")])
#src(17, [Associated Press, “Pilot in Nigerian Crash Said to Have Ignored Advice from Air Traffic Control”, 30 October 2006. #url("https://www.aviationpros.com/home/news/10395657/pilot-in-nigerian-crash-said-to-have-ignored-advice-from-air-traffic-control")])

#srchead[Chapter 10. Dana 992 and the Fragile Peace]
#src(1, [Accident Investigation Bureau (Nigeria), “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, report DANA\/2012\/06\/03\/F, released 13 March 2017. #url("https://asn.flightsafety.org/reports/2012/20120603_MD83_5N-RAM.pdf") (body of report read to page 99; history pages 4 to 6, crew pages 10 to 15, survival page 48, conduct of flight pages 70 to 77, engines pages 78 to 89, radio transcript page 91, findings pages 92 to 94)])
#src(2, [Moni Basu, CNN, “2 sisters from Texas, family from Connecticut perish in Nigeria crash”, 5 June 2012. #url("https://edition.cnn.com/2012/06/05/us/nigeria-crash-victims")])
#src(3, [Aviation Safety Network, “Accident McDonnell Douglas DC\-9\-83 (MD\-83) 5N\-RAM, Sunday 3 June 2012”. #url("https://asn.flightsafety.org/wikibase/320925")])
#src(4, [News Agency of Nigeria via Daily Post, “Dana air crash: What FG must do to avoid re\-occurence, Victims’ families”, 1 June 2016. #url("https://dailypost.ng/2016/06/01/dana-air-crash-what-fg-must-do-avoid-re-occurence-victims-families")])
#src(5, [Eniola Akinkuotu, The Punch, “Nigeria still at high risk of plane crash, say Dana Air victims’ families”, 3 June 2019. #url("https://punchng.com/nigeria-still-at-high-risk-of-plane-crash-say-dana-air-victims-families")])
#src(6, [The Nation (Nigeria), “Tales of woe from Dana crash victims”, 22 October 2012. #url("https://thenationonlineng.net/tales-of-woe-from-dana-crash-victims/") (the airline said in the same report that claims were being processed)])
#src(7, [Premium Times, “Dana Crash Update: Coroner blames incomplete verdict on AIB”, 3 June 2014. #url("https://www.premiumtimesng.com/news/161927-dana-crash-update-coroner-blames-incomplete-verdict-aib.html")])
#src(8, [Sahara Reporters, “DANA Airliner Crash: Lack of Equipment Impedes Rescue Effort And Evacuation of Crash Victims”, 4 June 2012. #url("https://saharareporters.com/2012/06/04/dana-airliner-crash-lack-equipment-impedes-rescue-effort-and-evacuation-crash-victims")])
#src(9, [Accident Investigation Bureau Nigeria, “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, DANA\/2012\/06\/03\/F. #url("https://baaa-acro.com/sites/default/files/2021-08/5N-RAM.pdf") (pages 1, 48, 49, 93, 170 and 171)])
#src(10, [SKYbrary, “Checklists \- Purpose and Use”. #url("https://skybrary.aero/articles/checklists-purpose-and-use")])
#src(11, [SKYbrary, “Crew Resource Management (CRM)”, drawing on a paper of the Royal Aeronautical Society. #url("https://skybrary.aero/articles/crew-resource-management-crm")])
#src(12, [Aviation Test Prep, “Fuel Manifold and Distribution System Inspection”, 26 June 2026. #url("https://aviationtestprep.com/learn/fuel-manifold-and-distribution-system-inspection") (passage on turbine engines)])
#src(13, [Vanguard, “Dana air crash: Victims families to undergo rigorous process for compensation”, 23 June 2012. #url("https://vanguardngr.com/2012/06/dana-air-crash-victims-families-to-undergo-rigorous-process-for-compensation")])
#src(14, [BusinessDay, “Dana crash: 11 families receive \$1.1m”, 28 May 2013. #url("https://businessday.ng/art-and-travel/article/dana-crash-11-families-receive-1-1m")])
#src(15, [Chris Agabi and Shehu Abubakar, Daily Trust, “One year after, families berate Dana Air over compensation”, 4 June 2013. #url("https://dailytrust.com/one-year-after-families-berate-dana-air-over-compensation/")])
#src(16, [The Nation, “One year after Dana crash victims seek justice”, 2 June 2013. #url("https://thenationonlineng.net/one-year-after-dana-crash-victims-seek-justice/")])
#src(17, [The Point, “Crash: DANA Airline has abandoned us to die in misery, ground victims”, 12 February 2016. #url("https://www.thepointng.com/crash-dana-airline-has-abandoned-us-to-die-in-misery-ground-victims/")])
#src(18, [BusinessDay, “Dana Air crash, Consortium of lawyers breaks new grounds in Aviation litigation”, 25 June 2015. #url("https://businessday.ng/news/legal-business/article/dana-air-crash-consortium-of-lawyers-breaks-new-grounds-in-aviation-litigation/") (rulings of Justice Mohammed Baba Idris; the defendants had applied for time to appeal)])
#src(19, [Legal 500, “The Supreme Court of Nigeria delivers a landmark judgment in relation to the damages recoverable in fatal aviation accident claims”, 2025. #url("https://www.legal500.com/intelligence/nigeria/litigation-mediation-arbitration/the-supreme-court-of-nigeria-delivers-a-landmark-judgment-in-relation-to-the-damages-recoverable-in-fatal-aviation-accident-claims") (a commentary by lawyers; the judgment itself was not seen)])
#src(20, [YNaija, “The timeline of a chilling tragedy”, 3 June 2013. #url("https://ynaija.com/danaanniversary-the-timeline-of-a-chilling-tragedy")])
#src(21, [International Centre for Investigative Reporting, “FG Suspends Dana Air Again”, 7 October 2013. #url("https://icirnigeria.org/fg-suspends-dana-air-again")])
#src(22, [Blueprint, “Dana Air sanctioned three times in 12 years over safety issues”, 25 April 2024. #url("https://blueprint.ng/dana-air-sanctioned-three-times-in-12-years-over-safety-issues-investigation")])
#src(23, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])
#src(24, [Encomium, “3 years after Dana airline crash: Community laments govt’s unfulfilled promises”, 20 June 2015. #url("http://encomium.ng/3-years-after-dana-airline-crash-community-laments-govts-unfulfilled-promises/")])

#srchead[Chapter 11. The Soldiers]
#src(1, [The Nation (Nigeria), “Tragedies of the year: Deaths of 37 alleged illegal miners; Igbokoda NAF air crash”, 13 December 2026. #url("https://thenationonlineng.net/tragedies-of-the-year-deaths-of-37-alleged-illegal-miners-igbokoda-naf-air-crash")])
#src(2, [Erizia Rubyjeana, Arise News, “NAF Names 25 People Killed In ATR 42 Crash In Ondo”, 7 October 2026, giving the air force statement of 6 October. #url("https://www.arise.tv/naf-names-25-people-killed-in-atr-42-crash-in-ondo/") (initials are placed before surnames here)])
#src(3, [Nurudeen Lawal, Legit.ng, “NAF Crash: Families of Victims Await Remains as Wedding Plans Turn to Grief”, 10 October 2026, drawing on The Punch. #url("https://www.legit.ng/nigeria/1735392-naf-crash-families-victims-await-remains-wedding-plans-turn-grief/")])
#src(4, [Reuters, “Nigerian military aircraft crashes, killing 25”, 5 October 2026, updated 6 October 2026. #url("https://www.reuters.com/world/africa/nigerian-military-helicopter-carrying-32-passengers-crew-members-crashes-2026-10-05/")])
#src(5, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])
#src(6, [The Airside, “Nigerian Air Force ATR 42 crash: will the cause be made public?”, October 2026. #url("https://theairside.news/en/news-naf-atr42-ondo-crash")])
#src(7, [The Nation (Nigeria), “NAF recovers black box from Ondo aircraft crash site”, 6 November 2026. #url("https://thenationonlineng.net/breaking-naf-recovers-black-box-from-ondo-aircraft-crash-site")])
#src(8, [Sodiq Omolaoye, The Guardian (Nigeria), “NAF to hold wreath\-laying ceremony for Ondo crash victims as probe continues”, 26 November 2026. #url("https://guardian.ng/news/naf-to-hold-wreath-laying-ceremony-for-ondo-crash-victims-as-probe-continues/")])
#src(9, [Blueprint, “Why we can’t probe Ondo NAF aircraft crash, NSIB”, 5 October 2026. #url("https://blueprint.ng/why-we-cant-probe-ondo-naf-aircraft-crash-nsib")])
#src(10, [Nigerian Safety Investigation Bureau (Establishment) Act, 2022, section 42, “Restriction on military carrier”. #url("https://repo.podus.ai/laws/nigerian-safety-investigation-bureau-establishment-act-2022/section/42")])
#src(11, [International Civil Aviation Organization, Convention on International Civil Aviation, Article 3. #url("https://treaties.un.org/doc/publication/unts/volume%2015/volume-15-ii-102-english.pdf")])
#src(12, [Bureau of Aircraft Accidents Archives, “Crash of a Dornier DO228\-212 in Vande Ikya: 13 killed”. #url("https://baaa-acro.com/crash/crash-dornier-do228-212-vande-ikya-13-killed")])
#src(13, [The Sun (Nigeria), “Our hero, our captain: Detimbir Chia, 13\-year\-old hero of 2006 Dornier air crash, now Army Captain, says I do”, 13 April 2026. #url("https://thesun.ng/our-hero-our-captain-detimbir-chia-13-year-old-hero-of-2006-dornier-air-crash-now-army-captain-says-i-do")])
#src(14, [BBC News, “Nigeria mourns for crash generals”, 18 September 2006. #url("http://news.bbc.co.uk/2/hi/africa/5355534.stm")])
#src(15, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business")])
#src(16, [Aviation Safety Network, “Accident Beechcraft 1900D 5N\-JAH, 15 March 2008”. #url("https://aviation-safety.net/wikibase/321756")])
#src(17, [National Emergency Management Agency, “NEMA Reviews Actions Over Beechcraft” (undated meeting of late 2008, posted 7 November 2013). #url("https://nema.gov.ng/nema-reviews-actions-over-beechcraft/")])
#src(18, [Al Jazeera, “Nigerian governor killed in helicopter crash”, 16 December 2012. #url("https://www.aljazeera.com/news/2012/12/16/nigerian-governor-killed-in-helicopter-crash")])
#src(19, [Nowa Omoigui, “The Crash of NAF 911 on September 26, 1992”, about 2002. #url("http://www.gamji.com/nowa/nowa117.htm") (the fullest account, by a historian, partly from unnamed air force contacts)])
#src(20, [Nigerian Air Force, “Update on Air Accident Involving Nigerian Air Force Aircraft”, 21 February 2021. #url("https://airforce.mil.ng/news/update-on-air-accident-involving-nigerian-air-force-aircraft1580436659")])
#src(21, [Bureau of Aircraft Accidents Archives, “Crash of a Beechcraft 350 Super King Air in Kaduna: 11 killed”. #url("https://www.baaa-acro.com/crash/crash-beechcraft-350-super-king-air-kaduna-11-killed")])
#src(22, [The Star (Nigeria), “DHQ: How we lost 36 officers, soldiers in ambush, crash”, 17 August 2023. #url("https://thestar.ng/dhq-how-we-lost-36-officers-soldiers-in-ambush-crash")])
#src(23, [The Guardian (Nigeria), “AIB suspends probe of NAF plane crash in Kaduna”, 26 May 2022. #url("https://guardian.ng/news/nigeria/aib-suspends-probe-of-naf-plane-crash-in-kaduna/")])
#src(24, [The Punch, “Two years after, cause of ex\-Army chief’s plane crash unknown”, 21 May 2023. #url("https://punchng.com/two-years-after-cause-of-ex-army-chiefs-plane-crash-unknown/")])
#src(25, [The Sun (Nigeria), “Ondo crash: Tinubu approves houses for 25 victims’ families, N100m each for 19 military personnel’s families”, 27 November 2026. #url("https://thesun.ng/ondo-crash-tinubu-approves-houses-for-25-victims-families-n100m-each-for-19-military-personnels-families") (some other reports say that all 25 families were to receive the money)])
#src(26, [Arise News, “NAF Honours 25 Victims Of Igbokoda Aircraft Crash, Pledges Thorough Investigation”, 26 November 2026. #url("https://arise.tv/naf-honours-25-victims-of-igbokoda-aircraft-crash-pledges-thorough-investigation-support-for-bereaved-families")])
#src(27, [BBC News Pidgin, “Chief of Army Staff Attahiru Ibrahim burial”, 22 May 2021. #url("https://www.bbc.com/pidgin/tori-57210189.lite")])

#srchead[Twelve Accidents Side by Side]
#src(1, [Aviation Safety Network, “Vickers VC10\-1101 5N\-ABD, 20 November 1969”, quoting accident report CA\/04\/151\/C. #url("https://asn.flightsafety.org/database/record.php?id=19691120-0") (the linked report itself would not open)])
#src(2, [vc10.net, “Nigeria Airways and the VC10”, drawn from Scott Henderson, “Silent Swift Superb, The Story of the Vickers VC10”, 1998, pages 88 to 93. #url("https://vc10.net/History/nigeria_airways_and_the_vc10.html")])
#src(3, [Wikipedia, “Nigeria Airways Flight 925”, citing Flight International, “Nigeria Report Soon?”, 13 August 1970. #url("https://en.wikipedia.org/wiki/Nigeria_Airways_Flight_925")])
#src(4, [The New York Times (Reuters, Lagos, 17 September), “U.S. Pilot Blamed for Crash That Killed 157 in Nigeria”, 18 September 1975, page 11. #url("https://web.archive.org/web/20230122083933/https://www.nytimes.com/1975/09/18/archives/us-pilot-blamed-for-crash-that-killed-157-in-nigeria.html")])
#src(5, [Time, “Disasters, End of a Pilgrimage”, 5 February 1973. #url("https://time.com/archive/6840657/disasters-end-of-a-pilgrimage/")])
#src(6, [Aviation Safety Network, “Boeing 707\-3D3C JY\-ADO, 22 January 1973”. #url("https://asn.flightsafety.org/database/record.php?id=19730122-0")])
#src(7, [Presidency of Civil Aviation, Kingdom of Saudi Arabia, report on “McDonnell\-Douglas DC\-8\-61, C\-GMXQ, accident at King Abdulaziz International Airport, Jeddah, Saudi Arabia, on 11 July 1991”, as released in an ICAO Circular (93 pages, names of personnel removed by ICAO). #url("https://asn.flightsafety.org/reports/1991/19910711_DC86_C-GMXQ.pdf") (history of flight 1.1, personnel 1.5, maintenance during the deployment 1.6.2.4, radio log 1.9.2, identification 1.13.2, tyre tests 1.16.3 and 1.16.4, contracts 1.17.8.1, Transport Canada surveillance 1.17.10, analysis 2.1 to 2.3, findings 3.2, recommendations 4)])
#src(8, [Flight Safety Foundation, “Tire Failure on Takeoff Sets Stage for Fatal Inflight Fire and Crash”, Accident Prevention, September 1993. #url("https://flightsafety.org/ap/ap_sep93.pdf") (summarises the Saudi report AAR 2\-91 of June 1993 and the NTSB letter of 27 May 1993, and gives brake release at 0827.58 and the crash at 0838)])
#src(9, [Ibrahim B. Babangida, A Journey in Service, 2025, section “The C\-130 Air Crash”, pages 218 to 220. #url("https://nigeriareposit.nln.gov.ng/server/api/core/bitstreams/ff513b9c-508b-44e8-9e08-96d4a3c8828b/content") (copy in the National Library of Nigeria repository. Also quoted at length in The Guardian of Nigeria, 21 February 2025)])
#src(10, [“On this day, 26 September 1992, Nigeria’s Ejigbo C\-130 air disaster, what Newswatch uncovered”, public Facebook post, September 2026. #url("https://www.facebook.com/groups/1229858277773062/posts/2309847999774079") (summary of the Newswatch cover story of 17 May 1993, “C\-130 Crash, The Untold Story”, reported by Soji Akinrinade and others. Original story not seen)])
#src(11, [Bureau of Aircraft Accidents Archives, “Crash of a Lockheed C\-130H Hercules in Lagos, 159 killed”. #url("https://www.baaa-acro.com/crash/crash-lockheed-c-130h-hercules-lagos-159-killed")])
#src(12, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(13, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(14, [Accident Investigation Bureau, “Aircraft Accident Report 2\/2009, Bellview Airlines B737\-200 5N\-BFN at Lisa Village, 22 October 2005”. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFN.pdf") (read through an outside page reader, with the analysis and findings. Checks and defects, pages 14 to 18, 48 to 51 and 60 to 63. Text of causal factor also at #url("https://www.baaa-acro.com/crash/crash-boeing-737-2l9-lisa-117-killed"))])
#src(15, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 5N\-BFD at Port Harcourt, 10 December 2005”, report 424, July 2006. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (weather 1.1, 1.7 and 2.3, lights 1.10 and 2.1, fire cover 1.10.1 and finding xx, recorders 2.2, training 1.17, findings 3.1, cause 3.2)])
#src(16, [US Consulate Lagos, cable 05LAGOS1869, “Sosoliso Airplane Crash, Consular and NTSB Officials on Site”, 11 December 2005. #url("https://www.scoop.co.nz/stories/WL0512/S00575.htm")])
#src(17, [Accident Investigation Bureau (Nigeria), “Report on the Accident to ADC Airlines, Boeing 737\-2B7, Registration 5N\-BFK at Tungar Madaki, Abuja on 29th October, 2006”, report 4\/2008. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFK.pdf") (pages 2 to 73 read; history of flight page 5, survival page 21, manual page 30, handling page 34, radar page 54, crew records pages 64 to 67, findings pages 68 to 71)])
#src(18, [Accident Investigation Bureau (Nigeria), “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, report DANA\/2012\/06\/03\/F, released 13 March 2017. #url("https://asn.flightsafety.org/reports/2012/20120603_MD83_5N-RAM.pdf") (body of report read to page 99; history pages 4 to 6, crew pages 10 to 15, survival page 48, conduct of flight pages 70 to 77, engines pages 78 to 89, radio transcript page 91, findings pages 92 to 94)])
#src(19, [Accident Investigation Bureau (Nigeria), “Report on the Accident involving Associated Airlines Limited Embraer 120 ER aircraft with registration 5N\-BJY”, report ASSOC\/2013\/10\/03\/F. #url("https://baaa-acro.com/sites/default/files/2022-11/5N-BJY.pdf") (synopsis, history of flight pages 3 to 5, findings pages 71 to 75)])
#src(20, [The Nation (Nigeria), “Tragedies of the year: Deaths of 37 alleged illegal miners; Igbokoda NAF air crash”, 13 December 2026. #url("https://thenationonlineng.net/tragedies-of-the-year-deaths-of-37-alleged-illegal-miners-igbokoda-naf-air-crash")])
#src(21, [The Nation (Nigeria), “NAF recovers black box from Ondo aircraft crash site”, 6 November 2026. #url("https://thenationonlineng.net/breaking-naf-recovers-black-box-from-ondo-aircraft-crash-site")])
#src(22, [Human Rights Violations Investigation Commission (Oputa Panel), Report, Volume Four, Petitions No. 725 and No. 122. #url("https://atjhub.csvr.org.za/wp-content/uploads/2021/08/Oputa-Panel-Report-Volume-4.pdf") (pages 24 to 25, 311 to 313 and 321 to 322)])
#src(23, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])

#srchead[Chapter 12. The Dilemma of the Regulator]
#src(1, [United States Embassy Abuja, cable 06ABUJA3008, “Nigerian Aviation Roundup”, 17 November 2006. #url("https://scoop.co.nz/stories/WL0611/S00167.htm")])
#src(2, [The Nation (Nigeria), “Ten outstanding aviation operations leaders”, 7 June 2023. #url("https://thenationonlineng.net/ten-outstanding-aviation-operations-leaders/")])
#src(3, [Wikipedia, “Harold Demuren”. #url("https://en.wikipedia.org/wiki/Harold_Demuren") (birth date, 1995 retirement and Afrijet only)])
#src(4, [World Intellectual Property Organization, WIPO Lex, “Civil Aviation Act, 2006, Nigeria”, adopted 10 October 2006, entry into force 14 November 2006. #url("https://www.wipo.int/wipolex/en/legislation/details/15260")])
#src(5, [Civil Aviation Act (Nigeria), commencement 14 November 2006, sections 8, 12, 13 and 29, text at the Policy and Legal Advocacy Centre. #url("https://placng.org/lawsofnigeria/laws/C13.pdf")])
#src(6, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])
#src(7, [ThisDay, 1 May 2007, and follow up, “Nigerian Govt Withdraws Licences of 7 Airlines, Clears 13”, as copied to the PPRuNe forum with members comments. #url("https://pprune.org/african-aviation/274047-nigerian-govt-withdraws-licences-7-airlines-clears-13-a.html") (original This Day page not available)])
#src(8, [Federal Aviation Administration, “International Aviation Safety Assessment (IASA) Program”. #url("https://www.faa.gov/about/initiatives/iasa")])
#src(9, [Federal Aviation Administration press release, “FAA Announces Category 1 Safety Rating for Nigeria”, 23 August 2010, as carried by Aviation Pros. #url("https://aviationpros.com/home/press-release/10393787/faa-announces-category-1-safety-rating-for-nigeria")])
#src(10, [United States Embassy Abuja, cable 08ABUJA2207, “Nigeria: FAA Proposes Canceling Technical Assistance”, November 2008. #url("https://scoop.co.nz/stories/WL0811/S00180.htm")])
#src(11, [US Embassy Abuja, cable 09ABUJA361, 2 March 2009, via WikiLeaks and Scoop. #url("https://www.scoop.co.nz/stories/WL0903/S00226/cablegate-nigeria-usg-making-headway-but-still-looking-for-tailwind.htm") (paragraph 10)])
#src(12, [Nigerian Civil Aviation Authority, “The Journey So Far”. #url("https://ncaa.gov.ng/about/the-journey-so-far")])
#src(13, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business")])
#src(14, [Aviation Safety Network, “Accident Embraer EMB\-110P1A Bandeirante 5N\-AXS, 31 January 1997”. #url("https://aviation-safety.net/wikibase/324273")])
#src(15, [Aviation Safety Network, “BAC One\-Eleven 203AE 5N\-BAA, 29 July 1997”. #url("https://asn.flightsafety.org/asndb/324164")])
#src(16, [SKYbrary, “Safety Management System”. #url("https://skybrary.aero/articles/safety-management-system")])
#src(17, [Nigerian Civil Aviation Authority, “Nigeria Civil Aviation Regulations, Part 20, Safety Management”, April 2023, Amendment 4, section 20.3 and its implementing standard, on who must have a system, the accountable executive, confidential reporting and the management of change. #url("https://ncaa.gov.ng/media/2nznws3t/nig-cars-part-20-safety-management.pdf")])
#src(18, [James Reason, “Human error: models and management”, BMJ, 18 March 2000, volume 320, pages 768 to 770. #url("https://pmc.ncbi.nlm.nih.gov/articles/PMC1117770/")])
#src(19, [Accident Investigation Bureau (Nigeria), “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, report DANA\/2012\/06\/03\/F, released 13 March 2017. #url("https://asn.flightsafety.org/reports/2012/20120603_MD83_5N-RAM.pdf") (body of report read to page 99; history pages 4 to 6, crew pages 10 to 15, survival page 48, conduct of flight pages 70 to 77, engines pages 78 to 89, radio transcript page 91, findings pages 92 to 94)])
#src(20, [SKYbrary, “Just Culture”. #url("https://skybrary.aero/articles/just-culture")])
#src(21, [Nigerian Civil Aviation Authority, “NCAA Puts the Record Straight on Azman Air Suspension”, 19 March 2021. #url("https://ncaa.gov.ng/media/kkpjh0ro/ncaa-puts-the-record-straight-on-azman-air-suspension.pdf")])
#src(22, [Aviation Metric, “NCAA’s damning audit report indicts Azman Airlines over gross safety violations”, 4 April 2021. #url("https://aviationmetric.com/ncaas-damning-audit-report-indicts-azman-airlines-over-gross-safety-violations") (quotes the audit dated 2 April 2021. The audit itself has not been seen)])
#src(23, [Chinelo Obogo, “Matters arising from Azman Air’s recent suspension”, Daily Sun, 26 March 2021. #url("https://thesun.ng/matters-arising-from-azman-airs-recent-suspension/")])
#src(24, [Wole Oyebade, “Azman apologises, reshuffles management over safety violations”, The Guardian (Nigeria), 9 April 2021. #url("https://guardian.ng/business-services/aviation-business/azman-apologises-reshuffles-management-over-safety-violations")])
#src(25, [Aviation and Allied Business Journal, “NCAA Lifts Suspension On Azman Air”, 4 May 2021. #url("https://aviationbusinessjournal.aero/news-updates/ncaa-lifts-suspension-on-azman-air/")])
#src(26, [Aviation Safety Network, “Accident Boeing 727\-221F 5N\-BJN, Saturday 2 June 2012”. #url("https://aviation-safety.net/wikibase/320926") (some accounts count twelve dead on the ground)])
#src(27, [Vanguard, “Dana: Reps want Demuren’s sack, revoke of airline’s licence”, 20 December 2012. #url("https://www.vanguardngr.com/2012/12/dana-reps-want-demurens-sack-revoke-of-airlines-licence/")])
#src(28, [The Citizen via The Nigerian Voice, “DANA crash: Reps want NCAA boss sacked for negligence”, 20 December 2012. #url("https://www.thenigerianvoice.com/news/103899/dana-crash-reps-want-ncaa-boss-sacked-for-negligence.html")])
#src(29, [ActionAid Nigeria, “National Assembly Watch”, period ending 29 December 2012. #url("https://nigeria.actionaid.org/sites/nigeria/files/national_assembly_watch_december_ending_2012_0.pdf") (page 1)])
#src(30, [The Nation (Nigeria), “Dana Air crash: Senate seeks sack of NCAA DG, revocation of airline’s licence”, 30 January 2013. #url("https://thenationonlineng.net/dana-air-crash-senate-seeks-sack-of-ncaa-dg-revocation-of-airlines-licence/")])
#src(31, [The Nation (Nigeria), “Call for Demuren’s sack baseless, says NCAA”, 21 December 2012. #url("https://thenationonlineng.net/call-for-demurens-sack-baseless-says-ncaa")])
#src(32, [Emmanuel Onwubiko for the Civil Society Aviation Coalition, “RE\-Reps call for sack of DG, NCAA, Harold Demuren”, Modern Ghana, 20 December 2012. #url("https://www.modernghana.com/news/436661/re-reps-call-for-sack-of-dg-ncaa-harold-demuren.html")])
#src(33, [The Nation (Lagos), “NCAA chief Demuren removed”, 12 March 2013. #url("https://thenationonlineng.net/ncaa-chief-demuren-removed/")])
#src(34, [Channels Television, “FG Sacks NCAA Boss”, 12 March 2013. #url("https://www.channelstv.com/2013/03/12/fg-sacks-ncaa-boss/")])
#src(35, [Accident Investigation Bureau Nigeria, “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, DANA\/2012\/06\/03\/F. #url("https://baaa-acro.com/sites/default/files/2021-08/5N-RAM.pdf") (pages 13, 77, 89 to 94)])
#src(36, [Premium Times, “Why Dana plane crashed in 2012, Final Investigation Report”, 14 March 2017. #url("https://www.premiumtimesng.com/news/top-news/226080-dana-plane-crashed-2012-final-investigation-report.html")])
#src(37, [Aviation Safety Network, “Accident McDonnell Douglas DC\-9\-83 (MD\-83) 5N\-RAM, 3 June 2012”. #url("https://asn.flightsafety.org/wikibase/320925")])
#src(38, [The Will via The Nigerian Voice, “Bullet Proof Cars: House Wants Minister Sacked”, 19 December 2013. #url("https://www.thenigerianvoice.com/news/131950/bullet-proof-cars-house-wants-minister-sacked.html")])
#src(39, [TheCable and News Agency of Nigeria, “Shake\-up at NCAA, all directors fired”, 24 February 2017. #url("https://www.thecable.ng/shake-ncaa-directors-fired/")])
#src(40, [Daily Trust, “House report demands Oduah’s sack”, 7 November 2013. #url("https://dailytrust.com/house-report-demands-oduah-s-sack/")])
#src(41, [Vanguard, “N255m bullet\-proof cars: EFCC grills Oduah for 5 hours”, 3 April 2014. #url("https://www.vanguardngr.com/2014/04/n255m-bullet-proof-cars-efcc-grills-oduah-5-hours/")])
#src(42, [African Manager, “Nigeria: Heads of aviation agencies fired”, 5 March 2014. #url("https://en.africanmanager.com/nigeria-heads-of-aviation-agencies-fired/")])
#src(43, [The Guardian (Nigeria), “Court bars EFCC from inviting Oduah over bullet\-proof cars”, 3 September 2015. #url("https://guardian.ng/news/court-bars-efcc-from-inviting-oduah-over-bullet-proof-cars")])
#src(44, [The Nation (Nigeria), “Bulletproof cars: Court dismisses Oduah’s suit”, 18 February 2016. #url("https://thenationonlineng.net/bulletproof-cars-court-dismisses-oduahs-suit/") (also reports her sworn statement that the cars were in the 2013 budget and were duly procured)])
#src(45, [The Whistler, “N255m Bulletproof Cars Scandal: Court Okays Stella Oduah’s Arrest”, 6 October 2016. #url("https://thewhistler.ng/n255m-bulletproof-cars-scandal-court-okays-stella-oduah-s-arrest/")])
#src(46, [Emmanuel Azubuike, Nairametrics, “N2.5 billion case: Court clears Stella Oduah, orders N1.98 billion forfeiture”, 26 March 2026. #url("https://nairametrics.com/2026/03/26/n2-5-billion-case-court-clears-stella-oduah-orders-n1-98-billion-forfeiture/")])
#src(47, [International Centre for Investigative Reporting, “Court Dismisses FOI Request On Stella Oduah’s BMW Cars”, 29 October 2014. #url("https://www.icirnigeria.org/court-dismisses-foi-request-on-stella-oduahs-bmw-cars/")])
#src(48, [The Guardian (Nigeria), “Accident report indicts pilots, airline, NCAA in Associated’s 2013 crash”, 20 April 2018. #url("https://guardian.ng/business-services/aviation-business/accident-report-indicts-pilots-airline-ncaa-in-associateds-2013-crash") (gives a lower death toll of 12, the official report gives 16)])
#src(49, [Accident Investigation Bureau (Nigeria), “Report on the Accident involving Associated Airlines Limited Embraer 120 ER aircraft with registration 5N\-BJY”, report ASSOC\/2013\/10\/03\/F. #url("https://baaa-acro.com/sites/default/files/2022-11/5N-BJY.pdf") (synopsis, history of flight pages 3 to 5, findings pages 71 to 75)])
#src(50, [Daily Times Nigeria, “Political interference NCAA’s greatest problem, Ex\-NCAA Boss”, 8 March 2016. #url("https://dailytimesng.com/political-interference-ncaas-greatest-problem-ex-ncaa-boss/")])
#src(51, [BusinessDay, “NCAA’s autonomy is key to safety compliance, experts tell FG”, 11 March 2017. #url("https://businessday.ng/uncategorized/article/ncaas-autonomy-key-safety-compliance-experts-tell-fg/")])
#src(52, [Pulse Nigeria, “38 ministers in 63 years, See list of all Nigeria’s Aviation Ministers since 1960”, 15 November 2023. #url("https://www.pulse.ng/story/list-of-all-nigerias-aviation-ministers-since-1960-2024072620291681906") (counts are the author’s, from the names and dates given)])
#src(53, [Nigerian Civil Aviation Authority, “NCAA 20 Years of Impactful Oversight and Still Counting”, 21 January 2020. #url("https://ncaa.gov.ng/media/news/ncaa-20-years-of-impactful-oversight-and-still-counting") (list of heads with dates; gives 10 August 2010 for Category 1)])
#src(54, [Voice of America, “Senior Aviation Officials Sacked in Nigeria”, 15 May 2002. #url("https://www.voanews.com/a/a-13-a-2002-05-15-55-senior-66282617/540748.html")])
#src(55, [Joke Falaju, The Guardian (Nigeria), “Buhari directs Sirika to re\-organize aviation agencies in line with Civil Aviation Act”, 6 December 2022. #url("https://guardian.ng/news/buhari-directs-sitrika-to-re-organize-aviation-agencies-in-line-with-civil-aviation-act/")])
#src(56, [Federal Republic of Nigeria, Civil Aviation Act, 2022 (Act No. 30). #url("https://ncaa.gov.ng/media/sxxn42yu/civil-aviation-act-2022-publi9cation.pdf") (section 4(3) on directives, section 11 on the Director\-General, section 23 on the ticket charge)])
#src(57, [Daily Trust, “6 months after, FG weighs option on acting NCAA DG”, 3 July 2024. #url("https://dailytrust.com/6-months-after-fg-weighs-option-on-acting-ncaa-dg/")])
#src(58, [Daily Independent (Lagos), “Suspended DG NCAA Debunks EFCC Invitation, Pending Arraignment”, 7 June 2024. #url("https://independent.ng/suspended-dg-ncaa-debunks-efcc-invitation-pending-arraignment/")])
#src(59, [Independent Corrupt Practices and Other Related Offences Commission, “Court Dismisses Suspended NCAA DG, Captain Musa Nuhu’s Fundamental Rights Suit Against ICPC”, 21 October 2025. #url("https://icpc.gov.ng/court-dismisses-suspended-ncaa-dg-captain-musa-nuhus-fundamental-rights-suit-against-icpc/") (a statement by the winning party)])
#src(60, [Olusegun Koiki, Daily Independent (Lagos), “Disquiet In NCAA As Najomo’s Acting Tenure Ends On Thursday”, 9 December 2024. #url("https://independent.ng/disquiet-in-ncaa-as-najomos-acting-tenure-ends-on-thursday") (Nuhu asserts his innocence here)])
#src(61, [Taiwo Amodu, Nigerian Tribune, “Senate confirms Najomo as NCAA DG”, 6 February 2025. #url("https://tribuneonlineng.com/senate-confirms-najomo-as-ncaa-dg")])
#src(62, [Blueprint, “Najomo now NCAA substantive DG, Official”, 7 February 2025. #url("https://blueprint.ng/najomo-now-ncaa-substantive-dg-official/")])
#src(63, [Daily Independent (Lagos), “Dana Air Suspension: Directive Similar To Interference In NCAA Autonomy, Aviation Group”, 26 April 2024. #url("https://independent.ng/dana-air-suspension-directive-similar-to-interference-in-ncaa-autonomy-aviation-group/")])
#src(64, [TheCable, “Keyamo: Dana Air has been flying with unhealthy status”, 26 April 2024. #url("https://www.thecable.ng/keyamo-dana-air-has-been-flying-with-unhealthy-status-well-audit-all-local-airlines/")])
#src(65, [Wole Shadare, The Guardian (Nigeria) via Proshare, “Agencies ground airlines over N5b debts”, 10 June 2010. #url("https://proshare.co/articles/agencies-ground-airlines-over-n5b-debts")])
#src(66, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])
#src(67, [World Bank, “Air transport, passengers carried”, Nigeria, sum of the years 2013 to 2023. #url("https://api.worldbank.org/v2/country/NGA/indicator/IS.AIR.PSGR?format=json&per_page=100") (carriers registered in Nigeria, wherever they flew)])
#src(68, [World Bank, “Air transport, registered carrier departures worldwide”, Nigeria, sum of the years 2013 to 2023. #url("https://api.worldbank.org/v2/country/NGA/indicator/IS.AIR.DPRT?format=json&per_page=100")])
#src(69, [International Civil Aviation Organization, “Current Status of Implementation of the Safety Critical Elements of Safety Oversight Systems in the Region”, working paper SP AFI\/08 WP\/24, 2 September 2008. #url("https://www.icao.int/sites/default/files/Meetings/AMC/MA/Special%20Africa-Indian%20Ocean%20%28AFI%29%20Regional%20Air%20Navigation%20%28RAN%29%20Meeting/sp-afi_wp24_en.pdf") (section 3 and appendix B; a correlation across the first 53 states audited, published without its coefficients)])
#src(70, [SKYbrary, “S76, vicinity Lagos Nigeria, 2015”. #url("https://skybrary.aero/accidents-and-incidents/s76-vicinity-lagos-nigeria-2015")])
#src(71, [Accident Investigation Bureau, report BHNL\/2015\/08\/12\/F on the accident to Sikorsky S\-76C 5N\-BGD, 12 August 2015. #url("https://asn.flightsafety.org/reports/2015/20150812_S76_5N-BGD.pdf")])
#src(72, [TheCable, “AIB: 2020 Lagos helicopter crash caused by insufficient fuel”, 24 February 2022. #url("https://www.thecable.ng/aib-2020-lagos-helicopter-crash-caused-by-insufficient-fuel/")])
#src(73, [Olusegun Koiki, Daily Independent (Lagos), “No Fuel Left In Quorum Helicopter Tanks As At Crash Time, Preliminary Report”, 21 September 2020. #url("https://independent.ng/no-fuel-left-in-quorum-helicopter-tanks-as-at-crash-time-preliminary-report")])
#src(74, [Nigerian Safety Investigation Bureau, “Final Report on an Accident involving a Sikorsky S\-76C\+ Helicopter 5N\-BQG operated by Eastwind Aviation Logistics Services Limited”, report EAL\/2024\/10\/24\/F. #url("https://nsib.gov.ng/uploads/reports/1796037728320_Final_Report_on_5N-BQG-Eastwind.pdf") (findings and recommendations, pages 106 to 109)])
#src(75, [Chinedu Eze, Arise News, “NCAA: Airline Financial Crisis Threatens Aviation Safety, Industry Survival”, 12 December 2026. #url("https://www.arise.tv/ncaa-airline-financial-crisis-threatens-aviation-safety-industry-survival/")])
#src(76, [Chukwuemeke Iwelunmo, Daily Times (Nigeria), “NAAPE cautions NASS over 5% air ticket charge bill amendment”, 9 July 2026. #url("https://dailytimesng.com/naape-cautions-nass-over-5-air-ticket-charge-bill-amendment/")])
#src(77, [Vanguard, “NCAA warns revenue cut could jeopardise aviation safety”, 8 July 2026. #url("https://vanguardngr.com/2026/07/ncaa-warns-revenue-cut-could-jeopardise-aviation-safety")])

#srchead[Chapter 13. The Airlines That Disappeared]
#src(1, [The Eagle Online, from the News Agency of Nigeria, “Chanchangi Airline workers protest non\-payment of salary arrears”, 11 June 2013. #url("https://theeagleonline.com.ng/chanchangi-airline-workers-protest-non-payment-of-salary-arrears")])
#src(2, [NigerianFLIGHTDECK, “Chanchangi Airlines: Grounded but still dreaming of the skies”, 21 August 2016. #url("https://nigerianflightdeck.com/chanchangi-airlines-grounded-but-still-dreaming-of-the-skies/") (its figure of 40 percent has no source)])
#src(3, [Wikipedia, “Chanchangi Airlines”. #url("https://en.wikipedia.org/wiki/Chanchangi_Airlines") (used only for the number of employees. It gives 2012 as the end of flights, against 2013 in the trade press)])
#src(4, [Arise News, “Onyema: Over 100 Nigerian Airlines Have Collapsed Since Deregulation”, 4 December 2026. #url("https://www.arise.tv/onyema-over-100-nigerian-airlines-have-collapsed-since-deregulation-harsh-operating-environment-threatens-industrys-survival/")])
#src(5, [Vanguard, “How Nigeria lost 131 airlines to poor management, accidents”, 29 July 2022. #url("https://www.vanguardngr.com/2022/07/how-nigeria-lost-131-airlines-to-poor-management-accidents-investigation/") (some of its dates for other airlines are wrong)])
#src(6, [Daily Trust, “Reminiscences with Chief Gabriel Igbinedion”, 12 September 2021. #url("https://dailytrust.com/reminiscences-with-chief-gabriel-igbinedion/") (his own account. The number of the Boeing type is misprinted on the page)])
#src(7, [Seye Kehinde, City People, “Chief Igbinedion Hit It Big 36 Years Ago”, 12 March 2017. #url("https://citypeopleonline.com/chief-igbinedion-hit-big-36-years-ago/")])
#src(8, [Website of Gabriel Igbinedion, “Okada Airline”, from his biography, in two parts. #url("http://www.igbinedion.net/oair.htm") and #url("https://igbinedion.net/oair2.htm") (written in 1994 with his help)])
#src(9, [Pulse Nigeria, “This is how the Okada got its name”, 17 February 2020. #url("https://pulse.ng/news/local/how-okada-got-its-name/tx1173q")])
#src(10, [Wikipedia, “Okada Air”, citing Flight International and the Aviation Safety Network. #url("https://en.wikipedia.org/wiki/Okada_Air")])
#src(11, [Wikipedia, “Kabo Air”. #url("https://en.wikipedia.org/wiki/Kabo_Air") (the date on which the offices were sealed is given elsewhere as 27 February 2017)])
#src(12, [Hassan Auwalu Muhammad, Nigerian Tracker, “How Northern Leaders Betrayed Late Dankabo”, 19 July 2020. #url("https://nigeriantracker.com/2020/07/19/how-northern-leaders-betrayed-late-dankabo/") (opinion)])
#src(13, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])
#src(14, [Wole Shadare, Aviation Metric, “Aviation funds: Pill that fails to cure”, 13 September 2016. #url("https://aviationmetric.com/aviation-funds-pill-fails-cure/") (the total of 87 billion is my addition. The Guardian gives a different range for the loans)])
#src(15, [Wole Shadare, Aviation Metric, “How we pruned 150 airlines to 8 in 17 years, NCAA”, 26 February 2017. #url("https://aviationmetric.com/3202-2")])
#src(16, [Dan Alo, The Comet, “Danjuma, Igbinedion, 64 others lose airline licences”, 17 November 2000, as copied to a discussion group the same day. #url("https://groups.google.com/g/soc.culture.nigeria/c/LmKdc7M9YRg")])
#src(17, [ThisDay, 1 May 2007, and follow up, “Nigerian Govt Withdraws Licences of 7 Airlines, Clears 13”, as copied to the PPRuNe forum with members comments. #url("https://pprune.org/african-aviation/274047-nigerian-govt-withdraws-licences-7-airlines-clears-13-a.html") (original This Day page not available)])
#src(18, [ch\-aviation, “NCAA grounds Chanchangi, IRS Airlines over fleet requirements”, 6 November 2013. #url("https://www.ch-aviation.com/news/23111-ncaa-grounds-chanchangi-irs-airlines-over-fleet-requirements")])
#src(19, [Femi Oyewale, Encomium, “IRS Airlines’ hope of resumption dims as N4.6 billion plane crash lands”, 20 May 2014. #url("https://encomium.ng/irs-airlines-hope-of-resumption-dims-as-n4-6-billion-plane-crash-lands")])
#src(20, [TheNiche, “Aero: What a pity?”, 4 September 2016. #url("https://thenicheng.com/aero-what-a-pity/")])
#src(21, [Aviation Metric, “Nigerian airlines not financially healthy, Minister”, 8 February 2018, in which Hadi Sirika speaks of Aero flying again. #url("https://aviationmetric.com/nigerian-airlines-not-financially-healthy-minister/")])
#src(22, [Prince Okafor, Vanguard, “Grounded Airlines: How Capital Airlines shut down 2 years after re\-capitalization”, 19 December 2022. #url("https://www.vanguardngr.com/2022/12/grounded-airlines-how-capital-airlines-shut-down-2-years-after-re-capitalization/")])
#src(23, [The Punch, “Arik boss’ firms owe us N263.7bn, says AMCON”, 16 February 2017. #url("https://punchng.com/arik-boss-firms-owe-us-n263-7bn-says-amcon")])
#src(24, [Central Bank of Nigeria, “Power and Airline Intervention Facility”. #url("https://www.cbn.gov.ng/DFD/energy/paif.html") (most newspapers give 500 billion naira, which seems to include a separate fund for smaller businesses)])
#src(25, [Aviation Metric, “Aviation intervention fund fraudulent, says AMCON”, 15 October 2018. #url("https://aviationmetric.com/aviation-intervention-fund-fraudulent-says-amcon/")])
#src(26, [Channels Television, “Senate Frowns At Alleged Misuse Of 120bn Naira Aviation Bailout Fund”, 20 June 2016. #url("https://www.channelstv.com/2016/06/20/senate-frowns-at-alleged-misuse-of-120bn-naira-aviation-bailout-fund/")])
#src(27, [Wole Oyebade, The Guardian (Nigeria), “Fresh controversy over N120b aviation intervention fund”, 5 August 2016. #url("https://guardian.ng/business-services/fresh-controversy-over-n120b-aviation-intervention-fund/")])
#src(28, [Daily Post, “Flying Air Nigeria is an accident waiting to happen, Ex\-Director Warns”, 4 June 2012. #url("https://dailypost.ng/2012/06/04/flying-air-nigeria-is-an-accident-waiting-to-happen-ex-director-warns/")])
#src(29, [The Punch, “Jimoh Ibrahim, UBA disagree over N120bn aviation fund”, 23 June 2016. #url("https://punchng.com/jimoh-ibrahim-uba-disagree-n120bn-aviation-fund/")])
#src(30, [ThisDay, “Senate C’ttee Clears Jimoh Ibrahim of Alleged Diversion of Aviation Funds”, 23 June 2016. #url("https://www.thisdaylive.com/2016/06/23/senate-cttee-clears-jimoh-ibrahim-of-alleged-diversion-of-aviation-funds/") (a report of remarks at a hearing; no final committee report was seen)])
#src(31, [Omololu Ogunmade, ThisDay, as copied by ATQ News, “Aviation: We Are Dying, Airline Operators Tell Senate”, 12 September 2016. #url("https://atqnews.com/aviation-dying-airline-operators-tell-senate/") (the page spells the name Ndule)])
#src(32, [Joel Oladele, The Guardian (Nigeria), “Jimoh Ibrahim presents credentials to UN Chief as Nigeria’s envoy”, 21 April 2026. #url("https://guardian.ng/featured/jimoh-ibrahim-presents-credentials-to-un-chief-as-nigerias-envoy")])
#src(33, [BusinessDay, “We gave N35bn aviation loan to Jimoh Ibrahim, UBA insists”, 23 June 2016. #url("https://businessday.ng/banking/article/we-gave-n35bn-aviation-loan-to-jimoh-ibrahim-uba-insists/") (it describes the letter of 9 July 2010 in another way, as one from the owner to the bank with a request for the loan)])
#src(34, [The Citizen via The Nigerian Voice, “DANA crash: Reps want NCAA boss sacked for negligence”, 20 December 2012. #url("https://www.thenigerianvoice.com/news/103899/dana-crash-reps-want-ncaa-boss-sacked-for-negligence.html")])
#src(35, [Channels Television, “Senate Directs CBN To Recover N35.5bn Aviation Fund From Air Nigeria”, 29 January 2013. #url("https://channelstv.com/2013/01/29/senate-directs-cbn-to-recover-n35-5bn-aviation-fund-from-air-nigeria")])
#src(36, [The Will, as carried by The Nigerian Voice, “Dana: Senate Calls for Demuren’s Sack”, 30 January 2013. #url("https://www.thenigerianvoice.com/news/106753/dana-senate-calls-for-demuren039s-sack.html")])
#src(37, [Sahara Reporters, “Flying Coffin: How Air Nigeria Was Grounded”, 26 June 2012. #url("https://saharareporters.com/2012/06/26/flying-coffin-how-air-nigeria-was-grounded") (reports an NCAA letter of 22 June 2012; the letter itself was not seen)])
#src(38, [Jon Gambrell, Associated Press via Fox News, “Nigeria’s 2nd\-largest airline grounded for checks”, 13 June 2012. #url("https://www.foxnews.com/world/nigerias-2nd-largest-airline-grounded-for-checks")])
#src(39, [Leadership (Abuja) in AviationPros, “Air Nigeria Shuts Down In Latest Aviation Setback”, 11 September 2012. #url("https://www.aviationpros.com/airport-business/airport-infrastructure-operations/airports-municipalities/news/10777556/air-nigeria-shuts-down-in-latest-aviation-setback") (other reports put the number dismissed at more than 800)])
#src(40, [BusinessDay, “Court orders Jimoh Ibrahim to pay ex\-Air Nigeria workers N475m, nullifies sack”, 22 January 2016. #url("https://businessday.ng/companies/article/court-orders-jimoh-ibrahim-to-pay-ex-air-nigeria-workers-n475m-nullifies-sack/")])
#src(41, [Isaac Tersoo Agber, National Daily, “Court orders Jimoh Ibrahim to pay N475, 280, 492.48 to 5 ex Air Nigeria staff”, 21 January 2016, on suit NICN\/LA\/481\/2012. #url("https://nationaldailyng.com/court-orders-jimoh-ibrahim-to-pay-n475-280-492-48-to-5-ex-air-nigeria-staff/") (the two papers spell the names of the workers differently)])
#src(42, [News Agency of Nigeria via The Guardian (Nigeria), “Arik Air requires N10bn to resume full operations”, 12 February 2017. #url("https://guardian.ng/news/arik-air-requires-n10bn-to-resume-full-operations/")])
#src(43, [Premium Times, “How Arik Airline accumulated huge non\-performing loans, AMCON”, 15 February 2017. #url("https://www.premiumtimesng.com/news/headlines/223623-arik-airline-accumulated-huge-non-performing-loans-amcon.html")])
#src(44, [Chinedu Eze, ThisDay, “As Arik Air Continue to Decline”, 6 February 2026. #url("https://www.thisdaylive.com/2026/02/06/as-arik-air-continue-to-decline/")])
#src(45, [ThisDay, as copied by BarristerNG, “Arik: I Have Initiated Settlement with AMCON, Arumemi\-Ikhide Tells Court”, 23 February 2017. #url("https://barristerng.com/arik-initiated-settlement-amcon-arumemi-ikhide-tells-court/") (the page gives his first name as Joseph)])
#src(46, [Channels Television, “Alleged N76bn Fraud: EFCC Arraigns Kuru, Four Others, Defendants Plead Not Guilty”, 20 January 2025. #url("https://www.channelstv.com/2025/01/20/alleged-n76bn-fraud-efcc-arraigns-kuru-four-others-defendants-plead-not-guilty")])
#src(47, [Ngozi Ekugo, BusinessDay, “Court admits evidence of Arumemi\-Ikhide acknowledging Arik air’s debt to AMCON in trial”, 29 October 2026. #url("https://businessday.ng/news/legal-business/article/court-admits-evidence-of-arumemi-ikhide-acknowledging-arik-airs-debt-to-amcon-in-trial")])
#src(48, [Premium Times, “EFCC witness disputes Union Bank debt claim in Arik Air receivership trial”, 26 October 2026. #url("https://www.premiumtimesng.com/news/top-news/920434-efcc-witness-disputes-union-bank-debt-claim-in-arik-air-receivership-trial.html")])
#src(49, [Lukman Olabiyi, The Sun (Nigeria), “EFCC witness admits Union Bank granted facilities to Arik Air”, 12 December 2026. #url("https://thesun.ng/efcc-witness-admits-union-bank-granted-facilities-to-arik-air")])
#src(50, [Kazeem Kasali, TVC News, “N76bn, \$31.5m Fraud: Witness Says Union Bank Confirmed Arik Air’s Foreign Loan Was Performing”, 10 December 2026. #url("https://www.tvcnews.tv/n76bn-31-5m-fraud-witness-says-union-bank-confirmed-arik-airs-foreign-loan-was-performing/")])
#src(51, [ch\-aviation, “Lagos court upholds AMCON receivership of Arik Air”, 29 June 2026. #url("https://www.ch-aviation.com/news/168897-lagos-court-upholds-amcon-receivership-of-arik-air")])
#src(52, [Ayodele Oluwafemi, TheCable, “AMCON: Smear campaign won’t deter us from recovering N455bn debt from Arik, its affiliates”, 14 March 2025. #url("https://www.thecable.ng/amcon-smear-campaign-wont-deter-us-from-recovering-n455bn-debt-from-arik-its-affiliates/")])
#src(53, [The Punch, “AMCON takes over Aero Contractors”, 6 February 2016. #url("https://punchng.com/amcon-takes-over-aero-contractors")])
#src(54, [Okwudili Ben Sidiq, Mobolaji Stephens Stephens, Tochi Clement Nwachukwu and Ibrahim Ayinla Akorede, “Analytical trends in airlines registrations and failures in Nigeria air business”, Discovery 60, e9d1412, 2024. #url("https://discoveryjournals.org/discovery/current_issue/v60/n334/e9d1412.pdf") (read in full. Some of its charts do not match its tables, and the tables are used here)])
#src(55, [Chinedu Eze, ThisDay, “Report Attributes Failure of Nigerian Carriers to Poor Government Policies, Airline Leadership”, 5 April 2024. #url("https://www.thisdaylive.com/2024/04/05/report-attributes-failure-of-nigerian-carriers-to-poor-government-policies-airline-leadership/") (on the study by Uhuegho, Daradara, Jibril and Okafor, “Causes of Failure in Domestic Airlines in Nigeria Aviation Market”, 2019, whose own text could not be opened)])
#src(56, [D. C. Okere, K. O. Uhuegho and S. M. Agu, “Assessment of Commercial Airlines Entry and Exit in Nigerian Aviation Industry”, Journal of Contemporary Social Research 10, number 2, 2026, pages 62 to 79. #url("https://doi.org/10.5281/zenodo.23168884") (read in full. Tables 1 and 8, and the figure of 113 people in the study of 2019)])
#src(57, [EbunOluwa Ojebode, “Causes of Airline Failure: A Study of Defunct African Airlines”, thesis, Finland, 2022. #url("https://www.theseus.fi/handle/10024/788493") (summary only)])
#src(58, [Joseph Amankwah\-Amoah, Yaw A. Debrah and Moses Acquaah, “Business failures in institutionally weak environments”, International Business Review, 2023, as accepted for publication. #url("https://kar.kent.ac.uk/101281/1/2024IBR_May2023_accepted.pdf") (pages 14 to 29)])
#src(59, [Lucy Budd, Graham Francis, Ian Humphreys and Stephen Ison, “Grounded: Characterising the market exit of European low cost airlines”, Journal of Air Transport Management 34, 2014, pages 78 to 85. #url("https://repository.lboro.ac.uk/articles/journal_contribution/9451205") (summary only)])
#src(60, [Abiola Odutola, Nairametrics, “Why Airlines fail in Nigeria”, 26 April 2021. #url("https://nairametrics.com/2021/04/26/why-airlines-fail-in-nigeria/")])
#src(61, [ThisDay, “Nigeria: Clearing Disused Aircraft from Airports”, as copied by Kathryn’s Report, 20 July 2013. #url("http://www.kathrynsreport.com/2013/07/nigeria-clearing-disused-aircrafts-from.html")])
#src(62, [The African Aviation Tribune, “FAAN adamant on abandoned aircraft issue”, 17 January 2013. #url("http://www.theafricanaviationtribune.com/2013/01/nigeria-faan-adamant-on-abandoned.html")])
#src(63, [Urban Ghosts Media, as copied by Jimi Disu, “A Graveyard of Abandoned Airliners at Benin City Airport, Nigeria”, 29 March 2016. #url("https://jimidisu.com/a-graveyard-of-abandoned-airliners-at-benin-city-airport-nigeria-urbanghostmedia/")])
#src(64, [Wole Oyebade, The Guardian (Nigeria), as copied by Law and Society Magazine, “Nigeria: The making of world’s largest aircraft cemetery”, 12 April 2021. #url("https://lawandsocietymagazine.com/nigeria-the-making-of-worlds-largest-aircraft-cemetery/")])
#src(65, [Brand Visibility, “Nigerian Airlines Brands: Catalogue Of Failed Ventures”, 7 February 2025. #url("https://brandvisibility.com.ng/nigerian-airlines-brands-catalogue-of-failed-ventures/") (the count may repeat an older one)])

#srchead[Chapter 14. The Economics of Keeping Aircraft Flying]
#src(1, [Accident Investigation Bureau Nigeria, “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, DANA\/2012\/06\/03\/F. #url("https://baaa-acro.com/sites/default/files/2021-08/5N-RAM.pdf") (pages 18 to 28, 61, 62, 80 to 88, 97)])
#src(2, [Pratt and Whitney, “JT8D Engine”, company product page, archived 25 May 2011. #url("https://web.archive.org/web/20110525022559/http:/www.pw.utc.com/products/commercial/jt8d.asp")])
#src(3, [Jon Gambrell, Associated Press, “Investigation into 2012 Nigeria plane crash faults pilots”, 14 March 2017. #url("https://apnews.com/general-news-international-news-acf8cce1326c4a6c8700330256549b05")])
#src(4, [Arise News, “Onyema: Over 100 Nigerian Airlines Have Collapsed Since Deregulation”, 4 December 2026. #url("https://www.arise.tv/onyema-over-100-nigerian-airlines-have-collapsed-since-deregulation-harsh-operating-environment-threatens-industrys-survival/")])
#src(5, [Chinedu Eze, Arise News, “NCAA: Airline Financial Crisis Threatens Aviation Safety, Industry Survival”, 12 December 2026. #url("https://www.arise.tv/ncaa-airline-financial-crisis-threatens-aviation-safety-industry-survival/")])
#src(6, [Chris Aligbe, “A Decade of Aviation Regulation”, ThisDay, 31 October 2016. #url("https://www.thisdaylive.com/2016/10/31/a-decade-of-aviation-regulation/") (opinion by an industry consultant)])
#src(7, [Aviation Safety Network, “Accident Boeing 727\-231 5N\-BBG, 7 November 1996”. #url("https://asn.flightsafety.org/wikibase/324342")])
#src(8, [Aviation Safety Network, “Accident BAC One\-Eleven 525FT 5N\-ESF, 4 May 2002”. #url("https://asn.flightsafety.org/asndb/323061")])
#src(9, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 Aircraft Registered 5N\-BFD”, July 2006. #url("https://baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (page 4 for age and owner, page 23 for cause)])
#src(10, [Aviation Safety Network, “Accident Boeing 737\-2L9 5N\-BFN, 22 October 2005”. #url("https://asn.flightsafety.org/wikibase/322312")])
#src(11, [Aviation Safety Network, “Accident Boeing 737\-2B7 5N\-BFK, 29 October 2006”. #url("https://asn.flightsafety.org/wikibase/322083")])
#src(12, [Aviation Safety Network, “Accident McDonnell Douglas DC\-9\-83 (MD\-83) 5N\-RAM, 3 June 2012”. #url("https://asn.flightsafety.org/wikibase/320925")])
#src(13, [Wole Shadare, Aviation Metric, “Accidents, aircraft age: An unending discourse”, 1 May 2018. #url("https://aviationmetric.com/accidents-aircraft-age-an-unending-discourse/")])
#src(14, [Vanguard, “Age of Nigeria’s airlines fleet not an issue in aviation safety: Experts”, 11 November 2018. #url("https://www.vanguardngr.com/2018/11/age-of-nigerias-airlines-fleet-not-an-issue-in-aviation-safety-experts/")])
#src(15, [International Air Transport Association, “Blocked Funds Drop to \$1.8 billion with Major Clearance in Nigeria, Challenges Persist”, 2 June 2024. #url("https://www.iata.org/en/pressroom/2024-releases/2024-06-02-01/")])
#src(16, [Federal Ministry of Information, “Keyamo Showcases Nigeria’s Aviation Financing Reforms At Aviation Working Group Meeting In London”, 20 May 2026. #url("https://fmino.gov.ng/keyamo-showcases-nigerias-aviation-financing-reforms-at-aviation-working-group-meeting-in-london/")])
#src(17, [Federal Ministry of Information, “Nigeria’s Aviation Score On CTC Compliance Index Rises To 75.5%, Country Removed From Watch\-list”, October 2024. #url("https://fmino.gov.ng/nigerias-aviation-score-on-ctc-compliance-index-rises-to-75-5-country-removed-from-watch-list/")])
#src(18, [SKYbrary, “C Check”. #url("https://skybrary.aero/articles/c-check")])
#src(19, [SKYbrary, “A Check”. #url("https://skybrary.aero/articles/check-1")])
#src(20, [SKYbrary, “D Check”. #url("https://skybrary.aero/articles/d-check-0")])
#src(21, [Accident Investigation Bureau, “Aircraft Accident Report 2\/2009, Bellview Airlines B737\-200 5N\-BFN at Lisa Village, 22 October 2005”. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFN.pdf") (read through an outside page reader, with the analysis and findings. Checks and defects, pages 14 to 18, 48 to 51 and 60 to 63. Text of causal factor also at #url("https://www.baaa-acro.com/crash/crash-boeing-737-2l9-lisa-117-killed"))])
#src(22, [Jake Hardiman, Simple Flying, “What Do Pilots Check On An Aircraft Before Flight?”, 18 May 2021. #url("https://simpleflying.com/what-do-pilots-check-on-an-aircraft-before-flight/") (draws on SKYbrary and the Aircraft Owners and Pilots Association)])
#src(23, [Federal Aviation Administration, Advisory Circular 91\-82A, “Fatigue Management Programs for In\-Service Issues”, 23 August 2011. #url("https://www.faa.gov/documentLibrary/media/Advisory_Circular/AC_91-82A.pdf") (Appendix 4)])
#src(24, [BusinessDay, “FX shift: More troubles for airline as operators abandon aircraft overseas”, 6 July 2016. #url("https://businessday.ng/business-economy/article/fx-shift-more-troubles-for-airline-as-operators-abandon-aircraft-overseas/")])
#src(25, [The Punch, “Forex: Domestic operators lament over 40 aircraft grounded abroad”, 4 September 2023. #url("https://punchng.com/forex-domestic-operators-lament-over-40-aircraft-grounded-abroad")])

#srchead[Chapter 15. The Culture of Silence]
#src(1, [Ibrahim Apekhade Yusuf, The Nation (Lagos), “10 years after Bellview crash: It’s been tough living without our breadwinner”, 18 October 2015. #url("https://thenationonlineng.net/10-years-after-bellview-crash-its-been-tough-living-without-our-breadwinner/") (interview with Esther Ekene; the ages in 2010 are worked out from those she gives)])
#src(2, [The Aviation Herald via AeroInside, “Bellview B732 near Lagos on Oct 22th 2005”, updated 17 February 2013. #url("https://www.aeroinside.com/2024/bellview-b732-near-lagos-on-oct-22th-2005-near-vertical-impact-shortly-after-takeoff-for-unknown-reasons") (says the report was completed in February 2009 and not published until February 2013)])
#src(3, [African Manager, “Nigeria investigators release reports of air crashes”, 17 February 2013. #url("https://en.africanmanager.com/nigeria-investigators-release-reports-of-air-crashes-2/")])
#src(4, [International Civil Aviation Organization, Annex 13, Aircraft Accident and Incident Investigation, eleventh edition, 2016. #url("https://www.icao.int/sites/default/files/sp-files/SAM/Documents/2016-AIG-RECORDSPRO/Anx%2013_11th%20Ed_en.pdf") (paragraphs 3.1, 5.12, 6.5 and 6.6)])
#src(5, [SKYbrary, “Just Culture”. #url("https://skybrary.aero/articles/just-culture")])
#src(6, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(7, [Aviation Safety Network, “Accident BAC One\-Eleven 525FT 5N\-ESF, 4 May 2002”. #url("https://asn.flightsafety.org/asndb/323061") (duration given as 6 months)])
#src(8, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 Aircraft Registered 5N\-BFD”, July 2006. #url("https://baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (covering letter dated 20 July 2006)])
#src(9, [Right to Know Initiative, “Campaign for access to the reports of Air Crash Investigations in Nigeria”, 2012. #url("https://r2knigeria.org/index.php/campaigns/aircraft-investigation-in-nigeria-campaign")])
#src(10, [Aviation Safety Network, “Accident Boeing 737\-2B7 5N\-BFK, 29 October 2006”. #url("https://asn.flightsafety.org/wikibase/322083") (report number 4\/2008)])
#src(11, [Aviation Safety Network, “Accident Beechcraft 1900D 5N\-JAH, 15 March 2008”. #url("https://aviation-safety.net/wikibase/321756") (duration given as 7 years and 2 months)])
#src(12, [Aviation Safety Network, “Accident McDonnell Douglas DC\-9\-83 (MD\-83) 5N\-RAM, 3 June 2012”. #url("https://asn.flightsafety.org/wikibase/320925") (duration given as 4 years and 9 months)])
#src(13, [Blueprint, “Pilot’s error, poor regulatory oversight caused Associated Air accident, AIB”, 19 April 2018. #url("https://blueprint.ng/pilots-error-poor-regulatory-oversight-caused-associated-air-accident-aib/")])
#src(14, [International Air Transport Association, “2025 Safety Report”, press release, 9 March 2026. #url("https://www.iata.org/en/pressroom/2026-releases/2026-03-09-01/")])
#src(15, [Vanguard, “Senate, accident bureau disagree over report on plane crashes”, 19 October 2010. #url("https://www.vanguardngr.com/2010/10/senate-accident-bureau-disagree-over-report-on-plane-crashes/")])
#src(16, [Sunday Punch, “Why FG’ll not release Dana’s black box record, Investigation”, 9 June 2012, reposted by Eagle Eye Report. #url("https://eagleyereportconnect.blogspot.com/2012/06/why-fgll-not-release-danas-black-box.html") (blog copy; the original page was not found)])
#src(17, [Vanguard, “7 yrs after, Belview crash report not ready”, 21 June 2012. #url("https://www.vanguardngr.com/2012/06/7-yrs-after-belview-crash-report-not-ready-aib/")])
#src(18, [Vanguard, “AIB faults Senate’s claim on air accident reports”, 30 November 2015. #url("https://www.vanguardngr.com/2015/11/aib-faults-senates-claim-on-air-accident-reports/")])
#src(19, [News Agency of Nigeria via Daily Post, “Dana air crash: What FG must do to avoid re\-occurence, Victims’ families”, 1 June 2016. #url("https://dailypost.ng/2016/06/01/dana-air-crash-what-fg-must-do-avoid-re-occurence-victims-families")])
#src(20, [Eniola Akinkuotu, The Punch, “Nigeria still at high risk of plane crash, say Dana Air victims’ families”, 3 June 2019. #url("https://punchng.com/nigeria-still-at-high-risk-of-plane-crash-say-dana-air-victims-families")])
#src(21, [News Agency of Nigeria via The Eagle Online, “Coroner refuses to compel AIB to produce crashed Dana plane’s documents”, 22 May 2013. #url("https://theeagleonline.com.ng/coroner-refuses-to-compel-aib-to-produce-crashed-dana-planes-documents/")])
#src(22, [Accident Investigation Bureau Nigeria, “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, DANA\/2012\/06\/03\/F. #url("https://baaa-acro.com/sites/default/files/2021-08/5N-RAM.pdf") (pages 2 and 89)])
#src(23, [The Punch, “Dana air crash: Twenty\-six families write Amaechi, demand final AIB report”, 16 October 2016. #url("https://punchng.com/dana-air-crash-twenty-six-families-write-amaechi-demand-final-aib-report/")])
#src(24, [The Guardian (Nigeria), “Victims’ counsels urge release of final accident report on Dana Air”, 14 October 2016. #url("https://guardian.ng/news/victims-counsels-urge-release-of-final-accident-report-on-dana-air/")])
#src(25, [Premium Times, “Why Dana plane crashed in 2012, Final Investigation Report”, 14 March 2017. #url("https://www.premiumtimesng.com/news/top-news/226080-dana-plane-crashed-2012-final-investigation-report.html")])
#src(26, [The Guardian (Nigeria), “AIB releases final report on Dana plane crash”, 14 March 2017. #url("https://guardian.ng/news/aib-releases-final-report-on-dana-plane-crash/")])
#src(27, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])
#src(28, [Sahara Reporters, “Jonathan Signs Freedom Of Information Law”, 31 May 2011. #url("https://saharareporters.com/2011/05/31/jonathan-signs-freedom-information-law") (snippet only, page not opened)])
#src(29, [International Centre for Investigative Reporting, “Court Dismisses FOI Request On Stella Oduah’s BMW Cars”, 29 October 2014. #url("https://www.icirnigeria.org/court-dismisses-foi-request-on-stella-oduahs-bmw-cars/")])
#src(30, [The Nation (Nigeria), “Bulletproof cars: Court dismisses Oduah’s suit”, 18 February 2016. #url("https://thenationonlineng.net/bulletproof-cars-court-dismisses-oduahs-suit/") (also reports her sworn statement that the cars were in the 2013 budget and were duly procured)])
#src(31, [The Will via The Nigerian Voice, “Bullet Proof Cars: House Wants Minister Sacked”, 19 December 2013. #url("https://www.thenigerianvoice.com/news/131950/bullet-proof-cars-house-wants-minister-sacked.html")])
#src(32, [Nigerian Safety Investigation Bureau (Establishment) Act, 2022, section 44, text at Citizens’ Gavel. #url("https://repo.podus.ai/laws/nigerian-safety-investigation-bureau-establishment-act-2022/section/44/")])
#src(33, [Daily Independent (Lagos), “AIB\-N Releases Final Accident Reports Of Max Air, Azman Air, Police Airwing”, 25 May 2022. #url("https://independent.ng/aib-n-releases-final-accident-reports-of-max-air-azman-air-police-airwing/")])
#src(34, [Wole Shadare, Aviation Metric, “Why safety recommendations should be implemented, by Olateru”, 15 October 2019. #url("https://aviationmetric.com/why-safety-recommendations-should-be-implemented-by-olateru/")])
#src(35, [Catherine Okonkwo, Arise News, “NSIB Releases 14 Accident Reports, Issues 81 Safety Recommendations”, 2 December 2026. #url("https://www.arise.tv/nsib-releases-14-accident-reports-issues-81-safety-recommendations/")])
#src(36, [Arise News, “NSIB Releases 14 Accident Reports, Issues 81 Safety Recommendations”, 2 December 2026. #url("https://www.arise.tv/nsib-releases-14-accident-reports-issues-81-safety-recommendations/")])
#src(37, [Radio Nigeria Lagos, “NSIB Moves to Improve Safety Compliance with New Recommendation Tracking Office”, 15 August 2026. #url("https://radionigerialagos.gov.ng/nsib-moves-to-improve-safety-compliance-with-new-recommendation-tracking-office/")])
#src(38, [ThisDay, “NSIB Documents 227 Deaths In 14 Accident Reports”, 30 November 2026. #url("https://www.thisdaylive.com/2026/11/30/nsib-documents-227-deaths-in-14-accident-reports/")])
#src(39, [Nigerian Safety Investigation Bureau, “Final Report on an Accident involving a Sikorsky S\-76C\+ Helicopter 5N\-BQG operated by Eastwind Aviation Logistics Services Limited”, report EAL\/2024\/10\/24\/F. #url("https://nsib.gov.ng/uploads/reports/1796037728320_Final_Report_on_5N-BQG-Eastwind.pdf") (findings and recommendations, pages 106 to 109)])
#src(40, [Federal Republic of Nigeria, Civil Aviation Act, 2022 (Act No. 30). #url("https://ncaa.gov.ng/media/sxxn42yu/civil-aviation-act-2022-publi9cation.pdf") (section 46(5), and section 90 on protection of informants)])
#src(41, [Daily Post, “Flying Air Nigeria is an accident waiting to happen, Ex\-Director Warns”, 4 June 2012. #url("https://dailypost.ng/2012/06/04/flying-air-nigeria-is-an-accident-waiting-to-happen-ex-director-warns/")])
#src(42, [Tolu Orekoya, YNaija, “Bitter former employee or whistle blower? The case of Air Nigeria’s John Nnorom”, 5 June 2012. #url("https://ynaija.com/ex-employee-with-an-axe-to-grind-or-ousted-whistle-blower-the-case-of-air-nigerias-john-nnorom/")])
#src(43, [Premium Times, “Police withdraw fraud charges against Jimoh Ibrahim’s former director”, 16 May 2013. #url("https://www.premiumtimesng.com/news/134528-police-withdraw-fraud-charges-against-jimoh-ibrahims-former-director.html")])
#src(44, [Jon Gambrell, Associated Press via Fox News, “Nigeria’s 2nd\-largest airline grounded for checks”, 13 June 2012. #url("https://www.foxnews.com/world/nigerias-2nd-largest-airline-grounded-for-checks")])
#src(45, [Sahara Reporters, “Flying Coffin: How Air Nigeria Was Grounded”, 26 June 2012. #url("https://saharareporters.com/2012/06/26/flying-coffin-how-air-nigeria-was-grounded") (reports an NCAA letter; the letter itself was not seen)])

#srchead[Chapter 16. Lessons from Elsewhere]
#src(1, [US Federal Aviation Administration, “FAA Gives Republic of Korea IASA Rating of Category 2”, release 01\-58, 17 August 2001, reproduced by the US Department of State. #url("https://usinfo.org/wf-archive/2001/010820/epf102.htm")])
#src(2, [Park Sung\-woo, Reuters, “Korea Says FAA to Downgrade Safety Rating”, 17 August 2001. #url("https://mail.code7700.com/pdfs/kal_faa_downgrade_2001-08-18.pdf") (archived copy hosted by Code7700)])
#src(3, [UPI, “Korea air safety upgrade acknowledged”, 7 December 2001. #url("https://www.upi.com/Top_News/2001/12/07/Korea-air-safety-upgrade-acknowledged/UPI-86821007754105/") (the 111 days are counted by the author from the two announcement dates)])
#src(4, [Nairametrics, “NCAA debunks U.S. ban on Nigerian airlines; De\-listing due to inactivity, not safety issues”, 3 September 2024. #url("https://nairametrics.com/2024/09/03/ncaa-debunks-u-s-ban-on-nigerian-airlines-de-listing-due-to-inactivity-not-safety-issues/")])
#src(5, [Nigeria Civil Aviation Authority, “Nigeria Ready for FAA Category 1 Reassessment \- Capt. Najomo”, 30 July 2026. #url("https://ncaa.gov.ng/media/news/nigeria-ready-for-faa-category-1-reassessment-capt-najomo/")])
#src(6, [US National Transportation Safety Board, investigation DCA97MA058, Korean Air Flight 801, Nimitz Hill, Guam, 6 August 1997. #url("https://www.ntsb.gov/investigations/pages/dca97ma058.aspx")])
#src(7, [Andrzej Jeziorski, Flight International, “Humbled Korean Air stages management upheaval”, 28 April 1999. #url("https://www.flightglobal.com/ops-safety/1999/04/humbled-korean-air-stages-management-upheaval/")])
#src(8, [Andrzej Jeziorski, Flight International, “KAL launches \$200 million safety reforms”, 21 July 1999. #url("https://www.flightglobal.com/ops-safety/1999/07/kal-launches-200-million-safety-reforms/")])
#src(9, [Hyung\-jin Kim, Associated Press, carried by KOMO News, “South Korean plane crash report finds bird strike evidence but cause remains undetermined”, 27 January 2025. #url("https://komonews.com/news/nation-world/south-korean-plane-crash-jeju-air-preliminary-report-finds-bird-strike-evidence-baikal-teals-but-cause-remains-undetermined-aviation-and-railway-accident-investigation-board-black-boxes-flight-data-recorder-cockpit-muan-international-airport-boeing-787")])
#src(10, [Go Gwi\-Han, Kyunghyang Shinmun (English edition), “Nearly two years after Jeju Air crash, answers remain elusive”, 20 December 2026. #url("https://khan.co.kr/en/article/202612201426007")])
#src(11, [Jake Nelson, Australian Aviation, “South Korea admits concrete mound in Jeju Air crash was unsafe”, 12 January 2026. #url("https://australianaviation.com.au/2026/01/south-korea-admits-concrete-mound-in-jeju-air-crash-was-unsafe/") (I found no published final accident report as of December 2026)])
#src(12, [US Federal Aviation Administration, “International Aviation Safety Assessment (IASA) Program”, country list dated 18 April 2025. #url("https://www.faa.gov/sites/faa.gov/files/IASAWSR119r.pdf")])
#src(13, [Al Jazeera, “Indonesia clears major airlines”, 26 June 2007. #url("https://www.aljazeera.com/news/2007/6/26/indonesia-clears-major-airlines")])
#src(14, [World Bank, “Air transport, passengers carried”, Nigeria, Korea, Indonesia, Ghana and Ethiopia, 2019. #url("https://api.worldbank.org/v2/country/NGA;KOR;IDN;GHA;ETH/indicator/IS.AIR.PSGR?format=json&per_page=100&date=2019")])
#src(15, [US Federal Aviation Administration, “FAA Announces Aviation Safety Rating for Indonesia”, 15 August 2016. #url("https://www.aviationpros.com/home/press-release/12244429/federal-aviation-administration-faa-faa-announces-aviation-safety-rating-for-indonesia")])
#src(16, [Associated Press in Dawn, “EU bans all Indonesian airlines”, 29 June 2007. #url("https://www.dawn.com/news/253869")])
#src(17, [European Commission, Commission Regulation (EC) No 787\/2007 of 4 July 2007, recitals 21 to 25. #url("https://eur-lex.europa.eu/eli/reg/2007/787/oj/eng")])
#src(18, [Indonesia, “Indonesia Progress of Implementing the State Safety Programme”, ICAO working paper AN\-Conf\/13\-WP\/278, October 2018. #url("https://www.icao.int/sites/default/files/Meetings/2018/AN-CONF-13/Documentation/WP/wp_278_en.pdf")])
#src(19, [Agnes Anya, The Jakarta Post, “EU lifts ban on all Indonesian airlines”, 15 June 2018. #url("https://www.thejakartapost.com/news/2018/06/15/eu-lifts-ban-on-all-indonesian-airlines")])
#src(20, [European Commission, press release IP\/16\/2176 on the EU air safety list, 16 June 2016. #url("https://web.archive.org/web/20160623214645/http:/europa.eu/rapid/press-release_IP-16-2176_en.htm")])
#src(21, [Gregory Polek, Business Jet Traveler, “Lion Air Crash Report Cites Failures by Boeing, FAA, and Crew”, 28 October 2019. #url("https://bjtonline.com/business-jet-news/lion-air-crash-report-cites-failures-by-boeing-faa-and-crew")])
#src(22, [Ian Petchenik, Flightradar24, “Indonesian investigators release final Lion Air 610 crash report”, 25 October 2019. #url("https://www.flightradar24.com/blog/flight-tracking-news/major-incident/indonesian-investigators-release-final-lion-air-610-crash-report/") (summary of the KNKT report; the count of nine factors is from press reports)])
#src(23, [Al Jazeera, “Technical fault, poor piloting to blame for Indonesian air crash”, 10 November 2022. #url("https://www.aljazeera.com/news/2022/11/10/technical-fault-pilot-error-to-blame-for-indonesian-air-crash")])
#src(24, [US Embassy Accra, “Update on Ghana Airways Crisis”, cable 04ACCRA1583, 2 August 2004. #url("https://wikileaks.jcvignoli.com/cable_04ACCRA1583")])
#src(25, [Chris Mburu, Daily Nation, “Ghanaian airline folds again”, 16 May 2010, carried by GhanaWeb. #url("https://www.ghanaweb.com/GhanaHomePage/NewsArchive/Ghanaian-airline-folds-again-182160") (other accounts date the formal liquidation of Ghana Airways to June 2005)])
#src(26, [SOAS Development Leadership Dialogue, “Flying High: A Case Study of Ethiopian Airlines”, March 2025. #url("https://www.soas.ac.uk/sites/default/files/2025-04/SOAS%20Ethiopian%20Airlines%20Case%20Study.pdf")])
#src(27, [Sapa\-AFP in Mail & Guardian, “‘One\-plane’ Nigeria airways to be relaunched”, 29 April 2003. #url("https://mg.co.za/business/2003-04-29-one-plane-nigeria-airways-to-be-relaunched/")])
#src(28, [GhanaWeb, “US Downgrades Ghana’s Air Safety Rating”, 18 January 2008. #url("https://www.ghanaweb.com/GhanaHomePage/NewsArchive/artikel.php?ID=137792") (a search result for an AIN report suggests the downgrade may have been known in October 2006; that page could not be opened)])
#src(29, [Seth J. Bokpe and Joseph Kpormegbe, Graphic Online, “Ghana’s aviation safety best in Africa”, 30 July 2019. #url("https://www.graphic.com.gh/news/general-news/ghana-news-ghana-s-aviation-safety-best-in-africa.html")])
#src(30, [International Directory of Company Histories, “Ethiopian Airlines”, at Encyclopedia.com. #url("https://www.encyclopedia.com/books/politics-and-business-magazines/ethiopian-airlines")])
#src(31, [Aviation Safety Network, “Accident Boeing 737\-8AS ET\-ANB, Monday 25 January 2010”, with the probable causes given in the Lebanese report. #url("https://aviation-safety.net/wikibase/321367")])
#src(32, [Ethiopian Airlines, “Ethiopian Airlines Refutes ET 409 Crash Report”, 17 January 2012. #url("https://corporate.ethiopianairlines.com/Press-release-open-page/ethiopian-airlines-refutes-et-409-crash-report---17-january-2012")])
#src(33, [Africanews, “Ethiopia: State investigators releases final report on deadly 2019 Boeing 737\-8 Max crash”, 24 December 2022. #url("https://www.africanews.com/2022/12/24/ethiopia-state-investigators-releases-final-report-on-deadly-2019-boeing-737-8-max-crash/")])
#src(34, [Flightradar24, “Ethiopian 302 final report”. #url("https://www.flightradar24.com/blog/aviation-news/aviation-safety/ethiopian-302-final-report/")])
#src(35, [“Ethiopian Airlines board: ruling party deputy Adem Farah replaces air force chief as chairman”, Mereja, 17 November 2026. #url("https://mereja.com/index/839176")])

#srchead[Chapter 17. The Painted Aeroplane]
#src(1, [Chinedu Eze and Kasim Sumaina, ThisDay, “Nigeria Air Aircraft Finally Lands in Abuja”, 27 May 2023. #url("https://www.thisdaylive.com/2023/05/27/nigeria-air-aircraft-finally-lands-in-abuja/")])
#src(2, [Samuel Akpan, TheCable, “Reps panel asks FG to suspend Nigeria Air operation, says it’s a fraud”, 6 June 2023. #url("https://www.thecable.ng/reps-panel-asks-fg-to-suspend-nigeria-air-operation-says-its-a-fraud/")])
#src(3, [Chris Aligbe, Vanguard, “National Carrier: How Nigeria fell to grand deception”, 22 August 2015. #url("https://www.vanguardngr.com/2015/08/national-carrier-how-nigeria-fell-to-grand-deception/") (opinionated; the author was corporate affairs manager of Nigeria Airways)])
#src(4, [US Embassy Abuja, “Nigeria: Slow Going at the Ministry of Aviation”, cable 03ABUJA440, March 2003. #url("https://m.scoop.co.nz/stories/WL0303/S00042.htm")])
#src(5, [Airline Business in FlightGlobal, “Nigeria set for new carrier”, 1 September 2003. #url("https://www.flightglobal.com/strategy/2003/09/nigeria-set-for-new-carrier/")])
#src(6, [Sapa\-AFP in Mail & Guardian, “‘One\-plane’ Nigeria airways to be relaunched”, 29 April 2003. #url("https://mg.co.za/business/2003-04-29-one-plane-nigeria-airways-to-be-relaunched/") (Aligbe spells the Swiss company Triaton)])
#src(7, [Chris Aligbe, Business Journal, “Nigeria Airways: Murdered in Cold Blood 12 Years Ago by Government”, 20 April 2015. #url("https://www.businessjournalng.com/nigeria-airways-murdered-in-cold-blood-12-years-ago-by-government/") (account attributed to eyewitnesses in the council chamber)])
#src(8, [Airline Business in FlightGlobal, “Virgin Nigeria takes to the air”, 4 October 2005. #url("https://www.flightglobal.com/ops-safety/2005/10/virgin-nigeria-takes-to-the-air/")])
#src(9, [Victoria Moores, FlightGlobal, “Virgin Atlantic in talks over Virgin Nigeria exit”, 22 August 2008. #url("https://www.flightglobal.com/strategy/2008/08/virgin-atlantic-in-talks-over-virgin-nigeria-exit/") (opening paragraph only, rest behind paywall)])
#src(10, [Wikipedia, “Air Nigeria”. #url("https://en.wikipedia.org/wiki/Air_Nigeria") (used for the dates of the first flight and the two changes of name; the June 2010 change is also reported by FlightGlobal, 5 June 2010)])
#src(11, [Mark Caswell, Business Traveller, “Virgin Nigeria suspends London route”, 13 January 2009. #url("https://www.businesstraveller.com/news/virgin-nigeria-suspends-london-route/")])
#src(12, [Jon Gambrell, Associated Press via Fox News, “Nigeria’s 2nd\-largest airline grounded for checks”, 13 June 2012. #url("https://www.foxnews.com/world/nigerias-2nd-largest-airline-grounded-for-checks")])
#src(13, [Africanews, “Nigeria unveils name and logo of new national airline”, 18 July 2018. #url("https://www.africanews.com/2018/07/18/nigeria-unveils-name-and-logo-of-new-national-airline-nigeria-air/")])
#src(14, [Al Jazeera, “Nigeria suspends relaunch of national airline”, 20 September 2018. #url("https://www.aljazeera.com/economy/2018/9/20/nigeria-suspends-relaunch-of-national-airline") (the 63 days are counted by the author from 18 July to 19 September 2018)])
#src(15, [The Peninsula, “Ethiopian Airlines consortium wins bid for new Nigeria airline”, 23 September 2022. #url("https://thepeninsulaqatar.com/article/23/09/2022/ethiopian-airlines-consortium-wins-bid-for-new-nigeria-airline")])
#src(16, [Busola Aro, TheCable, “Court nullifies sale of Nigeria Air stake to Ethiopian Airlines”, 5 August 2024. #url("https://www.thecable.ng/court-nullifies-sale-of-nigeria-air-stake-to-ethiopian-airlines/")])
#src(17, [Hilka Birns, ch\-aviation, “Lagos court officially ends Nigeria Air project”, 6 August 2024. #url("https://www.ch-aviation.com/news/143331-lagos-court-officially-ends-nigeria-air-project")])
#src(18, [Channels Television, “Aircraft Used For Nigeria Air Was Chartered Flight From Ethiopian Airlines”, 7 June 2023, with the text of the House committee resolution. #url("https://www.channelstv.com/2023/06/07/aircraft-used-for-nigeria-air-was-chartered-flight-from-ethiopian-airlines-md/")])
#src(19, [Chike Olisah, Nairametrics, “Hadi Sirika Interview Highlights”, 11 June 2023. #url("https://nairametrics.com/2023/06/11/hadi-sirika-interview-highlights-ethiopian-air-ownership-begging-for-shares-fire-trucks-and-more-in-nigeria-air-project/")])
#src(20, [Hilka Birns, ch\-aviation, “Ex\-minister Sirika defends ill\-fated Nigeria Air project”, 8 September 2025. #url("https://www.ch-aviation.com/news/157877-ex-minister-sirika-defends-ill-fated-nigeria-air-project")])
#src(21, [Arise News, “Former Aviation Minister Sirika, Daughter Plead Not Guilty to N2.7bn Fraud Charges, Granted N100m Bail Each”, May 2024. #url("https://www.arise.tv/former-aviation-minister-sirika-daughter-plead-not-guilty-to-n2-7bn-fraud-charges-granted-n100m-bail-each")])
#src(22, [Falmata Daniel, Premium Times, “EFCC Closes Case Against Sirika in Aviation Corruption Trial, Sets Stage for Defence to Open”, 17 December 2026, carried by allAfrica. #url("https://allafrica.com/stories/202612180117.html")])
#src(23, [Unini Chioma, TheNigeriaLawyer, “Ex\-Aviation Minister Hadi Sirika, Brother Plead Not Guilty to N19.4bn Contract Fraud”, 23 May 2024. #url("https://thenigerialawyer.com/ex-aviation-minister-hadi-sirika-brother-plead-not-guilty-to-n19-4bn-contract-fraud/")])
#src(24, [Kayode Lawal, Daily Post, “Hadi Sirika trial: My testimony based on documents”, 17 December 2026. #url("https://dailypost.ng/2026/12/17/my-evidence-on-hadi-sirikas-trial-based-on-documents-not-personal-accounts-efcc-witness-admits-in-court")])
#src(25, [Falmata Daniel, Premium Times, “How ex\-minister Hadi Sirika disguised Ethiopian Airlines aircraft as Nigeria Air’s \- Witness”, 10 June 2026. #url("https://www.premiumtimesng.com/news/headlines/886714-how-ex-minister-hadi-sirika-disguised-ethiopian-airlines-aircraft-as-nigeria-airs-witness.html")])
#src(26, [Falmata Daniel, Premium Times, “Nigeria Air Scandal \- Trial of Hadi Sirika, Daughter, Others Continues”, 19 November 2026, carried by allAfrica. #url("https://allafrica.com/stories/202611200164.html")])
#src(27, [Aviation Week, “Nigerian Government confirms Nigeria Air remains suspended indefinitely”, 30 May 2024. #url("https://aviationweek.com/aerospace/nigerian-government-confirms-nigeria-air-remains-suspended-indefinitely")])
#src(28, [Yusuf Babalola, Leadership, “Federal Govt Rules Out Public Funding for National Carrier, Seeks Private Investors”, 16 February 2026, carried by allAfrica. #url("https://allafrica.com/stories/202602170629.html")])
#src(29, [Chinedu Eze, ThisDay, “As Tinubu Puts Smile On Faces of Ex\-Nigeria Airways Workers, After 22 Years Wait”, 16 September 2026, carried by allAfrica. #url("https://allafrica.com/stories/202609160125.html")])
#src(30, [Chinedu Eze, ThisDay, “Furor Over Establishment of National Carrier”, 11 December 2026. #url("https://www.thisdaylive.com/2026/12/11/furor-over-establishment-of-national-carrier/")])
#src(31, [Hilka Birns, ch\-aviation, report of 11 December 2026 on private proposals for a Nigerian national carrier. #url("https://www.ch-aviation.com/news/174887")])

#srchead[Chapter 18. A Nigerian Century in the Air]
#src(1, [Federal Ministry of Information and National Orientation, “Fire Rages at Murtala Muhammad International Airport, 10 Trapped in Control Tower”, 23 February 2026. #url("https://fmino.gov.ng/fire-rages-at-murtala-muhammad-international-airport-10-trapped-in-control-tower/")])
#src(2, [Mariya Shuaibu Suleiman, Premium Times, “Six Injured in Lagos Airport Terminal Fire Incident \- FAAN”, 23 February 2026, carried by allAfrica. #url("https://allafrica.com/stories/202602240129.html")])
#src(3, [Chinedu Eze, ThisDay, “As NAMA Finally Deployed, Activated Mobile Control Tower”, 20 March 2026. #url("https://www.thisdaylive.com/2026/03/20/as-nama-finally-deployed-activated-mobile-control-tower/")])
#src(4, [Sahara Reporters, “Fire Completely Destroyed Air\-To\-Ground Communication Systems At Lagos Airport, Says Airspace Agency Boss”, 25 February 2026. #url("https://saharareporters.com/2026/02/25/fire-completely-destroyed-air-ground-communication-systems-lagos-airport-says-airspace")])
#src(5, [Ahmad Abba, “An Analysis of Global Positioning System (GPS) as an Air Navigation Resource Technology and its Adoption in Nigeria”, M.Tech thesis, Federal University of Technology Minna, November 2003. #url("http://irepo.futminna.edu.ng:8080/jspui/bitstream/123456789/21798/1/OCRM.TECH%20GEOGRAPHY7338.pdf")])
#src(6, [Nahimah Ajikanle Nurudeen, “Long awaited commissioning and uncompleted TRACON project raise dust”, Daily Trust, 24 October 2010. #url("https://dailytrust.com/long-awaited-commissioning-and-uncompleted-tracon-project-raise-dust")])
#src(7, [Daniel Idonor, “Jonathan commissions TRACON, says good for Nigeria\@50”, Vanguard, 18 October 2010. #url("https://vanguardngr.com/2010/10/jonathan-commissions-tracon-says-good-for-nigeria50")])
#src(8, [Chinedu Eze, “Malfunctioning TRACON and Threats Nigeria’s Airspace”, ThisDay, 12 October 2018. #url("https://www.thisdaylive.com/2018/10/12/malfunctioning-tracon-and-threats-nigerias-airspace/")])
#src(9, [Louis Ibah, “Crisis rocks Nigeria’s 67m euro total radar coverage project”, The Sun, 17 September 2018. #url("https://thesun.ng/crisis-rocks-nigerias-e67m-total-radar-coverage-project/")])
#src(10, [Wole Shadare, Aviation Metric, “Obsolete Radar: Ticking Time Bomb, Govt’s swift intervention”, 14 April 2026. #url("https://aviationmetric.com/obsolete-radar-ticking-time-bomb-govts-swift-intervention/")])
#src(11, [Dickson Omobola, Vanguard, “NAMA, ATCs Disagree Over Nigerian Airspace Safety”, 14 April 2026, carried by allAfrica. #url("https://allafrica.com/stories/202604150629.html")])
#src(12, [Nnasom David, Vanguard, “Nigeria’s Airspace Systems Not Obsolete \- NAAE Tackles NATCA”, 14 April 2026, carried by allAfrica. #url("https://allafrica.com/stories/202604140323.html")])
#src(13, [Chinedu Eze, ThisDay, “How NAMA Wasted N7.58bn on ILS for Lagos, Abuja Airports”, 11 September 2026. #url("https://www.thisdaylive.com/2026/09/11/how-nama-wasted-n7-58bn-on-ils-for-lagos-abuja-airports/") (relies on unnamed officials)])
#src(14, [Nigeria Civil Aviation Authority, “Nigeria Records 91.4% in Aviation Safety Rating as ICAO Concludes ICVM Audit”, 23 April 2026. #url("https://ncaa.gov.ng/media/news/nigeria-records-914-in-aviation-safety-rating-as-icao-concludes-icvm-audit/")])
#src(15, [Yusuf Babalola, Leadership, “Safety Concerns Grow As NCAA Halts Critical Training For Aviation Workers”, 26 October 2026. #url("https://leadership.ng/safety-concerns-grow-as-ncaa-halts-critical-training-for-aviation-workers/")])
#src(16, [Aviation Metric, “Aircraft inspector shortage at NCAA hits critical point, workforce overstretched”, 2026. #url("https://aviationmetric.com/aircraft-inspector-shortage-at-ncaa-hits-critical-point-workforce-overstretched/")])
#src(17, [Caleb Obiowo, Nairametrics, “Nigeria’s domestic air passenger traffic hits 13.09 million in 2025 \- FAAN”, 7 June 2026. #url("https://nairametrics.com/2026/06/07/nigerias-domestic-air-passenger-traffic-hits-13-09-million-in-2025-faan/")])
#src(18, [BusinessDay, “Nigeria’s aviation market now 4th largest in Africa with 18.8m passengers in 2025 \- FAAN MD”. #url("https://businessday.ng/aviation/article/nigerias-aviation-market-now-4th-largest-in-africa-with-18-8m-passengers-in-2025-faan-md/")])
#src(19, [Chinedu Eze, ThisDay, “Experts: Nigeria Air Travel Growth Stagnant in the Last Ten Years”, 20 March 2026. #url("https://www.thisdaylive.com/2026/03/20/experts-nigeria-air-travel-growth-stagnant-in-the-last-ten-years/")])
#src(20, [Sebastiane Ebatamehi, African Exponent, “Nigeria Will Not Pass the United States by 2050. The UN Moved the Date to 2057”, 24 November 2026, reporting United Nations World Population Prospects 2024, medium variant. #url("https://www.africanexponent.com/nigeria-will-not-pass-the-united-states-by-2050-the-un-moved-the-date-to-2057/") (the 2050 figure of 359.2 million was also seen in a search result from populationpyramid.net; the UN site itself was not opened)])
#src(21, [Boeing, “Africa’s Airplane Fleet Will More than Double by 2045 to Meet Rising Air Travel Demand”, 3 September 2026. #url("https://boeing.mediaroom.com/2026-09-04-Boeing-Africas-Airplane-Fleet-Will-More-than-Double-by-2045-to-Meet-Rising-Air-Travel-Demand")])
#src(22, [The Guardian (Nigeria), “Gatwick Airport acknowledges Air Peace after social media backlash”, April 2024. #url("https://guardian.ng/news/gatwick-airport-acknowledges-air-peace-after-social-media-backlash")])
#src(23, [Wole Shadare, Aviation Metric, article on the slow implementation of SAATM, 2026. #url("https://aviationmetric.com/?p=23139")])
#src(24, [Reuters in TimesLIVE, “Ethiopian Airlines posts strong growth in revenue”, 29 July 2026. #url("https://www.timeslive.co.za/news/africa/2026-07-29-ethiopian-airlines-posts-strong-growth-in-revenue/")])
#src(25, [Wole Shadare, Aviation Metric, “Minister seeks decisive action on Open Skies”, 22 June 2026. #url("https://aviationmetric.com/?p=23887")])
#src(26, [Muna Onuzo, BusinessDay, “Blurring the gender lines: African women are taking to the skies”, 24 January 2016. #url("https://businessday.ng/interview/enterpreneur/article/blurring-the-gender-lines-african-women-are-taking-to-the-skies/")])
#src(27, [Ifeoma Okeke, BusinessDay, “Females taking the lead at 40,000ft above sea level”, 5 November 2017. #url("https://businessday.ng/news-features/article/females-taking-lead-40000ft-sea-level/")])
#src(28, [News Agency of Nigeria in Peoples Gazette, “Women in aviation call for unified charges, gender inclusion in reforms”, 28 June 2026. #url("https://gazettengr.com/women-in-aviation-call-for-unified-charges-gender-inclusion-in-reforms/")])
#src(29, [Nigerian Safety Investigation Bureau, “Preliminary Report on the Accident involving an Embraer ERJ 170\-100LR 5N\-ENR operated by Enugu Air Limited, Oba Akenzua II Airport, Benin, 23 July 2026”, August 2026. #url("https://nsib.gov.ng/uploads/reports/1787328475791_Preliminary_Report_on_5N-ENR_operated_by_Enugu_Air_Limited.pdf")])
#src(30, [Accident Investigation Bureau of Nigeria, report on Sosoliso Airlines DC\-9\-32 5N\-BFD, Port Harcourt, 10 December 2005. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (findings, and section 1.10 on fire cover)])
#src(31, [Aviation Safety Network, “Accident Tupolev Tu\-134A of Harka Air Services, Lagos, 24 June 1995”. #url("https://aviation-safety.net/wikibase/324675")])
#src(32, [Chinedu Eze and others, ThisDay, “NSIB Begins Investigation into Enugu Air Flight Runway Excursion Incident at Benin Airport”, 24 July 2026. #url("https://www.thisdaylive.com/2026/07/24/nsib-begins-investigation-into-enugu-air-flight-runway-excursion-incident-at-benin-airport/")])
#src(33, [Olusegun Koiki, The Guardian (Nigeria), “Enugu Air accident: NSIB faults navigation aids, uncompleted structures at Benin Airport”, 21 August 2026. #url("https://guardian.ng/business-services/aviation-business/enugu-air-accident-nsib-faults-navigation-aids-uncompleted-structures-at-benin-airport/")])
#src(34, [Jake Nelson, Australian Aviation, “South Korea admits concrete mound in Jeju Air crash was unsafe”, 12 January 2026. #url("https://australianaviation.com.au/2026/01/south-korea-admits-concrete-mound-in-jeju-air-crash-was-unsafe/")])
#src(35, [Go Gwi\-Han, Kyunghyang Shinmun (English edition), “Nearly two years after Jeju Air crash, answers remain elusive”, 20 December 2026. #url("https://khan.co.kr/en/article/202612201426007")])

#srchead[Afterword. Questions Still Open]
#src(1, [Ibrahim B. Babangida, A Journey in Service, 2025, section “The C\-130 Air Crash”, pages 218 to 220. #url("https://nigeriareposit.nln.gov.ng/server/api/core/bitstreams/ff513b9c-508b-44e8-9e08-96d4a3c8828b/content") (copy in the National Library of Nigeria repository. Also quoted at length in The Guardian of Nigeria, 21 February 2025)])
#src(2, [The Guardian (Nigeria), “AIB suspends probe of NAF plane crash in Kaduna”, 26 May 2022. #url("https://guardian.ng/news/nigeria/aib-suspends-probe-of-naf-plane-crash-in-kaduna/")])
#src(3, [The Airside, “Nigerian Air Force ATR 42 crash: will the cause be made public?”, October 2026. #url("https://theairside.news/en/news-naf-atr42-ondo-crash")])
#src(4, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(5, [IRIN (The New Humanitarian), “Crash victims given mass burial”, 7 May 2002. #url("https://www.thenewhumanitarian.org/news/2002/05/07/crash-victims-given-mass-burial")])
#src(6, [Olusegun Koiki, The Guardian (Nigeria), “Nigeria Airways retirees, PICA begins verification of next\-of\-kin claims”, 30 October 2026. #url("https://guardian.ng/saturday-magazine/travel-a-tourism/nigeria-airways-retirees-pica-begins-verification-of-next-of-kin-claims")])
#src(7, [Anthony Awunor, Nigerian Tribune, “The urgent need to implement NSIB recommendations”, 10 December 2026. #url("https://tribuneonlineng.com/the-urgent-need-to-implement-nsib-recommendations/")])
#src(8, [Sahara Reporters, “Jonathan Signs Freedom Of Information Law”, 31 May 2011. #url("https://saharareporters.com/2011/05/31/jonathan-signs-freedom-information-law") (snippet only, page not opened)])

#srchead[How This Book Was Made]
#src(1, [Presidency of Civil Aviation, Kingdom of Saudi Arabia, report on “McDonnell\-Douglas DC\-8\-61, C\-GMXQ, accident at King Abdulaziz International Airport, Jeddah, Saudi Arabia, on 11 July 1991”, as released in an ICAO Circular (93 pages, names of personnel removed by ICAO). #url("https://asn.flightsafety.org/reports/1991/19910711_DC86_C-GMXQ.pdf") (history of flight 1.1, personnel 1.5, maintenance during the deployment 1.6.2.4, radio log 1.9.2, identification 1.13.2, tyre tests 1.16.3 and 1.16.4, contracts 1.17.8.1, Transport Canada surveillance 1.17.10, analysis 2.1 to 2.3, findings 3.2, recommendations 4)])
#src(2, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(3, [Accident Investigation Bureau (Nigeria), “Report on the Accident to ADC Airlines, Boeing 737\-2B7, Registration 5N\-BFK at Tungar Madaki, Abuja on 29th October, 2006”, report 4\/2008. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFK.pdf") (pages 2 to 73 read; history of flight page 5, survival page 21, manual page 30, handling page 34, radar page 54, crew records pages 64 to 67, findings pages 68 to 71)])
#src(4, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(5, [Accident Investigation Bureau, “Aircraft Accident Report 2\/2009, Bellview Airlines B737\-200 5N\-BFN at Lisa Village, 22 October 2005”. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFN.pdf") (read through an outside page reader, with the analysis and findings. Checks and defects, pages 14 to 18, 48 to 51 and 60 to 63. Text of causal factor also at #url("https://www.baaa-acro.com/crash/crash-boeing-737-2l9-lisa-117-killed"))])
#src(6, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 5N\-BFD at Port Harcourt, 10 December 2005”, report 424, July 2006. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (weather 1.1, 1.7 and 2.3, lights 1.10 and 2.1, fire cover 1.10.1 and finding xx, recorders 2.2, training 1.17, findings 3.1, cause 3.2)])
#src(7, [Accident Investigation Bureau (Nigeria), “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, report DANA\/2012\/06\/03\/F, released 13 March 2017. #url("https://asn.flightsafety.org/reports/2012/20120603_MD83_5N-RAM.pdf") (body of report read to page 99; history pages 4 to 6, crew pages 10 to 15, survival page 48, conduct of flight pages 70 to 77, engines pages 78 to 89, radio transcript page 91, findings pages 92 to 94)])
#src(8, [Accident Investigation Bureau (Nigeria), “Report on the Accident involving Associated Airlines Limited Embraer 120 ER aircraft with registration 5N\-BJY”, report ASSOC\/2013\/10\/03\/F. #url("https://baaa-acro.com/sites/default/files/2022-11/5N-BJY.pdf") (synopsis, history of flight pages 3 to 5, findings pages 71 to 75)])
#src(9, [Nigerian Safety Investigation Bureau, “Preliminary Report on the Accident involving an Embraer ERJ 170\-100LR 5N\-ENR operated by Enugu Air Limited, Oba Akenzua II Airport, Benin, 23 July 2026”, August 2026. #url("https://nsib.gov.ng/uploads/reports/1787328475791_Preliminary_Report_on_5N-ENR_operated_by_Enugu_Air_Limited.pdf")])
#src(10, [Aviation Safety Network, “Vickers VC10\-1101 5N\-ABD, 20 November 1969”, quoting accident report CA\/04\/151\/C. #url("https://asn.flightsafety.org/database/record.php?id=19691120-0") (the linked report itself would not open)])
#src(11, [The New York Times (Reuters, Lagos, 17 September), “U.S. Pilot Blamed for Crash That Killed 157 in Nigeria”, 18 September 1975, page 11. #url("https://web.archive.org/web/20230122083933/https://www.nytimes.com/1975/09/18/archives/us-pilot-blamed-for-crash-that-killed-157-in-nigeria.html")])
#src(12, [Nowa Omoigui, “The Crash of NAF 911 on September 26, 1992”, about 2002. #url("http://www.gamji.com/nowa/nowa117.htm") (the fullest account, by a historian, partly from unnamed air force contacts)])
#src(13, [Ibrahim B. Babangida, A Journey in Service, 2025, section “The C\-130 Air Crash”, pages 218 to 220. #url("https://nigeriareposit.nln.gov.ng/server/api/core/bitstreams/ff513b9c-508b-44e8-9e08-96d4a3c8828b/content") (copy in the National Library of Nigeria repository. Also quoted at length in The Guardian of Nigeria, 21 February 2025)])
#src(14, [“On this day, 26 September 1992, Nigeria’s Ejigbo C\-130 air disaster, what Newswatch uncovered”, public Facebook post, September 2026. #url("https://www.facebook.com/groups/1229858277773062/posts/2309847999774079") (summary of the Newswatch cover story of 17 May 1993, “C\-130 Crash, The Untold Story”, reported by Soji Akinrinade and others. Original story not seen)])
#src(15, [Bashorun J. K. Randle, “United in grief again (1)”, BusinessDay, 15 November 2021. #url("https://businessday.ng/columnist/article/united-in-grief-again-1/") (quotes the judgment of Justice Charles Archibong. Fuller text at #url("https://thealvinreport.com/united-in-grief-again/"))])
#src(16, [Busola Aro, TheCable, “Court nullifies sale of Nigeria Air stake to Ethiopian Airlines”, 5 August 2024. #url("https://www.thecable.ng/court-nullifies-sale-of-nigeria-air-stake-to-ethiopian-airlines/")])
#src(17, [Tunde Decker, “A History of Aviation in Nigeria from 1925 to 2005”, Dele\-Davis Publishers, Lagos, 2008. #url("https://www.slideshare.net/slideshow/a-history-of-aviation-in-nigeria-from-1925-to-2005-tunde-decker/267402859") (chapters on 1925, landing fields, air route development, early professionals and Nigeria Airways, read as machine text of the scanned book)])
#src(18, [ThisDay, 1 May 2007, and follow up, “Nigerian Govt Withdraws Licences of 7 Airlines, Clears 13”, as copied to the PPRuNe forum with members comments. #url("https://pprune.org/african-aviation/274047-nigerian-govt-withdraws-licences-7-airlines-clears-13-a.html") (original This Day page not available)])
#src(19, [Wikipedia, “Nigeria Airways”, citing Flight International, The New York Times and Airline Business. #url("https://en.wikipedia.org/wiki/Nigeria_Airways")])
#src(20, [Adeolu Balogun, The Atlantic Digest, “How safe are Nigeria’s skies? After the Igbokoda crash, a 40\-year record of tragedy, reform and unfinished business”, 10 October 2026. #url("https://atlanticdigest.com/business/how-safe-are-nigerias-skies-after-the-igbokoda-crash-a-40-year-record-of-tragedy-reform-and-unfinished-business") (searches of news to 23 December 2026 showed no later fatal airline accident)])
#src(21, [World Bank, World Development Indicators, official exchange rate of the naira, annual average. #url("https://api.worldbank.org/v2/country/NGA/indicator/PA.NUS.FCRF?format=json&per_page=100") (dollar values are my calculation; the 2026 value uses the rate implied by the newspaper valuation of the 18 billion naira payment)])

#srchead[Appendices]
#src(1, [Extract from Vincent Orange, “Coningham, A Biography of Air Marshal Sir Arthur Coningham” (pages 44 to 46), reprinted from Premium Times by Balogun Muhammed J., “How and where first aircraft landed in Nigeria”, 13 December 2015. #url("https://thenectars.blogspot.com/2015/12/history-how-and-where-first-aircraft.html") (a long extract on a blog, the book itself was not opened)])
#src(2, [Aviation Safety Network, “Bristol 170 Freighter 21E VR\-NAD, 5 February 1955”. #url("https://aviation-safety.net/wikibase/334949")])
#src(3, [International Civil Aviation Organization, Circular 54\-AN\/49, summary of the report of the Federation of Nigeria on Argonaut G\-ALHE, Kano, 24 June 1956. #url("https://asn.flightsafety.org/reports/icaosum/19560624_argt_G-ALHE.pdf")])
#src(4, [Tunde Decker, “A History of Aviation in Nigeria from 1925 to 2005”, Dele\-Davis Publishers, Lagos, 2008. #url("https://www.slideshare.net/slideshow/a-history-of-aviation-in-nigeria-from-1925-to-2005-tunde-decker/267402859") (chapters on early professionals, the civil war, airports, and “Nigeria Airways and the Aftermath”, pages 120 to 180, including the quotation from Joe Garba)])
#src(5, [Wikipedia, “Nigeria Airways”, citing Flight International airline directories 1958 to 1981 and Guttery, “Encyclopedia of African Airlines”, 1998. #url("https://en.wikipedia.org/wiki/Nigeria_Airways")])
#src(6, [Office of the Historian, United States Department of State, Foreign Relations of the United States, 1969 to 1976, Volume E\-5, Part 1, Document 71. #url("https://history.state.gov/historicaldocuments/frus1969-76ve05p1/d71")])
#src(7, [Aviation Safety Network, “Vickers VC10\-1101 5N\-ABD, 20 November 1969”, quoting accident report CA\/04\/151\/C. #url("https://asn.flightsafety.org/database/record.php?id=19691120-0") (the linked report itself would not open)])
#src(8, [Aviation Safety Network, “Boeing 707\-3D3C JY\-ADO, 22 January 1973”. #url("https://asn.flightsafety.org/database/record.php?id=19730122-0")])
#src(9, [Aviation Safety Network, “Accident Fokker F28 of Nigeria Airways, Kano, 1 March 1978”. #url("https://aviation-safety.net/wikibase/328918") (another archive gives 2 March)])
#src(10, [Wikipedia, “Okada Air”, citing Flight International and the Aviation Safety Network. #url("https://en.wikipedia.org/wiki/Okada_Air")])
#src(11, [Bureau of Aircraft Accidents Archives, “Nigeria Airways”. #url("https://www.baaa-acro.com/operator/nigeria-airways") (a compilation that summarises the official reports; the reports themselves were not seen)])
#src(12, [Presidency of Civil Aviation, Kingdom of Saudi Arabia, report on “McDonnell\-Douglas DC\-8\-61, C\-GMXQ, accident at King Abdulaziz International Airport, Jeddah, Saudi Arabia, on 11 July 1991”, as released in an ICAO Circular (93 pages, names of personnel removed by ICAO). #url("https://asn.flightsafety.org/reports/1991/19910711_DC86_C-GMXQ.pdf") (history of flight 1.1, personnel 1.5, maintenance during the deployment 1.6.2.4, radio log 1.9.2, identification 1.13.2, tyre tests 1.16.3 and 1.16.4, contracts 1.17.8.1, Transport Canada surveillance 1.17.10, analysis 2.1 to 2.3, findings 3.2, recommendations 4)])
#src(13, [Bureau of Aircraft Accidents Archives, “Crash of a Lockheed C\-130H Hercules in Lagos, 159 killed”. #url("https://www.baaa-acro.com/crash/crash-lockheed-c-130h-hercules-lagos-159-killed")])
#src(14, [Aviation Safety Network, “Unlawful Interference Airbus A310\-222, 25 October 1993”. #url("https://aviation-safety.net/wikibase/325149")])
#src(15, [Aviation Safety Network, “Accident Tupolev Tu\-134A of Harka Air Services, Lagos, 24 June 1995”. #url("https://aviation-safety.net/wikibase/324675")])
#src(16, [Federal Ministry of Aviation, Nigeria, “Report of the Panel of Investigation into ADC Flight 086 Boeing 727 5N\-BBG which crashed at Ejirin near Epe, Lagos State”, Volume 1, adopted 24 February 1997. #url("https://web.archive.org/web/20251201090609/https://aib.gov.ng/wp-content/uploads/2021/04/REPORT-ON-ADCS-FLT.-NO.-086.pdf") (history of flight and eye witnesses pages 2 to 5, aircraft 6 to 10, weather 10 and 11, recorders 12 to 15, manoeuvre 16 and 17, traffic analysis 23 to 29, findings 30 and 31, causes 31 and 32, recommendations 32 to 35, security 36 to 38, medical 39 to 42, deficiencies 43 and 44, Appendices G and H for the radio and cockpit transcripts, Appendix L for the bomb team. Report times are UTC and are given here in local time, one hour later. Scanned copy with some letters unclear)])
#src(17, [Nigerian Civil Aviation Authority, “NCAA 20 Years of Impactful Oversight and Still Counting”, 21 January 2020. #url("https://ncaa.gov.ng/media/news/ncaa-20-years-of-impactful-oversight-and-still-counting") (list of heads with dates; gives 10 August 2010 for Category 1)])
#src(18, [Accident Investigation and Prevention Bureau, Federal Ministry of Aviation, “Civil Aviation Accident Report No. 382, EAS BAC 1\-11\-525 5N\-ESF at Kano, 4 May 2002”, November 2002. #url("https://web.archive.org/web/20211222052025/https://aib.gov.ng/wp-content/uploads/2021/01/EAS-5N-ESF.pdf") (history of flight 1.1, injuries 1.2, engines 1.6 and 2.6, emergency services 1.10.2 and 1.14, recorders 1.11 and 2.5, mortuary numbers 1.13, regulator 1.17.2 and 2.4.2, passenger account 1.18.2, findings 3.1, cause 3.2)])
#src(19, [Sapa\-AFP in Mail & Guardian, “‘One\-plane’ Nigeria airways to be relaunched”, 29 April 2003. #url("https://mg.co.za/business/2003-04-29-one-plane-nigeria-airways-to-be-relaunched/") (Aligbe spells the Swiss company Triaton)])
#src(20, [Kola Ologbondiyan and Ndubuisi Francis, ThisDay, “FG Liquidates Nigeria Airways”, May 2003, as reposted on PPRuNe, 22 May 2003. #url("https://pprune.org/african-aviation/90830-nigeria-airways-liquidated-fg-ignores-court-injunction.html") (forum copy of the newspaper report)])
#src(21, [Accident Investigation Bureau, “Aircraft Accident Report 2\/2009, Bellview Airlines B737\-200 5N\-BFN at Lisa Village, 22 October 2005”. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFN.pdf") (read through an outside page reader, with the analysis and findings. Checks and defects, pages 14 to 18, 48 to 51 and 60 to 63. Text of causal factor also at #url("https://www.baaa-acro.com/crash/crash-boeing-737-2l9-lisa-117-killed"))])
#src(22, [Accident Investigation and Prevention Bureau, “Final Report on the Accident to Sosoliso Airlines DC 9\-32 5N\-BFD at Port Harcourt, 10 December 2005”, report 424, July 2006. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFD.pdf") (weather 1.1, 1.7 and 2.3, lights 1.10 and 2.1, fire cover 1.10.1 and finding xx, recorders 2.2, training 1.17, findings 3.1, cause 3.2)])
#src(23, [Bureau of Aircraft Accidents Archives, “Crash of a Dornier DO228\-212 in Vande Ikya: 13 killed”. #url("https://baaa-acro.com/crash/crash-dornier-do228-212-vande-ikya-13-killed")])
#src(24, [Accident Investigation Bureau (Nigeria), “Report on the Accident to ADC Airlines, Boeing 737\-2B7, Registration 5N\-BFK at Tungar Madaki, Abuja on 29th October, 2006”, report 4\/2008. #url("https://www.baaa-acro.com/sites/default/files/2021-05/5N-BFK.pdf") (pages 2 to 73 read; history of flight page 5, survival page 21, manual page 30, handling page 34, radar page 54, crew records pages 64 to 67, findings pages 68 to 71)])
#src(25, [Civil Aviation Act (Nigeria), commencement 14 November 2006, sections 8, 12, 13 and 29, text at the Policy and Legal Advocacy Centre. #url("https://placng.org/lawsofnigeria/laws/C13.pdf")])
#src(26, [ThisDay, 1 May 2007, and follow up, “Nigerian Govt Withdraws Licences of 7 Airlines, Clears 13”, as copied to the PPRuNe forum with members comments. #url("https://pprune.org/african-aviation/274047-nigerian-govt-withdraws-licences-7-airlines-clears-13-a.html") (original This Day page not available)])
#src(27, [Central Bank of Nigeria, “Power and Airline Intervention Facility”. #url("https://www.cbn.gov.ng/DFD/energy/paif.html") (most newspapers give 500 billion naira, which seems to include a separate fund for smaller businesses)])
#src(28, [Nigerian Civil Aviation Authority, “The Journey So Far”. #url("https://ncaa.gov.ng/about/the-journey-so-far")])
#src(29, [Accident Investigation Bureau (Nigeria), “Report on the Accident to Dana Airlines Nigeria Limited Boeing MD\-83 aircraft with registration 5N\-RAM”, report DANA\/2012\/06\/03\/F, released 13 March 2017. #url("https://asn.flightsafety.org/reports/2012/20120603_MD83_5N-RAM.pdf") (body of report read to page 99; history pages 4 to 6, crew pages 10 to 15, survival page 48, conduct of flight pages 70 to 77, engines pages 78 to 89, radio transcript page 91, findings pages 92 to 94)])
#src(30, [Leadership (Abuja) in AviationPros, “Air Nigeria Shuts Down In Latest Aviation Setback”, 11 September 2012. #url("https://www.aviationpros.com/airport-business/airport-infrastructure-operations/airports-municipalities/news/10777556/air-nigeria-shuts-down-in-latest-aviation-setback") (other reports put the number dismissed at more than 800)])
#src(31, [Al Jazeera, “Nigerian governor killed in helicopter crash”, 16 December 2012. #url("https://www.aljazeera.com/news/2012/12/16/nigerian-governor-killed-in-helicopter-crash")])
#src(32, [African Manager, “Nigeria investigators release reports of air crashes”, 17 February 2013. #url("https://en.africanmanager.com/nigeria-investigators-release-reports-of-air-crashes/")])
#src(33, [P.M. News, “Jonathan sacks Harold Demuren, NCAA boss”, 12 March 2013. #url("https://pmnewsnigeria.com/2013/03/12/jonathan-sacks-harold-demuren-ncaa-boss")])
#src(34, [Accident Investigation Bureau (Nigeria), “Report on the Accident involving Associated Airlines Limited Embraer 120 ER aircraft with registration 5N\-BJY”, report ASSOC\/2013\/10\/03\/F. #url("https://baaa-acro.com/sites/default/files/2022-11/5N-BJY.pdf") (synopsis, history of flight pages 3 to 5, findings pages 71 to 75)])
#src(35, [Accident Investigation Bureau, report BHNL\/2015\/08\/12\/F on the accident to Sikorsky S\-76C 5N\-BGD, 12 August 2015. #url("https://asn.flightsafety.org/reports/2015/20150812_S76_5N-BGD.pdf")])
#src(36, [News Agency of Nigeria via The Guardian (Nigeria), “Arik Air requires N10bn to resume full operations”, 12 February 2017. #url("https://guardian.ng/news/arik-air-requires-n10bn-to-resume-full-operations/")])
#src(37, [Associated Press, “Investigation into 2012 Nigeria plane crash faults pilots”, 14 March 2017. #url("https://apnews.com/general-news-international-news-acf8cce1326c4a6c8700330256549b05")])
#src(38, [Bureau of Aircraft Accidents Archives, “Crash of a Beechcraft 350 Super King Air in Kaduna: 11 killed”. #url("https://www.baaa-acro.com/crash/crash-beechcraft-350-super-king-air-kaduna-11-killed")])
#src(39, [Nairametrics, “NCAA debunks U.S. ban on Nigerian airlines; De\-listing due to inactivity, not safety issues”, 3 September 2024. #url("https://nairametrics.com/2024/09/03/ncaa-debunks-u-s-ban-on-nigerian-airlines-de-listing-due-to-inactivity-not-safety-issues")])
#src(40, [Busola Aro, TheCable, “Court nullifies sale of Nigeria Air stake to Ethiopian Airlines”, 5 August 2024. #url("https://www.thecable.ng/court-nullifies-sale-of-nigeria-air-stake-to-ethiopian-airlines/")])
#src(41, [Nigerian Safety Investigation Bureau, “Final Report on an Accident involving a Sikorsky S\-76C\+ Helicopter 5N\-BQG operated by Eastwind Aviation Logistics Services Limited”, report EAL\/2024\/10\/24\/F. #url("https://nsib.gov.ng/uploads/reports/1796037728320_Final_Report_on_5N-BQG-Eastwind.pdf") (findings and recommendations, pages 106 to 109)])
#src(42, [Nigeria Civil Aviation Authority, “Nigeria Records 91.4% in Aviation Safety Rating as ICAO Concludes ICVM Audit”, 23 April 2026. #url("https://ncaa.gov.ng/media/news/nigeria-records-914-in-aviation-safety-rating-as-icao-concludes-icvm-audit/")])
#src(43, [Nigerian Safety Investigation Bureau, “Preliminary Report on the Accident involving an Embraer ERJ 170\-100LR 5N\-ENR operated by Enugu Air Limited, Oba Akenzua II Airport, Benin, 23 July 2026”, August 2026. #url("https://nsib.gov.ng/uploads/reports/1787328475791_Preliminary_Report_on_5N-ENR_operated_by_Enugu_Air_Limited.pdf")])
#src(44, [Reuters, “Nigerian military aircraft crashes, killing 25”, 5 October 2026, updated 6 October 2026. #url("https://www.reuters.com/world/africa/nigerian-military-helicopter-carrying-32-passengers-crew-members-crashes-2026-10-05/")])
#src(45, [Chinedu Eze, Arise News, “NCAA: Airline Financial Crisis Threatens Aviation Safety, Industry Survival”, 12 December 2026. #url("https://www.arise.tv/ncaa-airline-financial-crisis-threatens-aviation-safety-industry-survival/")])
#src(46, [This Day, “Investigation Bureau, NSIB, Releases Bristow, Air Peace, Overland, Other Flight Accident Reports”, 30 December 2022. #url("https://thisdaylive.com/2022/12/30/investigation-bureau-nsib-releases-bristow-air-peace-overland-other-flight-accident-reports")])
#src(47, [Nigerian Safety Investigation Bureau (Establishment) Act, 2022, section 42, “Restriction on military carrier”. #url("https://repo.podus.ai/laws/nigerian-safety-investigation-bureau-establishment-act-2022/section/42")])
#src(48, [Wole Shadare, Aviation Metric, “Obsolete Radar: Ticking Time Bomb, Govt’s swift intervention”, 14 April 2026. #url("https://aviationmetric.com/obsolete-radar-ticking-time-bomb-govts-swift-intervention/")])
#src(49, [Federal Airports Authority of Nigeria, “FAAN Commissions Ten Brand New, High Capacity Firefighting Vehicles”, 5 April 2023. #url("https://faan.gov.ng/events/faan-commissions-ten-brand-new-high-capacity-firefighting-vehicles/")])
#src(50, [International Civil Aviation Organization, “Frequently Asked Questions about USOAP”. #url("https://www.icao.int/safety/CMAForum/Pages/FAQ.aspx")])
#src(51, [Federal Aviation Administration, “International Aviation Safety Assessment (IASA) Program”. #url("https://www.faa.gov/about/initiatives/iasa")])
#src(52, [International Civil Aviation Organization, Annex 13, Aircraft Accident and Incident Investigation, eleventh edition, 2016. #url("https://www.icao.int/sites/default/files/sp-files/SAM/Documents/2016-AIG-RECORDSPRO/Anx%2013_11th%20Ed_en.pdf") (paragraphs 3.1, 5.12, 6.5 and 6.6)])
#src(53, [Federal Aviation Administration press release, “FAA Announces Category 1 Safety Rating for Nigeria”, 23 August 2010, as carried by Aviation Pros. #url("https://aviationpros.com/home/press-release/10393787/faa-announces-category-1-safety-rating-for-nigeria")])
#src(54, [Wikipedia, “SEC classification of goods and services”, on search, experience and credence goods. #url("https://en.wikipedia.org/wiki/Credence_good")])
#src(55, [SKYbrary, “Microburst”. #url("https://skybrary.aero/articles/microburst")])
#src(56, [Nahimah Ajikanle Nurudeen, “Long awaited commissioning and uncompleted TRACON project raise dust”, Daily Trust, 24 October 2010. #url("https://dailytrust.com/long-awaited-commissioning-and-uncompleted-tracon-project-raise-dust")])
#src(57, [Chinedu Eze, “Malfunctioning TRACON and Threats Nigeria’s Airspace”, ThisDay, 12 October 2018. #url("https://www.thisdaylive.com/2018/10/12/malfunctioning-tracon-and-threats-nigerias-airspace/")])

]

#[#metadata(none)<end>#metadata(none)<fin>]
#pagebreak()

#[#metadata(none)<last>]
