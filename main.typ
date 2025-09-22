#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#import "@preview/showybox:2.0.4": showybox
#import "@preview/ilm:1.4.1": *

#show: codly-init.with()

// Display inline code in a small box that retains the correct baseline.
#show raw.where(block: false): box.with(
  fill: fill-color.darken(2%),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)

#codly(languages: codly-languages, number-format: none)
#let kbd(body) = text(font: "Libertinus Keyboard")[#body]
#let pyt(body) = raw(body, lang: "python")
#let emo(body) = text(bottom-edge: "bounds", top-edge: "baseline", size: 0.75em, box(body))
#set text(lang: "no")
#set par(justify: true)
#show math.equation: set text(font: "Libertinus Math")
#show figure.where(kind: image): set figure(supplement: [Figur])

#show link: set text(fill: red.darken(60%))
#show link: underline
#show link: it => {
  it
  if type(it.dest) != label {
    sym.wj
    h(1.0pt)
    sym.wj
    super(box(height: 2pt, text(size: 5pt)[#sym.arrow.tr]))
  }
}

#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  it
}
#set page(header: grid(
  columns: (1fr, auto, 1fr),
  align: (left, center, right),
  [Matematikk S2], [Jupyter Notebooks], [2025–26]
), numbering: "1")

#page(
  header: none,
  numbering: none,
  align(
    left + horizon,
    block(width: 90%)[
      #let v-space = v(2em, weak: true)
      #text(3em)[*Jupyter Notebooks*]
      #v-space
      #text(1.6em, [Dahlske videregående skole])
      #v-space
      #block(width: 80%)[
        #par(leading: 0.78em, justify: true, linebreaks: "optimized")[Jupyter Notebooks er et program som lar deg kombinere Pythonkode, tekst, matematikk, resultater og grafer i samme dokument.]
        #par(leading: 0.78em, justify: true, linebreaks: "optimized")[
      Dette dokumentet forklarer hvordan du installerer Jupyter Notebooks sammen med Anaconda og Visual Studio Code.]
      ]
      #v-space
      #text()[Ståle Gjelsten 2025]
    ],
  ),
)

#outline(title: "Innholdsfortegnelse")


= Introduksjon

== Hvorfor bruke Jupyter Notebooks?
Det er to grunner til at dere lærer programmering på videregående:

1. Dere skal bli bedre til å tenke algoritmisk – altså at dere bryter ned kompliserte problemer til enklere problemer som kan løses i ulike steg
2. Dere skal bruke teknologi som gjør dere i stand til å løse problemer som er så kompliserte at de ikke kan løses uten hjelpemidler

Jupyter Notebooks er en type filer hvor du kan kombinere tekst, matematikk og programmering i samme fil. Det gjør at det blir enklere for deg å skrive ned forklaringer til programmene dine, og du kan lage en Notebook (notatblokk) til hvert tema vi programmerer. Istedenfor å sjekke 6 forskjellige filer med serielåneksempler, så kan du nå sjekke en fil hvor du både har tekst og eksempler.

Vi skal skrive Pythonkoden i programmet Visual Studio Code. Det gjør at datamaskinen automatisk fullfører navnene på funksjoner og på variabler, slik at du skriver mindre feil og får færre feilmeldinger.

#showybox(
  title: "Hva er spesielt med Jupyter Notebooks?",
  frame: (border-color: blue, title-color: blue.lighten(30%), body-color: blue.lighten(95%), footer-color: blue.lighten(80%)),
)[
  I motsetning til vanlige `.py`-filer kan Jupyter Notebooks blande _kode_, _tekstforklaringer_ og _resultater_ (for eksempel grafer og tabeller) i samme dokument.
  Dette gjør at du kan forklare hva koden gjør samtidig som du viser kjøringen av den.

  Dette er spesielt nyttig når du skal:
  - Dokumentere prosessen din steg for steg
  - Lære nye konsepter og ha forklaringer rett ved siden av koden
  - Lage rapporter der både teori, kode og resultater henger sammen

  Jupyter Notebook-filer har filendelsen `.ipynb`.
]

== Mappestruktur for programmering
Jeg anbefaler at du lager en egen mappe til programmeringen i matematikk. Du velger selv hvordan du gjør dette, men jeg vil anbefale at du har alle skolefilene dine i OneDrive-mappa på datamaskinen. Et eksempel på en fornuftig filstruktur er vist i #ref(<mappestruktur>).

#figure(
  image("assets/mappestruktur.png", width: 17%),
  caption: [Foreslått mattestruktur for programmering],
) <mappestruktur>

