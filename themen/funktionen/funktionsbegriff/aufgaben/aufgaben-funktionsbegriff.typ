#import "/vorlagen/aufgaben/aufgaben-template_v1.typ": *
#import "/vorlagen/bausteine.typ": *

#show: blatt.with(
  titel: [Aufgaben: Der Funktionsbegriff],
  kopf-mitte: [Der Funktionsbegriff],
  kopf-rechts: [GYM2],
)

// Treppengraph des Parkhauses (für die Langlösung)
#let parkhaus-graph(loesung) = {
  let el = if loesung {
    range(1, 5).map(k => (
      linienzug((k - 1, 2 * k), (k, 2 * k), dicke: 1.3pt),
      pkt(k - 1, 2 * k, offen: true), pkt(k, 2 * k),
    )).flatten() + (
      linienzug((4, 10), (8, 10), dicke: 1.3pt),
      pkt(4, 10, offen: true), pkt(8, 10),
    )
  } else { () }
  ks(x: (0, 9), y: (0, 12), ex: 0.85cm, ey: 0.3cm, ybeschr: 2,
    xname: [$t$ (h)], yname: [$p$ (Fr.)], ..el)
}

// Wertetabellen und Graphen zum Zeichnen (Aufgabe und Langlösung):
// In der Aufgabe leer, im Lösungsteil ausgefüllt.
#let graphen-zeichnen = grid(columns: (1fr, 1fr), column-gutter: 0.8em, row-gutter: 0.6em,
  wertetabelle-graph(name: [a)], $f(x) = 1/2 x^2 - 2$,
    range(-3, 4), x => 0.5 * x * x - 2,
    ks(x: (-4, 4), y: (-3, 3), ex: 0.42cm,
      fkt(x => 0.5 * x * x - 2, loesung: true))),
  wertetabelle-graph(name: [b)], $g(x) = -x^2 + 2x + 3$,
    range(-2, 5), x => -x * x + 2 * x + 3,
    ks(x: (-3, 5), y: (-5, 5), ex: 0.42cm, ey: 0.27cm, ybeschr: 2,
      fkt(x => -x * x + 2 * x + 3, loesung: true))),
  wertetabelle-graph(name: [c)], $h(x) = |x - 1| - 2$,
    range(-3, 6), x => calc.abs(x - 1) - 2,
    ks(x: (-3, 5), y: (-3, 3), ex: 0.42cm,
      fkt(x => calc.abs(x - 1) - 2, loesung: true))),
  wertetabelle-graph(name: [d)], $k(x) = sqrt(9 - x^2)$,
    range(-3, 4), x => calc.sqrt(9 - x * x),
    ks(x: (-4, 4), y: (-1, 4), ex: 0.42cm,
      fkt(x => calc.sqrt(calc.max(0, 9 - x * x)), von: -3, bis: 3, n: 600, loesung: true))),
)

// =====================================================================
#abschnitt[Zuordnungen und Funktionswerte]
// =====================================================================

#aufgabe[
  Handelt es sich um eine Funktion? Begründen Sie.
  + Jedem Rechteck wird sein Flächeninhalt zugeordnet.
  + Jedem Flächeninhalt wird ein Rechteck mit diesem Flächeninhalt zugeordnet.
  + Jeder natürlichen Zahl wird ein Teiler zugeordnet.
  + Jeder natürlichen Zahl wird die Anzahl ihrer Teiler zugeordnet.
][
  + Ja: Jedes Rechteck hat genau einen Flächeninhalt.
  + Nein: Zu einem Flächeninhalt gibt es viele Rechtecke, z.B. haben die Rechtecke $2 times 3$ und $1 times 6$ beide den Flächeninhalt $6$.
  + Nein: Die meisten Zahlen haben mehrere Teiler, z.B. hat $6$ die Teiler $1$, $2$, $3$ und $6$.
  + Ja: Jede natürliche Zahl hat eine eindeutig bestimmte Anzahl Teiler.
][
  #kurz[Ja][Nein][Nein][Ja]
]

#aufgabe[
  Gegeben ist die Funktion $f(x) = x^2 - 3x + 2$.
  + Berechnen Sie $f(0)$, $f(-2)$ und $f(1/2)$.
  + Berechnen Sie $f(x + 1)$ und vereinfachen Sie.
  + Für welche $x$ gilt $f(x) = 2$?
][
  + $f(0) = 2$, #h(0.8em) $f(-2) = 4 + 6 + 2 = 12$, #h(0.8em) $f(1/2) = 1/4 - 3/2 + 2 = 3/4$
  + $f(x + 1) = (x + 1)^2 - 3(x + 1) + 2 = x^2 + 2x + 1 - 3x - 3 + 2 = x^2 - x$
  + $x^2 - 3x + 2 = 2 quad => quad x^2 - 3x = x(x - 3) = 0 quad => quad x = 0 "oder" x = 3$
][
  #kurz[$2$; $12$; $3/4$][$x^2 - x$][$x = 0$, $x = 3$]
]

