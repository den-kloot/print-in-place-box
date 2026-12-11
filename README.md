# Print-in-Place Aufbewahrungsbox mit Klick-Verschluss

Eine einfache, leere Aufbewahrungsbox für den 3D-Drucker. Sie wird **in einem Stück** gedruckt, das Scharnier inklusive. Du musst nichts zusammenbauen, brauchst keine Schrauben und keinen Support.
Deckel zudrücken → **Klick**. Knopf vorne drücken → Deckel geht auf.

Auf dem Deckel ist ein Hund eingeprägt (optional).

![Druckposition](images/print_layout.png)

| Geschlossen | Beim Öffnen | Verschluss (außen / innen) |
|---|---|---|
| ![zu](images/closed.png) | ![auf](images/opening.png) | ![Feder](images/latch_spring.png) |

## Eckdaten

- Außenmaße geschlossen: **150 × 105 × 72 mm** – davon Unterteil **50 mm**, Deckel **22 mm**. Nutzbare Tiefe im Unterteil ca. 48 mm.
- Gedruckt wird **aufgeklappt**, beide Hälften liegen offen auf dem Bett. Platzbedarf auf dem Bett: 150 × 222 mm.
- Getestet im Slicer auf einem **Bambu Lab P2S**, 0,4-mm-Düse, 0,20-mm-Schichten, PETG HF, Textured PEI: ca. **3 h 20 min, 158 g**. Der Slicer meldet keine Warnungen, Support ist nicht nötig.
- Geht genauso mit PLA (ca. 158 g).

## Dateien

| Datei | Inhalt |
|---|---|
| `box_print.stl` | druckfertig (aufgeklappt) für jeden Slicer |
| `box_P2S_PETG.gcode.3mf` | fertig gesliced für Bambu Lab P2S, PETG HF, Textured PEI |
| `box.scad` | OpenSCAD-Quelle, parametrisch (Größe, Wände, Verschluss, Deko) |
| `dog.svg` | Hunde-Motiv für den Deckel |

## So funktioniert es

**Scharnier:** Es hat 5 Glieder. Die Glieder am Unterteil tragen Kegelzapfen, die in Kegelbuchsen der Deckel-Glieder greifen. Überall sind mindestens 0,25 mm Spalt, deshalb verschmilzt beim Druck nichts. Die Achse liegt auf halber Gesamthöhe (36 mm), damit Unterteil und flacherer Deckel beide flach auf dem Bett liegen; die Deckel-Glieder hängen dafür mit 0,8 mm Abstand hinter der Rückwand nach unten. Nach dem Druck das Scharnier einmal vorsichtig hin und her bewegen.

**Verschluss:** Der obere Streifen der Vorderwand ist eine **Blattfeder**. Sie ist 72 mm lang (Rest der Vorderwand bleibt voll und steif), 1,2 mm dick, an beiden Enden fest und durch einen schrägen 45°-Schlitz vom Rest der Wand getrennt. In der Mitte sitzt ein Pfosten mit Haken, der in eine Tasche im Deckel einrastet.
- Die Feder biegt sich **in Richtung der Druckschichten** und nicht quer dazu. Deshalb bricht sie nicht an einer Schichtgrenze.
- Zwei Anschläge hinter der Feder begrenzen den Weg auf 2,2 mm. Der Haken ist schon ab ca. 1,5 mm frei.
- Beim ersten Mal den Knopf einmal ganz eindrücken, damit sich die Feder sauber vom Schlitz löst.

## Anpassen (OpenSCAD)

Parameter oben in `box.scad`:
- `W`, `D`: Grundfläche; `Hb` / `Hl`: Höhe Unterteil / Deckel (frei wählbar, das Scharnier passt sich an)
- `lcl`, `vcl`, `ag`, `pcl`: Spiel der Zentrierleisten, des Hakens und des Scharniers
- `t`: Wandstärke
- `tt` und `Lb`: Dicke und Länge der Feder. Dicker oder kürzer macht den Klick härter.
- `he`: wie tief der Haken greift
- `deco = false`: ohne Hund

Export: `openscad -o box_print.stl -D '$fn=64' box.scad`, anschließend im Slicer prüfen. `lid_angle=0` zeigt die geschlossene Box zur Kontrolle.

## Lizenz und Haftung

**CC0 1.0 (Public Domain).** Jeder darf alles kopieren, ändern, drucken, verkaufen und weitergeben, für jeden Zweck und ohne Namensnennung. Siehe [LICENSE](LICENSE).

**Ohne Gewähr.** Die Dateien werden so bereitgestellt, wie sie sind, **ohne jede Garantie oder Gewährleistung**, ausdrücklich oder stillschweigend. Das gilt auch für Funktion, Druckbarkeit, Maßhaltigkeit und Eignung für einen bestimmten Zweck. **Jede Haftung** für Schäden, die aus der Nutzung entstehen, ist ausgeschlossen, soweit gesetzlich zulässig. Nutzung auf eigene Verantwortung. Kein Spielzeug: Kleinteile und abgebrochene Teile von Kleinkindern fernhalten.

Ausnahme: `dog.svg` ist das Icon „dog“ aus [Font Awesome Free](https://fontawesome.com) 6.5.2 von Fonticons, Inc., lizenziert unter [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Wer das Motiv weitergibt, muss diese Quelle nennen. Ohne Motiv (`deco = false`) ist alles CC0.

Alle genannten Marken- und Produktnamen (z. B. Bambu Lab, P2S) gehören ihren Inhabern und dienen nur zur Beschreibung. Das Projekt hat mit diesen Firmen nichts zu tun.

---

## English (short)

A simple, empty **print-in-place storage box** with a **snap latch**. It prints in one piece, hinge included, with no assembly, no screws and no supports. Press the lid down and it clicks shut; push the front button to open. Closed size is 150 × 105 × 72 mm (50 mm base, 22 mm lid). Sliced for a Bambu Lab P2S (PETG HF, Textured PEI, ~3 h 20 min, 158 g). The latch is a leaf spring formed by the top strip of the front wall. It bends within the layer plane, so it does not snap along a layer line. The OpenSCAD source is parametric.

**License:** CC0 1.0. Do whatever you want with it. **No warranty, no liability**: the files are provided "as is", without warranty of any kind, and you use them at your own risk. Exception: `dog.svg` is Font Awesome Free "dog" (CC BY 4.0, © Fonticons, Inc.).