#pagebreak()

= Installasjon av programvare
For å kunne bruke Jupyter Notebooks må vi installere to programmer: Anaconda og Visual Studio Code.

- Anaconda er en samling av Python og mange tilleggsprogrammer. Det er en stor pakke som egentlig er litt _overkill_ sammenlignet med hva vi trenger i videregående, men du trenger kun å installere Anaconda en gang. Etter installasjonen trenger du egentlig ikke tenke på det igjen.
- Visual Studio Code er programmet vi skriver koden vår i.

== Framgangsmåte for installasjon av programmer
#list(marker: sym.ballot, [
  Åpne programmet `Terminal`. Du finner det ved å trykke på Windows-knappen #text(font: "Libertinus Keyboard")[Windows] og skrive inn `Terminal`.
], [Installer Anaconda ved å skrive inn nøyaktig denne kommandoen (det tar kjempelang tid).])

#grid(
  columns: (1.2em, 1fr),
  [], [
    ```powershell
winget install --source winget -e --id Anaconda.Anaconda3
```
    Dersom du får spørsmål om å godta vilkår så skriver du bokstaven `J` eller `Y` for å godta.
  ]
)
#list(
  marker: sym.ballot,
  [Etter at Anaconda er ferdig installert, så installerer du Visual Studio Code med følgende kommando ],
)
#grid(
  columns: (1.2em, 1fr),
  [], [
    ```powershell
winget install --source winget -e --id Microsoft.VisualStudioCode
```
  ]
)

= Oppsett av programvare

#showybox(
  title: "Om Visual Studio Code",
  frame: (border-color: blue, title-color: blue.lighten(30%), body-color: blue.lighten(95%), footer-color: blue.lighten(80%)),
)[
  Visual Studio Code er et koderedigeringsprogram som kan brukes til alle programmeringsspråk. Vi skal bruke det til å skrive Python-kode ved hjelp av en funksjon som heter Jupyter notebooks.
]

== Installere utvidelser i Visual Studio Code
Vi skal installere to utvidelser til Visual Studio Code for å kunne skrive Python-kode effektivt. Åpne først Visual Studio Code ved å åpne Start menyen (trykk på #text(font: "Libertinus Keyboard")[Windows]-knappen) og skriv inn `Code`.

+ Åpne `Extensions` → Søk etter `Python` → Trykk på `Installer`-knappen. Se #ref(<utvidelser-vscode>).
+ Åpne `Extensions` → Søk etter `Jupyter` → Trykk på `Installer`-knappen.
+ *Frivillig:* Åpne `Extensions` → Søk etter `Black Formatter` <black> → Trykk på `Installer`-knappen.

*OBS!* Alle disse tre utvidelsene er utviklet av Microsoft. Pass på at de er merket med #sym.ballot.check
*Microsoft*.

#figure(
  image("assets/utvidelser.png", width: 80%),
  caption: [Installere utvidelser i Visual Studio Code],
) <utvidelser-vscode>

== Deaktivere Copilot

1. Åpne kommandopaletten ved å trykke knappene #text(font: "Libertinus Keyboard")[Ctrl Shift P] (eller velg `View` → `Command Palette` fra verktøylinja i toppen av programvinduet).
2. Skriv inn `Copilot disable`.
3. Du vil nå se flere valg, velg linjen med `GitHub Copilot: Disable completions`

#showybox(
  title: "Deaktivere Copilot",
  frame: (border-color: red, title-color: red.lighten(17%), body-color: red.lighten(95%), footer-color: red.lighten(80%)),
)[
  #link("https://code.visualstudio.com/docs/copilot/getting-started")[Copilot] i Visual Studio Code er et kunstig intelligens-verktøy som hjelper oss å kode, blant annet ved at det foreslår hva vi bør skrive.

  Det er et fantastisk verktøy, men for at vi mennesker skal lære, så er vi nødt til å tenke. Synapsene i hjernen din vil bli sterkere dersom det er _du som finner løsningen_, enn hvis du godtar løsningen til noen andre. Det tar litt lengre tid å gjøre det selv, men vi er tross alt på skolen for å lære og utvikle oss, ikke for å skrive Pythonkode.
]

== Oppstart av Visual Studio Code