#aufgabe[
  Ein Parkhaus verlangt für jede angefangene Stunde 2 Fr., höchstens aber 10 Fr. pro Tag. Jeder Parkdauer $t$ (in h) wird der Preis $p$ (in Fr.) zugeordnet.
  + Erstellen Sie eine Wertetabelle für $t = 0.5$, $1$, $1.5$, $2.5$, $4$, $6$ und $8$.
  + Zeichnen Sie den Graphen für $0 < t <= 8$. Markieren Sie mit gefüllten und leeren Punkten, welche Randpunkte dazugehören.
  + Ist auch die umgekehrte Zuordnung «Preis $|->$ Parkdauer» eine Funktion? Begründen Sie.
  #v(0.3em)
  #align(center, parkhaus-graph(false))
][
  + #table(
      columns: 8, align: center, inset: 5pt,
      [$t$ (h)], [$0.5$], [$1$], [$1.5$], [$2.5$], [$4$], [$6$], [$8$],
      [$p$ (Fr.)], [$2$], [$2$], [$4$], [$6$], [$8$], [$10$], [$10$],
    )
  + Der Graph ist eine Treppe. Auf jeder Stufe gehört der linke Randpunkt nicht dazu (leerer Punkt), der rechte schon (gefüllter Punkt). Ab $t = 4$ bleibt der Preis bei 10 Fr.
    #parkhaus-graph(true)
  + Nein: Zum Preis von 2 Fr. gehören z.B. die Parkdauern $0.5 "h"$ und $1 "h"$. Einem Preis wird also nicht genau eine Parkdauer zugeordnet.
][
  #kurz[$2, 2, 4, 6, 8, 10, 10$][Treppenfunktion][Nein]
]

// =====================================================================
#abschnitt[Graphen]
// =====================================================================

#aufgabe[
  Beschreiben die folgenden Punktmengen bzw. Kurven den Graphen einer Funktion? Begründen Sie.
  #teile(spalten: 2, zeilenabstand: 0.7em,
    [${(1 sep 2), (2 sep 3), (3 sep 2), (4 sep 3)}$],
    [${(1 sep 2), (2 sep 3), (1 sep 4)}$],
    [die Gerade $y = 3$],
    [die Gerade $x = 3$],
    [der Kreis um den Ursprung mit Radius 2],
  )
][
  + Ja: Jeder $x$-Wert kommt nur einmal vor.
  + Nein: Zu $x = 1$ gehören die zwei $y$-Werte $2$ und $4$.
  + Ja: Jedem $x$ wird $y = 3$ zugeordnet (konstante Funktion).
  + Nein: Die Gerade ist vertikal. Zu $x = 3$ gehören unendlich viele $y$-Werte (Vertikalentest).
  + Nein: Zum Beispiel gehören zu $x = 0$ die Punkte $(0 sep 2)$ und $(0 sep -2)$.
][
  #kurz[Ja][Nein][Ja][Nein][Nein]
]

#aufgabe[
  Die Abbildung zeigt den vollständigen Graphen einer Funktion $f$.
  #grid(columns: (auto, 1fr), column-gutter: 1em, align: (left, top),
    ks(x: (-4, 5), y: (-4, 5), ex: 0.5cm,
      fkt(x => -0.5 * x * x + x + 4, von: -3, bis: 4, dicke: 1.2pt),
      pkt(-3, -3.5), pkt(4, 0),
    ),
    [
      #v(0.6em)
      + Bestimmen Sie $f(0)$, $f(2)$ und $f(-2)$.
      + Bestimmen Sie $DD$ und $f(DD)$.
      + Bestimmen Sie die Nullstellen von $f$.
      + Für welche $x$ gilt $f(x) = 4$?
      + Für welche $x$ gilt $f(x) > 0$?
    ],
  )
][
  + Abgelesen: $f(0) = 4$, #h(0.8em) $f(2) = 4$, #h(0.8em) $f(-2) = 0$
  + Der Graph beginnt bei $x = -3$ und endet bei $x = 4$: #h(0.3em) $DD = {x sep -3 <= x <= 4}$. \
    Der tiefste Punkt ist $(-3 sep -3.5)$, der höchste der Scheitelpunkt $(1 sep 4.5)$: #h(0.3em) $f(DD) = {y sep -3.5 <= y <= 4.5}$.
  + Der Graph schneidet die $x$-Achse bei $x = -2$ und $x = 4$.
  + Die horizontale Gerade $y = 4$ schneidet den Graphen bei $x = 0$ und $x = 2$.
  + Der Graph liegt oberhalb der $x$-Achse für $-2 < x < 4$.
][
  #kurz[$4$; $4$; $0$][$DD = {x sep -3 <= x <= 4}$, $f(DD) = {y sep -3.5 <= y <= 4.5}$][$-2$; $4$][$0$; $2$][$-2 < x < 4$]
]

