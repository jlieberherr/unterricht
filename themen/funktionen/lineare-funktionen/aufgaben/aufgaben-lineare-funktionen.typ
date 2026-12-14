#import "/vorlagen/aufgaben/aufgaben-template_v1.typ": *
#import "/vorlagen/bausteine.typ": *

#show: blatt.with(
  titel: [Aufgaben: Lineare Funktionen],
  kopf-mitte: [Lineare Funktionen],
  kopf-rechts: [GYM2],
  kurz-neue-seite: true,
)

// Koordinatensystem zum Zeichnen von Geraden (Aufgabe und Langlösung)
#let geraden-zeichnen = ks(x: (-5, 5), y: (-5, 5), ex: 0.5cm,
  fkt(x => 2 * x - 3, loesung: true, dicke: 1.1pt),
  fkt(x => -x / 2 + 3, loesung: true, dicke: 1.1pt),
  fkt(x => 0.75 * x, loesung: true, dicke: 1.1pt),
  fkt(x => -2, loesung: true, dicke: 1.1pt),
  fkt(x => -5 / 3 * x + 1, loesung: true, dicke: 1.1pt),
  txt(4.1, 4.6, loesung: true)[a)], txt(-3.6, 4.0, loesung: true)[b)],
  txt(4.5, 2.9, loesung: true)[c)], txt(4.5, -1.6, loesung: true)[d)],
  txt(-2.0, 4.6, loesung: true)[e)],
)

// Graph mit Geraden zum Ablesen
#let geraden-ablesen = ks(x: (-5, 5), y: (-5, 5), ex: 0.5cm,
  fkt(x => x + 2, dicke: 1.1pt),
  fkt(x => -3 * x + 4, dicke: 1.1pt),
  fkt(x => 2 / 5 * x - 3, dicke: 1.1pt),
  fkt(x => 3, dicke: 1.1pt),
  txt(3.5, 4.6)[$g_1$], txt(1.9, -4.4)[$g_2$],
  txt(3.6, -0.5)[$g_3$], txt(-4.4, 3.4)[$g_4$],
)

// Velotour (Langlösung)
#let velotour = ks(x: (0, 4), y: (0, 70), ex: 1.6cm, ey: 0.06cm,
  xgitter: 0.5, xbeschr: 1, ygitter: 10, ybeschr: 20,
  xname: [$t$ (h)], yname: [km],
  fkt(t => 15 * t, von: 0, bis: 4, loesung: true, dicke: 1.2pt),
  fkt(t => 25 * t - 25, von: 1, bis: 3.8, loesung: true, dicke: 1.2pt),
  pkt(2.5, 37.5, loesung: true),
  txt(3.75, 50, loesung: true)[Mia], txt(2.85, 60, loesung: true)[Noah],
)

// =====================================================================
#abschnitt[Steigung und Funktionsform]
// =====================================================================

#aufgabe[
  Berechnen Sie die Steigung der Geraden durch die beiden Punkte.
  #teile(spalten: 2, zeilenabstand: 0.7em,
    [$A(2 sep 1)$, $B(5 sep 10)$],
    [$C(-1 sep 4)$, $D(3 sep -2)$],
    [$E(-4 sep -3)$, $F(2 sep 1)$],
    [$G(1.5 sep 2)$, $H(4 sep 2)$],
  )
][
  + $m = (10 - 1)/(5 - 2) = 9/3 = 3$
  + $m = (-2 - 4)/(3 - (-1)) = (-6)/4 = -3/2$
  + $m = (1 - (-3))/(2 - (-4)) = 4/6 = 2/3$
  + $m = (2 - 2)/(4 - 1.5) = 0$ (horizontale Gerade)
][
  #kurz[$3$][$-3/2$][$2/3$][$0$]
]