1. Velg `File` → `Open Folder` og marker mappa til Python-programmene dine. Trykk på `Velg mappe`.
2. Åpne kommandopaletten ved å trykke knappene #text(font: "Libertinus Keyboard")[Ctrl Shift P] (eller velg `View` → `Command Palette` fra verktøylinja i toppen av programvinduet).
3. Velg `Create: New Jupyter notebook`. Du har nå opprettet en Jupyter Notebook. Dette er en fil som kan inneholde flere bokser med Python-kode og flere bokser med tekst.
4. Du må velge en _kernel_ for å kunne kjøre Python-koden. Velg `Select Kernel` og `Python Environments…`, se #ref(<vscode-select-kernel>). Deretter velger du `anaconda3`, se #ref(<vscode-select-kernel>).

#figure(
  image("assets/vscode-select-kernel.png", width: 80%),
  caption: [`Select Kernel` og `Python Environments…`],
) <vscode-select-kernel>

#figure(
  image("assets/vscode-select-kernel2.png", width: 80%),
  caption: [Velg kernelen som heter `anaconda3`],
) <vscode-select-kernel2>

= Bruk av Jupyter Notebooks
En Jupyter Notebook (heretter kaller vi dem bare notatblokker) består av én eller flere bokser med kode eller tekst.

1. Du legger til en ny boks med kode ved å trykke på `+ Code`, se #ref(<notebook>).
2. Du legger til en ny boks med tekst ved å trykke på `+ Markdown`, se #ref(<notebook>).

Ved siden av boksene så finnes det en liten avspillingsknapp #sym.triangle.stroked.r som _kjører_ koden i boksen. Variabler som opprettes i en boks er også tilgjengelige i de andre boksene. På denne måten kan du fortsette et program over flere bokser om du ønsker. _Output_ fra en boks vises direkte under boksen.

#figure(
  image("assets/notebook.png", width: 80%),
  caption: [Opprett bokser og kjør kode],
) <notebook>

Legg gjerne merke til at notatblokken min _ikke_ er lagret enda. Det kan du se ved filen heter `Untitled-1.ipynb`, samtidig som du ser en hvit sirkel ved siden av filnavnet.

#showybox(
  title: [#emoji.floppy Lagre ofte!],
  frame: (border-color: green, title-color: green.lighten(17%), body-color: green.lighten(95%), footer-color: green.lighten(80%)),
)[
  Du er nødt til å lagre din Jupyter Notebook selv. Du kan lagre på to måter:

  1. Tast hurtigtastene #kbd[Ctrl S].
  2. Velg `File` → `Save` fra menylinja helt i øvre, venstre hjørne av vinduet.
]


= Bruk av notatblokker til Python
Etter at du har opprettet en ny kodeblokk med `+ Code`-knappen er du klar til å skrive Pythonkode. Gjør en test allerede nå ved å legge inn et enkelt Pythonprogram og trykk på #sym.triangle.stroked.r.

```python
a = 2
b = 3
c = a * b
print(c)
```
#showybox(
  title: [Hurtigtaster],
  frame: (border-color: green, title-color: green.lighten(30%), body-color: green.lighten(95%), footer-color: green.lighten(80%)),
)[
  - Tast #text(font: "Libertinus Keyboard")[Shift Enter] for å kjøre koden i en boks istedenfor å trykke på #sym.triangle.stroked.r knappen.
  - Tast #kbd[Alt Shift F] for å formatere koden pent (krever at du installerte #link(<black>)[Black Formatter])
  - Tast #kbd[Shift L] for å vise linjenummere i koden din (det er spesielt nyttig når du skal tolke feilmeldinger)
]

== IntelliSense og hjelp uten internett

Når du skriver Pythonkode i Visual Studio Code, får du automatisk hjelp gjennom *IntelliSense*.
Dette gjør at programmet foreslår variabler, funksjoner og metoder mens du skriver.

Hvis du har importert mattefunksjoenen med #pyt("import math"), og du skriver #pyt("math.") så vil det komme opp en liste med alt som finnes i pakken `math`, som `sin`, `cos` og `sqrt`.
Hvis du holder musepekeren over en funksjon, får du ofte en kort forklaring på hva den gjør og hvilke argumenter den tar inn.

Dette er nyttig når du ikke husker alt utenat, eller når du ønsker å oppdage hvilke muligheter et bibliotek gir.

=== Finne riktig funksjon
Ofte lurer man på: *"Hvilken funksjon skal jeg bruke?"*
- IntelliSense kan hjelpe deg å se hva som finnes i en pakke.
- Hvis du bare skriver `plt.` (fra `matplotlib.pyplot`) og trykker på #kbd[Tab], får du opp en liste over alle funksjoner du kan bruke.
- Hvis du begynner å skrive deler av navnet, foreslår IntelliSense riktig funksjon, f.eks. `plt.plo` → `plt.plot()`.