#aufgabe[
  Erstellen Sie zu jeder Funktion eine Wertetabelle (auf zwei Dezimalstellen gerundet) und zeichnen Sie den Graphen.
  #v(0.3em)
  #graphen-zeichnen
][
  #graphen-zeichnen
  + Parabel, nach oben geöffnet, mit Scheitelpunkt $(0 sep -2)$ und Nullstellen $x = plus.minus 2$.
  + Parabel, nach unten geöffnet, mit Scheitelpunkt $(1 sep 4)$ und Nullstellen $x = -1$ und $x = 3$.
  + V-förmiger Graph mit Spitze $(1 sep -2)$ und Nullstellen $x = -1$ und $x = 3$.
  + Halbkreis um den Ursprung mit Radius $3$. $k$ ist nur für $-3 <= x <= 3$ definiert.
][
  #kurz[Scheitel $(0 sep -2)$][Scheitel $(1 sep 4)$][Spitze $(1 sep -2)$][Halbkreis, Radius $3$]
]

// =====================================================================
#abschnitt[Definitionsmenge und Bildmenge]
// =====================================================================

#aufgabe[
  Bestimmen Sie jeweils die maximale Definitionsmenge und die Nullstellen.
  #teile(spalten: 3,
    $f(x) = display(3/(x + 1))$,
    $g(x) = sqrt(2x - 6)$,
    $h(x) = sqrt(4 - x)$,
    $k(x) = display(1/(x^2 - 9))$,
    $m(x) = display(x/(x^2 + 1))$,
    $n(x) = display((x^2 - 4)/(x - 2))$,
  )
][
  + Der Nenner darf nicht $0$ sein: $x != -1$. #h(0.3em) $DD = RR without {-1}$. Der Zähler ist nie $0$, also keine Nullstelle.
  + Der Radikand muss $>= 0$ sein: $2x - 6 >= 0 => x >= 3$. #h(0.3em) $DD = {x sep x >= 3}$. Nullstelle bei $x = 3$.
  + $4 - x >= 0 => x <= 4$. #h(0.3em) $DD = {x sep x <= 4}$. Nullstelle bei $x = 4$.
  + $x^2 - 9 = 0$ für $x = plus.minus 3$. #h(0.3em) $DD = RR without {-3, 3}$. Keine Nullstelle.
  + Der Nenner $x^2 + 1$ ist immer positiv. #h(0.3em) $DD = RR$. Nullstelle bei $x = 0$.
  + $DD = RR without {2}$. Der Zähler $x^2 - 4$ ist $0$ für $x = plus.minus 2$. Da $2 in.not DD$, ist nur $x = -2$ eine Nullstelle.
][
  #kurz[$RR without {-1}$, keine][$x >= 3$; $3$][$x <= 4$; $4$][$RR without {-3, 3}$, keine][$RR$; $0$][$RR without {2}$; $-2$]
]

#aufgabe[
  Bestimmen Sie die Bildmenge $f(DD)$. Eine Skizze des Graphen kann helfen.
  #teile(spalten: 2,
    [$f(x) = x^2 + 3$, #h(0.3em) $DD = RR$],
    [$f(x) = 2 - |x|$, #h(0.3em) $DD = RR$],
    [$f(x) = sqrt(x) - 1$, #h(0.3em) $DD = RR^(>= 0)$],
    [$f(x) = 2x + 1$, #h(0.3em) $DD = {x sep 0 <= x <= 3}$],
  )
][
  + $x^2 >= 0$, also $x^2 + 3 >= 3$. Jeder Wert $>= 3$ wird angenommen: #h(0.3em) $f(DD) = {y sep y >= 3}$.
  + $|x| >= 0$, also $2 - |x| <= 2$: #h(0.3em) $f(DD) = {y sep y <= 2}$.
  + $sqrt(x) >= 0$, also $sqrt(x) - 1 >= -1$: #h(0.3em) $f(DD) = {y sep y >= -1}$.
  + Die Funktion ist steigend mit $f(0) = 1$ und $f(3) = 7$: #h(0.3em) $f(DD) = {y sep 1 <= y <= 7}$.
][
  #kurz[$y >= 3$][$y <= 2$][$y >= -1$][$1 <= y <= 7$]
]

#aufgabe[
  Geben Sie jeweils einen Funktionsterm an.
  + $f$ hat die maximale Definitionsmenge $RR without {5}$ und die Nullstelle $2$.
  + $g$ hat die maximale Definitionsmenge ${x sep x >= 1}$ und die Bildmenge ${y sep y >= 0}$.
][
  + Ein Bruch mit Nenner $x - 5$ schliesst $5$ aus, der Zähler $x - 2$ liefert die Nullstelle: \
    z.B. $f(x) = display((x - 2)/(x - 5))$
  + Die Wurzel $sqrt(x)$ hat $DD = RR^(>= 0)$ und $f(DD) = RR^(>= 0)$. Um $1$ nach rechts verschoben: \
    z.B. $g(x) = sqrt(x - 1)$
][
  #kurz[z.B. $display((x - 2)/(x - 5))$][z.B. $sqrt(x - 1)$]
]