#aufgabe[
  Bringen Sie die Gleichung, wenn möglich, in Funktionsform und geben Sie $m$ und $q$ an.
  #teile(spalten: 3,
    $4x + y - 7 = 0$,
    $x - 3y - 6 = 0$,
    $5x + 2y + 4 = 0$,
    $3y - 9 = 0$,
    $2x - 5 = 0$,
    $y/2 - x/3 - 1 = 0$,
  )
][
  + $y = -4x + 7$; #h(0.5em) $m = -4$, $q = 7$
  + $-3y = -x + 6 => y = 1/3 x - 2$; #h(0.5em) $m = 1/3$, $q = -2$
  + $2y = -5x - 4 => y = -5/2 x - 2$; #h(0.5em) $m = -5/2$, $q = -2$
  + $3y = 9 => y = 3$; #h(0.5em) $m = 0$, $q = 3$ (horizontale Gerade)
  + $2x = 5 => x = 5/2$: vertikale Gerade, keine Funktionsform
  + Mit $6$ multiplizieren: $3y - 2x - 6 = 0 => 3y = 2x + 6 => y = 2/3 x + 2$; #h(0.5em) $m = 2/3$, $q = 2$
][
  #kurz[$y = -4x + 7$][$y = 1/3 x - 2$][$y = -5/2 x - 2$][$y = 3$][vertikal][$y = 2/3 x + 2$]
]

#aufgabe[
  Zeichnen Sie die Graphen der Funktionen in ein Koordinatensystem.
  #grid(columns: (1fr, auto), column-gutter: 1em, align: (left + horizon, center),
    teile(spalten: 1, zeilenabstand: 0.9em,
      $f(x) = 2x - 3$,
      $g(x) = -1/2 x + 3$,
      $h(x) = 3/4 x$,
      $k(x) = -2$,
      $p(x) = -5/3 x + 1$,
    ),
    geraden-zeichnen,
  )
][
  Vorgehen: Punkt $(0 sep q)$ auf der $y$-Achse einzeichnen, dann Steigungsdreieck anhängen.
  + Start $(0 sep -3)$; 1 nach rechts, 2 nach oben.
  + Start $(0 sep 3)$; 2 nach rechts, 1 nach unten.
  + Start $(0 sep 0)$; 4 nach rechts, 3 nach oben (Proportionalität).
  + Horizontale Gerade durch $(0 sep -2)$.
  + Start $(0 sep 1)$; 3 nach rechts, 5 nach unten.
  #align(center, geraden-zeichnen)
][
  siehe Langlösung
]

#aufgabe[
  Bestimmen Sie die Funktionsterme der vier Geraden.
  #align(center, geraden-ablesen)
][
  + $g_1$: $q = 2$, 1 nach rechts, 1 nach oben: #h(0.3em) $y = x + 2$
  + $g_2$: $q = 4$, 1 nach rechts, 3 nach unten: #h(0.3em) $y = -3x + 4$
  + $g_3$: $q = -3$, 5 nach rechts, 2 nach oben: #h(0.3em) $y = 2/5 x - 3$
  + $g_4$: horizontal: #h(0.3em) $y = 3$
][
  #kurz[$y = x + 2$][$y = -3x + 4$][$y = 2/5 x - 3$][$y = 3$]
]

#aufgabe[
  Bestimmen Sie die Funktionsform der Geraden $g$.
  + $g$ hat die Steigung $2$ und geht durch $P(3 sep 1)$.
  + $g$ hat die Steigung $-3/4$ und geht durch $P(-4 sep 5)$.
  + $g$ geht durch $A(-1 sep -5)$ und $B(2 sep 4)$.
  + $g$ geht durch $A(-6 sep 1)$ und $B(3 sep -5)$.
  + $g$ geht durch $P(2 sep -1)$ und ist parallel zur Geraden $3x + 2y - 8 = 0$.
  + $g$ geht durch den Ursprung und durch $P(-5 sep 2)$.
][
  + $1 = 2 dot 3 + q => q = -5$. #h(0.5em) $y = 2x - 5$
  + $5 = -3/4 dot (-4) + q = 3 + q => q = 2$. #h(0.5em) $y = -3/4 x + 2$
  + $m = (4 - (-5))/(2 - (-1)) = 9/3 = 3$; #h(0.3em) $4 = 3 dot 2 + q => q = -2$. #h(0.5em) $y = 3x - 2$
  + $m = (-5 - 1)/(3 - (-6)) = (-6)/9 = -2/3$; #h(0.3em) $-5 = -2/3 dot 3 + q => q = -3$. #h(0.5em) $y = -2/3 x - 3$
  + $3x + 2y - 8 = 0 => 2y = -3x + 8 => y = -3/2 x + 4$, also $m = -3/2$. #h(0.3em) $-1 = -3/2 dot 2 + q => q = 2$. #h(0.5em) $y = -3/2 x + 2$
  + Durch den Ursprung: $q = 0$. $m = 2/(-5) = -2/5$. #h(0.5em) $y = -2/5 x$
][
  #kurz[$y = 2x - 5$][$y = -3/4 x + 2$][$y = 3x - 2$][$y = -2/3 x - 3$][$y = -3/2 x + 2$][$y = -2/5 x$]
]