Dette gjør det lettere å lære nye biblioteker.

=== Hjelpefunksjoner i notatblokker
Selv uten internett kan du finne ut mye om hvordan funksjoner og pakker fungerer.
Notatblokker har flere innebygde hjelpefunksjoner:

+ *Spørsmålstegn `?`:*
  Viser dokumentasjon om en funksjon eller klasse.
  ```python
   import random
   random.randint?
   ```

+ *Dobbelt spørsmålstegn `??`:*
  Viser mer detaljert informasjon, ofte inkludert kildekoden.
  ```python
   random.randint??
   ```

+ *Tab-fullføring:*
  Hvis du skriver `random.` og trykker på #kbd[Tab], får du opp en liste over alle tilgjengelige funksjoner i `random`-pakken.

+ *`help()`-funksjonen:*
  Du kan også bruke den innebygde `help()` i Python:
  ```python
   help(round)
   ```

Dere har altså tilgang til mange hjelpefunksjoner selv om dere ikke er tilkoblet internett.


== Feilsøking i notatblokker
#showybox(title: [Hva er en debugger?], frame: (border-color: blue, title-color: blue.lighten(30%), body-color: blue.lighten(95%), footer-color: blue.lighten(80%)), [En _debugger_ (engelsk for å fjerne #link("https://no.wikipedia.org/wiki/Programvarefeil")[_bugs_]) er et feilsøkingsverktøy – det hjelper deg å finne feilene i programmet ditt. Feilsøkingsverktøyet er spesielt nyttig i de tilfellene hvor det ikke er noe åpenbart feil med programmet ditt, men du er usikker på om svarene riktige.])

Feilsøkingsverktøyet (engelsk: _debuggeren_) i Visual Studio Code lar deg blant annet gå gjennom et Pythonprogram steg-for-steg. Du kan starte en enkel versjon av feilsøkingsverktøyet ved å markere en linje i koden din og taste #kbd[F10] (du må sikkert holde inn #kbd[Fn]-tasten samtidig). Fortsett å taste #kbd[F10] for å gå gjennom programmet ditt linje-for-linje. Du kan følge med på hvordan verdiene av variablene utvikler seg, slik som vist i @debug2.

#showybox(
  title: [#emo(emoji.floppy) Husk å lagre!],
  frame: (border-color: red, title-color: red.lighten(17%), body-color: red.lighten(95%), footer-color: red.lighten(80%)),
)[
  Feilsøkingsverktøyet vil ikke fungere før du har lagret notatblokken din. #kbd[Ctrl Shift S]
]

=== Bruke bruddpunkter til feilsøking
For å starte fullversjonen av feilsøkingsverktøyet må du først definere et bruddpunkt (engelsk: _break point_) i koden din, se @bruddpunkt. Dette gjøres ved å klikke i margen til venstre for kodeblokken. Veldig ofte ønsker vi å finne ut hva som skjer inni en løkke, da må du sette bruddpunktet på linja som starter løkka.

#figure(image("assets/bruddpunkt.png", width: 50%), caption: [Bruddpunkt på linje 5]) <bruddpunkt>

