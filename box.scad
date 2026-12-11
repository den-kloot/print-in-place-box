// =====================================================================
//  Print-in-Place Aufbewahrungsbox mit Klick-Verschluss
//  - Scharnier wird fertig ineinander gedruckt (Kegel-Zapfen, kein Pin)
//  - Verschluss: Blattfeder (oberer Streifen der Vorderwand) mit Haken.
//    Deckel zudruecken -> "Klick". Knopf vorne druecken -> Deckel frei.
//  - Ein Druckteil, keine Schrauben, kein Zusammenbau, kein Support.
//  Alle Masse in mm. Gedruckt wird aufgeklappt (Deckel offen, flach).
// =====================================================================

/* [Groesse] */
W  = 150;   // Breite (X)
D  = 105;   // Tiefe (Y)
Hb = 50;    // Hoehe Unterteil (Kiste)
Hl = 22;    // Hoehe Deckel   (Box zu = Hb + Hl)
R  = 6;     // Eckenradius aussen

/* [Waende] */
t   = 2.6;  // Wandstaerke
fl  = 2.0;  // Boden / Deckelplatte

/* [Scharnier] */
g   = 5.5;    // halber Spalt zwischen den Haelften (Achse liegt mittig)
kr  = 4.6;    // Knoechel-Radius (muss < g sein)
nk  = 5;      // Anzahl Knoechel (ungerade!)
Lh  = W - 2*R - 16; // Scharnierlaenge
ag  = 0.3;    // axialer Spalt zwischen Knoecheln
pr  = 2.4;    // Kegelzapfen Basisradius
pcl = 0.4;    // Radialspiel Kegelbuchse an der Stirnflaeche (=> ~0.28 mm Normalspiel)
kc  = 0.8;    // Abstand Deckel-Scharnierarm <-> Rueckwand Unterteil

/* [Verschluss] */
// Feder = oberer Streifen der Vorderwand, beidseitig eingespannt.
// Biegt sich IN Schichtrichtung (nicht quer zu den Layern) -> bruchfest.
Lb  = 72;     // Federlaenge (zwischen den Einspannungen) = Schlitzlaenge
Bh  = 9;      // Federhoehe
tt  = 1.2;    // Federdicke (Biegung; duenner, weil Feder kuerzer)
sg  = 0.9;    // Schlitz unter der Feder (45 Grad, supportfrei)
sgap = 2.2;   // Weg bis Anschlag (Haken loest ab ~1.5)
tw  = 14;     // Breite Kopfstueck
pw  = 12;     // Haken-Pfostenbreite
pt  = 2.0;    // Pfostendicke
pcy = 0.35;   // Abstand Pfosten <-> Deckelwand innen
ph  = 7.5;    // Pfostenhoehe ueber Rand
he  = 1.2;    // Hakeneingriff in die Deckelwand
hz  = 2.8;    // Hoehe Hakenunterkante ueber Rand
pocket_d = 1.6; // Tasche in der Deckelwand (Restwand = t - pocket_d)

/* [Spiel] */
lcl = 0.15;   // seitliches Spiel Zentrierleisten <-> Deckelwand (vorher 0.3)
vcl = 0.2;    // Hub-Spiel Haken <-> Tasche (vorher 0.3)

/* [Deko] */
deco = true;  // Hunde-Praegung auf dem Deckel (dog.svg)
dog_w = 70;   // Breite des Hundes
deco_depth = 0.6;

/* [Ansicht] */
// 180 = druckfertig offen, 0 = zu (zum Pruefen)
lid_angle = 180;
part = "all"; // all | base | lid

$fn = 48;
eps = 0.01;
y0 = D + g;   // Scharnierachse (Y)
H  = Hb;      // Trennfuge (Oberkante Unterteil)
zh = (Hb + Hl)/2; // Scharnierachse (Z): mittig, damit offen beide Haelften auf dem Bett liegen
cx = W/2;     // Verschluss mittig vorne