// =====================================================================
#abschnitt[Lineare Funktionen]
// =====================================================================

#aufgabe[
  Gehören die Wertetabellen zu linearen Funktionen? Bestimmen Sie gegebenenfalls den Funktionsterm.
  #let tab(xs, ys) = table(
    columns: xs.len() + 1, align: center, inset: 4pt,
    [$x$], ..xs.map(v => [$#v$]),
    [$y$], ..ys.map(v => [$#v$]),
  )
  #teile(spalten: 2, zeilenabstand: 0.8em,
    tab((0, 1, 2, 3, 4), (4, 1, -2, -5, -8)),
    tab((-2, -1, 0, 1, 2), (4, 1, 0, 1, 4)),
    tab((1, 3, 5, 7, 9), (0, 1, 2, 3, 4)),
    tab((0, 1, 4, 5, 10), (2, 5, 14, 17, 32)),
  )
][
  + Linear: Pro Schritt nimmt $y$ um $3$ ab, $q = 4$. #h(0.3em) $f(x) = -3x + 4$
  + Nicht linear: Die Zunahmen $-3, -1, 1, 3$ sind nicht gleich (es ist $y = x^2$).
  + Linear: $Delta y = 1$ pro $Delta x = 2$, also $m = 1/2$. Aus $0 = 1/2 dot 1 + q$ folgt $q = -1/2$. #h(0.3em) $f(x) = 1/2 x - 1/2$
  + Linear: $(Delta y)/(Delta x) = 3/1 = 9/3 = 3/1 = 15/5 = 3$ überall, $q = 2$. #h(0.3em) $f(x) = 3x + 2$
][
  #kurz[$-3x + 4$][nicht linear][$1/2 x - 1/2$][$3x + 2$]
]

#aufgabe[
  Bestimmen Sie die Nullstelle und den Schnittpunkt des Graphen mit der $y$-Achse.
  #teile(spalten: 3,
    $f(x) = 4x - 10$,
    $g(x) = -2/3 x + 6$,
    $h(x) = 0.2 x + 1.5$,
    $k(x) = 5x$,
    $p(x) = -x - 4$,
    $r(x) = 7$,
  )
][
  + $4x = 10 => x = 2.5$; #h(0.5em) $(0 sep -10)$
  + $2/3 x = 6 => x = 9$; #h(0.5em) $(0 sep 6)$
  + $0.2 x = -1.5 => x = -7.5$; #h(0.5em) $(0 sep 1.5)$
  + $x = 0$; #h(0.5em) $(0 sep 0)$
  + $x = -4$; #h(0.5em) $(0 sep -4)$
  + keine Nullstelle (konstante Funktion); #h(0.5em) $(0 sep 7)$
][
  #kurz[$2.5$; $(0 sep -10)$][$9$; $(0 sep 6)$][$-7.5$; $(0 sep 1.5)$][$0$; $(0 sep 0)$][$-4$; $(0 sep -4)$][keine; $(0 sep 7)$]
]