Etter at bruddpunktet er satt så kan du starte feilsøkingsverktøyet ved å klikke på nedoverpilen (#text(font: "Arial")[#sym.arrowhead.b]) markert _Debug cell_ i @bruddpunkt, eller ved å trykke hurtigtasten #kbd[Ctrl Shift Enter]. Programmet kjører da helt fram til bruddpunktet, deretter stopper kjøringen av programmet, og du kan bruke feilsøkingsverktøyene.

=== Bruk av feilsøkingsverktøyet
Når feilsøkeren har startet så ser du et bilde som vist i @debug1. Til venstre ser du de nåværende verdiene til alle variablene i programmet. I tillegg ser du verdiene av variablene i selve kodeblokken (se den grå teksten i linje 1–3). @debug1 viser også feilsøkingsverktøyene i toppen av skjermen.

#let itemNumber = counter("itemNumber")

#list(marker: move(dy: 0pt, box(circle(inset: 1pt, fill: rgb("#8A51FF").darken(20%), align(center + horizon)[#text(top-edge: "bounds", bottom-edge: "bounds", fill: white, size: 0.8em, font: "Arial", weight: 800)[#context itemNumber.step() #context itemNumber.display()]]))), spacing: 0.6em, [#kbd[F5] Bruk `Continue`-knappen (#h(0.1em)#box(rect(height: 0.45em, width: 0.1em, stroke: (top: none, left: none, right: none, bottom: 0.5pt + black), fill: black))#sym.triangle.stroked.r) for å kjøre programmet helt fram til bruddpunktet.], [ #kbd[F10] Bruk `Step Over`-knappen (#sym.arrow.cw.half) for å kjøre neste linje av programmet.], [#kbd[Shift F5] Bruk `Disconnect`-knappen (#emo[#emoji.powerplug]) for å avslutte debuggingen.])

#grid(
  columns: (5fr, 4fr),
  align: center + horizon,
  [#figure(image("/assets/debug-1.png"), caption: [Verktøyene i debuggeren]) <debug1>], [#figure(image("assets/debug-3.png"), caption: [Variablenes verdier er synlige]) <debug2>]
)

== Se verdien av alle variabler
Du kan se verdiene til _alle_ variablene i koden din uten å bruke `print()`-funksjonen. Trykk på `Jupyter Variables` i menylinja (knappen ligger til høyre for `+ Code` og `+ Markdown`).

== Kopiere kode til OneNote eller Word
Hvis du kopierer koden din (#kbd[Ctrl C]) og limer inn i OneNote eller Word (#kbd[Ctrl V]) så vil du se at fargeleggingen av koden din følger med.


= Skriv tekst og matematikk i notatblokka
Etter at du har opprettet en ny tekstblokk med `+ Markdown`-knappen er du klar til å skrive tekst. _Markdown_ er et tekstformat som bruker enkle symboler for å formatere tekst. Det kraftigste verktøyet for skolebruk er nok muligheten til å skrive matematikk.

=== Enkel formatering i Markdown
```markdown
# Overskrift på nivå 1
## Overskrift på nivå 2
### Overskrift på nivå 3

*Stjerner rundt teksten uthever teksten med kursiv*
**Doble stjerner uthever teksten med fet skrift**

En tom linje starter et nytt avsnitt.

- En liste starter med bindestrek

1. En nummerert liste starter med tall og punktum
2. og fortsetter på denne måten.

Matematikk på linje med teksten skrives som $x=2$
Mens matematikk som skal vises på egne linjer skrives med doble dollartegn ↓
$$ f(x) = x^2 $$

```

=== Skrive matematikk i Markdown
Markdown i notatblokker har innebygd støtte for #link("https://en.wikipedia.org/wiki/LaTeX")[LaTeX]-kode til matematikk. Dette er den vanligste måten å skrive matematikk internasjonalt. Det tar tid å lære seg alle funksjonene i LaTeX, men du kommer fort i gang og lærer deg det viktigste! Du kan også bruke LaTeX-kode til å skrive formler i Microsoft Word.

Til venstre så ser du koden du kan skrive i Markdownblokkene, og til høyre ser du hvordan resultatet blir dersom du velger å kjøre Markdownblokken ved å trykke på #sym.triangle.stroked.r. Legg merke til at vi bruker doble dollartegn (`$$x=2$$`) for å skrive matematikk som står alene på en linje og enkle dollartegn (`$x=2$`) for å skrive matematikk som står på samme linje som teksten.
#grid(
  columns: (1.5fr, 1fr),
  column-gutter: 1em,
  align: (x, y) => if x == 1 { center } else { left },
  [
    ```markdown
$$f(x) = 2x^3$$
Vi vet at $a_n = a_1 + (n-1) \cdot d$, derfor…

$$ x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a} $$

$$\sum_{i=1}^n 2^{i-1} = 1+2+4+8+\dots$$

```
  ], [$ f(x) = 2x^3 $
  #v(-0.5em)Vi vet at $a_n=a_1+(n-1) dot d$, derfor…
  #v(-0.2em)
  $ x= (-b plus.minus sqrt(b^2 - 4a c)) / (2a) $
  #v(-0.9em)
  $ sum_(i=1)^n 2^(i-1) = 1 + 2 + 4 +8 +... $ ]
)

For å vise ferdig formatert tekst så kan du trykke på #sym.checkmark eller hurtigtastene #kbd[Shift Enter] eller #kbd[Esc], se #ref(<vis-markdown>).

#figure(
  image("assets/vis-markdown.png", width: 100%),
  caption: [Markdownkode i redigeringsmodus og visningsmodus],
) <vis-markdown>

De viktigste matematikkfunksjonene i LaTeX finner du på #link("https://www.rpubs.com/aaaaaa1234sta/1197405")[denne nettsiden]. En oversikt over nesten alle matematikkfunksjonene finner du hos #link("https://en.wikibooks.org/wiki/LaTeX/Mathematics")[LaTeX på Wikibooks].