// ---------------------------------------------------------------------
module rrect(w, d, r) {
    translate([r, r]) offset(r = r) square([w - 2*r, d - 2*r]);
}
module shell(z0, h) {   // gerundeter Quader, Hohlraum macht der Aufrufer
    translate([0, 0, z0]) linear_extrude(h) rrect(W, D, R);
}
module inner(z0, h) {
    translate([t, t, z0]) linear_extrude(h) rrect(W - 2*t, D - 2*t, R - t);
}
// Polygon in der YZ-Ebene, entlang X extrudiert
module yz(x0, len, pts) {
    translate([x0, 0, 0]) rotate([90, 0, 90]) linear_extrude(len) polygon(pts);
}

// --------------------------- Scharnier -------------------------------
function seg_x(i) = (W - Lh)/2 + i * ((Lh - (nk-1)*ag)/nk + ag);
seg_l = (Lh - (nk-1)*ag)/nk;

module knuckle_profile_base() {   // YZ-Profil, an Unterteil-Rueckwand
    hull() {
        translate([y0, zh]) circle(r = kr);
        translate([D - 0.6, zh - kr - 2*g - 2]) square([0.6, kr + 2*g - 0.5]);
    }
}
ztop_l = H + 2 + kr + 2*g;        // Oberkante Deckel-Scharnierarm (geschlossen)
module knuckle_profile_lid() {    // Arm haengt hinter der Unterteil-Rueckwand bis zur Achse (zh < H)
    hull() {                      // Steg hinter der Rueckwand (Abstand kc), oben steiler als 45 Grad
        translate([y0, zh]) circle(r = kr);
        translate([D + kc, zh]) square([0.6, ztop_l - zh]);
    }
    hull() {                      // Anbindung in die Deckel-Rueckwand (nur oberhalb der Fuge)
        translate([D - 0.6, H + 2.5]) square([0.6, ztop_l - H - 2.5]);
        translate([D + kc, H + 0.6]) square([0.6, ztop_l - H - 0.6]);
    }
}
module cone_x(r1, len, dir) {     // Kegel entlang X, Spitze in Richtung dir
    rotate([0, dir > 0 ? 90 : -90, 0]) cylinder(r1 = r1, r2 = r1 - len, h = len);
}
module hinge(which) {             // which = 0 Unterteil, 1 Deckel
    for (i = [0 : nk - 1]) if (i % 2 == which) {
        x = seg_x(i);
        difference() {
            translate([x, 0, 0]) rotate([90, 0, 90]) linear_extrude(seg_l)
                if (which == 0) knuckle_profile_base(); else knuckle_profile_lid();
            if (which == 1) {     // Kegelbuchsen auf beiden Seiten
                translate([x - eps, y0, zh])          cone_x(pr - ag + pcl, pr - ag + pcl - 0.4, +1);
                translate([x + seg_l + eps, y0, zh])  cone_x(pr - ag + pcl, pr - ag + pcl - 0.4, -1);
            }
        }
        if (which == 0) {         // Kegelzapfen zu den Nachbarn
            if (i > 0)      translate([x + eps, y0, zh])         cone_x(pr, pr - 0.6, -1);
            if (i < nk - 1) translate([x + seg_l - eps, y0, zh]) cone_x(pr, pr - 0.6, +1);
        }
    }
}