#aufgabe[
  Bestimmen Sie die lineare Funktion $f$.
  + $f(0) = 3$ und $f(2) = 11$
  + $f(-2) = 7$ und $f(4) = -2$
  + Der Graph von $f$ hat die Nullstelle $6$ und schneidet die $y$-Achse bei $-4$.
  + $f$ ist eine Proportionalität mit $f(8) = 6$.
][
  + $q = f(0) = 3$; #h(0.3em) $m = (11 - 3)/2 = 4$. #h(0.5em) $f(x) = 4x + 3$
  + $m = (-2 - 7)/(4 - (-2)) = (-9)/6 = -3/2$; #h(0.3em) $7 = -3/2 dot (-2) + q => q = 4$. #h(0.5em) $f(x) = -3/2 x + 4$
  + Punkte $(6 sep 0)$ und $(0 sep -4)$: $m = (0 - (-4))/(6 - 0) = 2/3$, $q = -4$. #h(0.5em) $f(x) = 2/3 x - 4$
  + $f(x) = m x$ mit $8m = 6 => m = 3/4$. #h(0.5em) $f(x) = 3/4 x$
][
  #kurz[$4x + 3$][$-3/2 x + 4$][$2/3 x - 4$][$3/4 x$]
]

#aufgabe[
  Gegeben ist die Funktion $f(x) = -2x + 5$.
  + Liegen die Punkte $P(3 sep -1)$ und $Q(-2 sep 1)$ auf dem Graphen von $f$?
  + Der Punkt $R(a sep 13)$ liegt auf dem Graphen. Bestimmen Sie $a$.
  + Um wie viel ändert sich $f(x)$, wenn $x$ um $3$ zunimmt?
  + Für welche $x$ ist $f(x) > 0$?
][
  + $f(3) = -6 + 5 = -1$: $P$ liegt darauf. #h(0.5em) $f(-2) = 4 + 5 = 9 != 1$: $Q$ nicht.
  + $-2a + 5 = 13 => -2a = 8 => a = -4$
  + $f(x)$ ändert sich um $m dot Delta x = -2 dot 3 = -6$, nimmt also um $6$ ab.
  + Nullstelle bei $x = 2.5$. Da $f$ fällt, ist $f(x) > 0$ für $x < 2.5$.
][
  #kurz[$P$ ja, $Q$ nein][$a = -4$][nimmt um $6$ ab][$x < 2.5$]
]

#aufgabe[
  Berechnen Sie den Schnittpunkt der Graphen von $f$ und $g$.
  #teile(spalten: 2,
    [$f(x) = 2x + 1$, #h(0.3em) $g(x) = -x + 7$],
    [$f(x) = 1/3 x - 2$, #h(0.3em) $g(x) = -2/3 x + 1$],
    [$f(x) = 4x - 3$, #h(0.3em) $g(x) = 4x + 1$],
    [$f(x) = 0.5 x + 4$, #h(0.3em) $g(x) = -1.5 x$],
  )
][
  + $2x + 1 = -x + 7 => 3x = 6 => x = 2$; #h(0.3em) $f(2) = 5$. #h(0.5em) $S(2 sep 5)$
  + $1/3 x - 2 = -2/3 x + 1 => x = 3$; #h(0.3em) $f(3) = -1$. #h(0.5em) $S(3 sep -1)$
  + Gleiche Steigung, verschiedene $y$-Achsenabschnitte: Die Graphen sind parallel, kein Schnittpunkt.
  + $0.5 x + 4 = -1.5 x => 2x = -4 => x = -2$; #h(0.3em) $g(-2) = 3$. #h(0.5em) $S(-2 sep 3)$
][
  #kurz[$S(2 sep 5)$][$S(3 sep -1)$][keiner][$S(-2 sep 3)$]
]

// =====================================================================
#abschnitt[Proportionalitäten]
// =====================================================================

#aufgabe[
  Handelt es sich um eine Proportionalität, um eine lineare Funktion, die keine Proportionalität ist, oder um keine lineare Funktion? Geben Sie, wenn möglich, den Funktionsterm an.
  + Volumen in Liter $|->$ Masse in kg von Wasser (1 Liter wiegt 1 kg)
  + Anzahl Fahrten $|->$ Gesamtkosten in Fr. (Halbtax-Abo für 190 Fr., jede Fahrt kostet dann 8 Fr.)
  + Radius eines Kreises $|->$ Umfang des Kreises
  + Radius eines Kreises $|->$ Flächeninhalt des Kreises
  + Anzahl Personen, die sich eine Pizza für 24 Fr. teilen $|->$ Preis pro Person in Fr.
][
  + Proportionalität: $f(x) = x$
  + Linear, keine Proportionalität: $f(x) = 8x + 190$ (Grundbetrag 190 Fr.)
  + Proportionalität: $f(r) = 2 pi r$ (Proportionalitätsfaktor $2 pi$)
  + Keine lineare Funktion: $f(r) = pi r^2$. Doppelter Radius ergibt vierfache Fläche.
  + Keine lineare Funktion: $f(x) = 24/x$. Doppelt so viele Personen bezahlen nur halb so viel pro Person.
][
  #kurz[prop.: $x$][linear: $8x + 190$][prop.: $2 pi r$][nicht linear][nicht linear]
]

#aufgabe[
  Die Tabellen gehören zu Proportionalitäten. Ergänzen Sie sie und geben Sie jeweils den Funktionsterm an.
  #teile(spalten: 2,
    table(
      columns: 6, align: center, inset: 5pt,
      [$x$], [$3$], [$6$], [$10$], [], [$0.5$],
      [$y$], [$4.5$], [], [], [$24$], [],
    ),
    table(
      columns: 6, align: center, inset: 5pt,
      [$x$], [$4$], [$-2$], [], [$15$], [],
      [$y$], [], [$1.2$], [$-3$], [], [$0.3$],
    ),
  )
][
  + $m = 4.5/3 = 1.5$, #h(0.3em) $f(x) = 1.5 x$. #h(0.5em)
    #table(
      columns: 6, align: center, inset: 5pt,
      [$x$], [$3$], [$6$], [$10$], [$16$], [$0.5$],
      [$y$], [$4.5$], [$9$], [$15$], [$24$], [$0.75$],
    )
  + $m = 1.2/(-2) = -0.6$, #h(0.3em) $f(x) = -0.6 x$. #h(0.5em)
    #table(
      columns: 6, align: center, inset: 5pt,
      [$x$], [$4$], [$-2$], [$5$], [$15$], [$-0.5$],
      [$y$], [$-2.4$], [$1.2$], [$-3$], [$-9$], [$0.3$],
    )
][
  #kurz[$f(x) = 1.5 x$][$f(x) = -0.6 x$]
]

#aufgabe[
  Begründen Sie mit den Eigenschaften der Proportionalität: Die Funktion $f(x) = 3x + 2$ ist keine Proportionalität.
][
  Zum Beispiel: $f(1) = 5$, aber $f(2) = 8 != 2 dot 5$. Doppelt so viel $x$ ergibt nicht doppelt so viel $y$. \
  Oder: Der Quotient $f(x)/x$ ist nicht konstant: $f(1)/1 = 5$, aber $f(2)/2 = 4$. \
  Oder: Der Graph geht nicht durch den Ursprung, denn $f(0) = 2 != 0$.
][
  z.B. $f(2) != 2 dot f(1)$
]

// =====================================================================
#abschnitt[Anwendungen]
// =====================================================================

#aufgabe[
  Eine Sanitärfirma verrechnet eine feste Pauschale für die Anfahrt und einen festen Stundenansatz. Für einen Einsatz von $2 "h"$ bezahlt man 260 Fr., für $3.5 "h"$ 380 Fr.
  + Bestimmen Sie die Kosten $K(t)$ in Abhängigkeit der Arbeitszeit $t$ (in h).
  + Wie hoch sind die Anfahrtspauschale und der Stundenansatz?
  + Wie lange hat ein Einsatz gedauert, der 500 Fr. gekostet hat?
][
  + $m = (380 - 260)/(3.5 - 2) = 120/1.5 = 80$; #h(0.3em) $260 = 80 dot 2 + q => q = 100$. #h(0.5em) $K(t) = 80 t + 100$
  + Anfahrtspauschale $q = 100$ Fr., Stundenansatz $m = 80$ Fr./h
  + $80 t + 100 = 500 => t = 5$: #h(0.3em) $5$ Stunden
][
  #kurz[$K(t) = 80 t + 100$][100 Fr.; 80 Fr./h][$5 "h"$]
]