// --------------------------- Verschluss ------------------------------
py = t + pcy;             // Pfosten-Aussenseite (Y)
zb = H - 0.3 - Bh;        // Federunterkante (innen)
module latch_cuts() {
    // 45-Grad-Schlitz durch die Wand (aussen hoeher als innen):
    // Feder-Unterseite = 45-Grad-Ueberhang, Feder bewegt sich nach innen davon weg
    yz(cx - Lb/2, Lb, [[-1, zb + t + 1], [t + 1, zb - 1], [t + 1, zb - 1 - sg], [-1, zb + t + 1 - sg]]);
    // Feder innen auf tt verduennen
    translate([cx - Lb/2, tt, zb - 1 - sg]) cube([Lb, t, Bh + 5]);
    // Federoberkante 0.3 unter Rand (Deckel liegt nicht drauf)
    translate([cx - Lb/2, -1, H - 0.3]) cube([Lb, t + 2, 2]);
}
module latch_add() {
    ztop = H - 0.3;
    // Kopf: verbindet Feder mit Pfosten, unten 45-Grad (supportfrei)
    yz(cx - tw/2, tw, [[tt - eps, ztop], [py + pt, ztop], [py + pt, ztop - 3],
                       [tt - eps, ztop - 3 - (py + pt - tt)]]);
    // Pfosten
    translate([cx - pw/2, py, ztop - eps]) cube([pw, pt, ph + 0.3]);
    // Haken mit Rampe (Unterkante flach = haelt, oben schraeg = klickt beim Zudruecken)
    yz(cx - pw/2, pw, [[py + eps, H + hz], [t - he, H + hz], [t - he, H + hz + 0.6],
                       [py + eps, H + hz + 0.6 + (py - t + he) * 1.7]]);
    // Knopf-Pad aussen
    // nur auf der Federflaeche (aussen von zb + t bis H - 0.3), NICHT ueber den Schlitz
    translate([cx, eps, (zb + t + H - 0.3)/2]) rotate([90, 0, 0])
        linear_extrude(0.8) offset(r = 1.5) square([16 - 3, 4.4 - 3], center = true);
    // Anschlaege hinter der Feder (gegen Ueberdruecken): L-Winkel an der unteren Wand
    for (s = [-1, 1]) translate([cx + s*13 - 3, 0, 0]) {
        yz(0, 6, [[t - eps, zb - 2.5], [tt + sgap + 1.5, zb - 2.5],
                  [tt + sgap + 1.5, zb - 5], [t - eps, zb - 5 - (tt + sgap + 1.5 - t)]]);
        translate([0, tt + sgap, zb - 2.5 - eps]) cube([6, 1.5, Bh - 1]);
    }
}

// ------------------------- Zentrier-Leisten --------------------------
module lips() {
    for (s = [0, 1]) translate([s ? W : 0, 0, 0]) mirror([s, 0, 0])
        translate([0, t + 12, 0]) rotate([90, 0, 0]) mirror([0, 0, 1])
        linear_extrude(D - 2*t - 27) polygon([
            [t - eps, H - 7], [t - eps, H - 0.5], [t + lcl, H - 0.5],
            [t + lcl, H + 2.2], [t + 1.0, H + 2.2], [t + 1.7, H + 1.5],
            [t + 1.7, H - 5.3]]);
}

// ------------------------------ Teile --------------------------------
module base() {
    difference() {
        shell(0, Hb);
        inner(fl, H);
        latch_cuts();
    }
    latch_add();
    lips();
    hinge(0);
}

module lid_closed() {   // Deckel in geschlossener Lage (z = H .. H+Hl)
    difference() {
        shell(H, Hl);
        inner(H - 1, Hl + 1 - fl);
        // Tasche fuer den Haken
        translate([cx - pw/2 - 0.8, t - pocket_d, H + hz - vcl])
            cube([pw + 1.6, pocket_d + 0.1, 5]);
        // Fase innen an der Unterkante (weicherer Klick)
        yz(cx - pw/2 - 0.8, pw + 1.6, [[t + 0.1, H - eps], [t - 0.9, H - eps], [t + 0.1, H + 1]]);
        if (deco) translate([0, 0, H + Hl - deco_depth]) linear_extrude(1) dog_2d();
    }
    hinge(1);
}

module dog_2d() {   // Hund (Font Awesome "dog", CC BY 4.0), mittig auf dem Deckel
    // SVG viewBox 576x512 px -> OpenSCAD importiert in mm (25.4/96)
    k = 25.4/96;
    translate([cx, D/2]) resize([dog_w, 0], auto = true)
        translate([-288*k, -256*k]) import("dog.svg");
}

module lid_pose(a) {    // a = 0 zu, 180 offen (Druckposition)
    translate([0, y0, zh]) rotate([-a, 0, 0]) translate([0, -y0, -zh]) children();
}

if (part == "all" || part == "base") color("#e8e8e8") base();
if (part == "all" || part == "lid")  color("#7fd37f") lid_pose(lid_angle) lid_closed();