#aufgabe[
  Ein Auto startet mit vollem Tank ($50$ Liter). Es verbraucht $6.5$ Liter Benzin pro $100 "km"$.
  + Bestimmen Sie die Benzinmenge $V(s)$ im Tank in Abhängigkeit der gefahrenen Strecke $s$ (in km).
  + Bei 8 Litern leuchtet die Reservelampe auf. Nach wie vielen Kilometern ist das der Fall?
  + Geben Sie eine sinnvolle Definitionsmenge und die Bildmenge an.
][
  + $m = -6.5/100 = -0.065$ Liter pro km, $q = 50$. #h(0.5em) $V(s) = -0.065 s + 50$
  + $-0.065 s + 50 = 8 => 0.065 s = 42 => s approx 646$: nach etwa $646 "km"$
  + Der Tank ist leer, wenn $-0.065 s + 50 = 0$, also $s approx 769 "km"$. \
    $DD = {s sep 0 <= s <= 769}$ (gerundet), #h(0.5em) $V(DD) = {y sep 0 <= y <= 50}$
][
  #kurz[$V(s) = -0.065 s + 50$][$approx 646 "km"$][$0 <= s <= 769$; $0 <= y <= 50$]
]

#aufgabe[
  Eine Schraubenfeder ist ohne Gewicht $12 "cm"$ lang. Hängt man ein Gewicht von $200 "g"$ an, so ist sie $15 "cm"$ lang. Die Länge $L$ (in cm) ist eine lineare Funktion der angehängten Masse $x$ (in g).
  + Bestimmen Sie $L(x)$.
  + Wie lang ist die Feder mit $500 "g"$?
  + Ist die Länge der Feder proportional zur Masse? Welche Grösse ist proportional zur Masse?
][
  + $q = 12$, #h(0.3em) $m = (15 - 12)/200 = 0.015$. #h(0.5em) $L(x) = 0.015 x + 12$
  + $L(500) = 7.5 + 12 = 19.5 "cm"$
  + Nein, denn $q = 12 != 0$. Proportional zur Masse ist die Verlängerung $L(x) - 12 = 0.015 x$.
][
  #kurz[$L(x) = 0.015 x + 12$][$19.5 "cm"$][nein; die Verlängerung]
]

#aufgabe[
  In einer Wechselstube erhält man für 1 Fr. genau 1.05 €.
  + Bestimmen Sie den Betrag in € in Abhängigkeit des Betrags $x$ in Fr. Um was für eine Funktion handelt es sich?
  + Eine Bank verlangt zum gleichen Kurs eine feste Gebühr von 5 Fr. pro Wechsel (sie wird vom Betrag abgezogen, bevor gewechselt wird). Bestimmen Sie auch hier den Betrag in € in Abhängigkeit von $x$.
  + Wie viel € erhält man für 300 Fr. bei der Wechselstube und bei der Bank?
][
  + $e(x) = 1.05 x$: Proportionalität mit Proportionalitätsfaktor $1.05$
  + $b(x) = 1.05 (x - 5) = 1.05 x - 5.25$: linear, aber keine Proportionalität
  + Wechselstube: $e(300) = 315$ €; #h(0.5em) Bank: $b(300) = 315 - 5.25 = 309.75$ €
][
  #kurz[$1.05 x$, Proportionalität][$1.05 x - 5.25$][315 €; 309.75 €]
]

#aufgabe[
  Mia startet um 9 Uhr zu einer Velotour und fährt mit konstant $15 "km/h"$. Ihr Bruder Noah startet eine Stunde später am gleichen Ort und fährt ihr auf derselben Strecke mit $25 "km/h"$ nach.
  + Geben Sie für beide die zurückgelegte Strecke in Abhängigkeit der Zeit $t$ (in h nach 9 Uhr) an.
  + Zeichnen Sie beide Graphen in ein Koordinatensystem ($0 <= t <= 4$).
  + Wann und nach wie vielen Kilometern holt Noah seine Schwester ein?
][
  + Mia: $s_M (t) = 15 t$ (Proportionalität). Noah ist ab $t = 1$ unterwegs, nach $t$ Stunden also $t - 1$ Stunden: \
    $s_N (t) = 25(t - 1) = 25 t - 25$ für $t >= 1$.
  + Graph:
    #velotour
  + $15 t = 25 t - 25 => 10 t = 25 => t = 2.5$. Um 11:30 Uhr, nach $15 dot 2.5 = 37.5 "km"$.
][
  #kurz[$15 t$; $25 t - 25$][Graph][11:30 Uhr, $37.5 "km"$]
]
