// Stojánek pro kulatý displej GC9A01 1,28" nebo GC9B72 2,1" + ESP32-C3 / ESP32-S3 Super Mini
// Kulatý rámeček s displejem sedí na hranatém podstavci s deskou. Hlava je nakloněná dozadu (tilt).
// Bez šroubků: zadní víčko displeje a zadní stěna podstavce se zacvaknou.
//
// Díly: front (rámeček + podstavec v jednom kuse), disc (zadní víčko displeje),
//       back (zadní stěna podstavce s otvorem pro USB-C), rods (tlačítka BOOT a RESET).
// STL a náhledy: ./build.sh
//
// Souřadnice "hlavy": x = šířka, y = hloubka (0 = čelo, roste dozadu), z = nahoru, bez náklonu.
// Svět: hlava nakloněná dozadu o tilt, z = 0 je stůl. Rozměry a zdroje viz README.md.

/* [Volby] */
board = "C3";        // [C3, S3]
display = "GC9A01_128"; // [GC9A01_128, GC9B72_21]
part = "assembly";   // [assembly, section, front, disc, back, rods]
tilt = 15;           // náklon hlavy dozadu od svislice ve stupních [0:1:30]
wall = 2;            // tloušťka stěn
fit = 0.2;           // vůle mezi díly
box_depth = 38;      // hloubka podstavce (pod hlavou je deska + drátky)
box_r = 4;           // zaoblení horních hran podstavce
label = true;        // vyrýt BOOT / RST na podstavec

/* [Displej] */
win_chamfer = 1.2;   // zkosení okna zepředu
clamp_gap = 2.5;     // místo za DPS displeje (součástky, konektor FPC)
clamp_squeeze = 0.3; // o kolik víčko tlačí na displej
disp_t_override = 0; // změřená tloušťka modulu (sklo + DPS), 0 = podle tabulky
snap = 0.4;          // výstupek víčka, který zacvakne do drážky v rámečku

/* [Deska a tlačítka] */
pcb_t = 1.0;         // tloušťka DPS desky
rib_h = 3;           // výška podpěry pod deskou (místo pro cín a drátky zespodu)
floor_t = 2;         // tloušťka dna
usb_hole_w = 12.5;   // otvor pro koncovku kabelu USB-C
usb_hole_h = 7.5;
btn_h = 1.5;         // výška hmatníku tlačítka nad DPS
boot_side = -1;      // na které straně USB-C je BOOT (-1 vlevo, 1 vpravo při pohledu zepředu, USB vzadu)
rod_d = 5;           // průměr tlačítka (kolíku)
rod_head_gap = 0.7;  // o kolik kolík vyčnívá nad podstavec

/* [Zadní stěna – západky] */
clip_len = 9;        // délka ramínka
clip_t = 1.6;
clip_w = 7;
clip_bump = 0.7;

/* [Hidden] */
section_x = 0;
$fn = 96;
t = tilt;
eps = 0.01;

// Desky: [délka, šířka, výška USB-C, šířka USB-C, tlačítko: od hrany s USB, od osy]
// Délky/šířky: espboards.dev (C3 22,52 × 18, S3 23,5 × 18), TH3D datasheet C3.
// Poloha tlačítek není v žádném zdroji v číslech – odhad (po stranách USB-C), ověř posuvkou.
function board_dims(b) = b == "S3"
    ? [23.5, 18, 3.3, 9.0, 2.6, 6.6]
    : [22.52, 18, 3.3, 9.0, 2.6, 6.6];
B = board_dims(board);
b_len = B[0]; b_w = B[1]; usb_h = B[2]; usb_w = B[3]; btn_from_usb = B[4]; btn_off = B[5];

// Displeje: [průměr kulaté DPS, délka DPS s výstupkem, tloušťka, průměr skla, aktivní plocha, okno, šířka výstupku]
// GC9A01 1,28": 38 × 45,5 × 4,5 mm, aktivní Ø 32,4 (datasheet 1,28" TFT, protosupplies.com);
//   šířka výstupku 18 mm je odhad. GC9B72 2,1": výkres TZT 59,24 × 67,47, LCM Ø 55,92,
//   AA Ø 52,92, tl. 3,51, výstupek 30 mm.
function disp_dims(d) = d == "GC9B72_21"
    ? [59.24, 67.47, 3.51, 55.92, 52.92, 53.6, 30]
    : [38, 45.5, 4.5, 35.6, 32.4, 33, 18];
DD = disp_dims(display);
disp_d = DD[0]; disp_len = DD[1]; disp_glass = DD[3]; win_d = DD[5]; tab_w = DD[6];
disp_t = disp_t_override > 0 ? disp_t_override : DD[2];

// ---------- odvozené rozměry (souřadnice hlavy) ----------
R = disp_d / 2;
r_in = R + 0.3;                         // kapsa pro displej
R_out = r_in + wall;                    // vnější poloměr rámečku
lip = wall;                             // přední lem s oknem
tab_len = disp_len - R;                 // od středu displeje dolů po konec výstupku
disc_t = 2;
ring_d = lip + disp_t + clamp_gap + disc_t;   // hloubka rámečku
bw = max(32, ceil(tab_w + 2 * wall + 4));     // šířka podstavce
cav_x = bw / 2 - wall;
Db = box_depth;

// převod hlava -> svět (náklon dozadu) a zpět
function w2h(p) = [p[0], p[1] * cos(t) - p[2] * sin(t), p[1] * sin(t) + p[2] * cos(t)];
function h2w(p) = [p[0], p[1] * cos(t) + p[2] * sin(t), -p[1] * sin(t) + p[2] * cos(t)];
module tilted() multmatrix([[1, 0, 0, 0], [0, cos(t), sin(t), 0], [0, -sin(t), cos(t), 0], [0, 0, 0, 1]]) children();
module untilt() multmatrix([[1, 0, 0, 0], [0, cos(t), -sin(t), 0], [0, sin(t), cos(t), 0], [0, 0, 0, 1]]) children();

// deska (svět): leží na dně, USB-C ke stěně vzadu
pcb_z = floor_t + rib_h;
pcb_top = pcb_z + pcb_t;
// vnitřní plocha zadní stěny (hlava y = Db - wall - fit) ve výšce z
function back_y(z) = (Db - wall - fit + z * sin(t)) / cos(t);
usb_edge_y = back_y(pcb_z) - 0.3;
usb_cz = pcb_top + usb_h / 2;
btn_top = pcb_top + btn_h;
boot_x = boot_side * btn_off;
rst_x = -boot_x;
btn_y = usb_edge_y - btn_from_usb;

// výška podstavce: tlačítka potřebují nad USB-C nákružek a vodítko
collar_t = 1.2;
collar_bot = max(btn_top + 2, pcb_top + usb_h + 0.5);
guide_bot = collar_bot + collar_t + 1.5;          // 1,5 mm zdvih
guide_len = 3;
need_top = guide_bot + guide_len + wall;          // svět z vrchu nad tlačítkem
// a zadní stěna musí být vyšší než otvor pro USB-C
need_back = usb_cz + usb_hole_h / 2 + 1.5 + wall;
hb = ceil(max(need_top * cos(t) + (btn_y + rod_d) * sin(t), need_back * cos(t) + Db * sin(t)) * 2) / 2;
function top_z(y) = (hb - y * sin(t)) / cos(t);   // svět z horní plochy v místě y
rod_top = top_z(btn_y) + rod_head_gap;
rod_len = rod_top - btn_top;

// střed displeje: výstupek musí končit nad dnem
zc = max(hb + 2, (floor_t + 2 + (lip + disp_t) * sin(t)) / cos(t) + tab_len);
H = h2w([0, 0, zc + R_out])[2];

echo(str("Stojánek ", display, " + ", board, ": výška ", H, " mm, rámeček Ø ", 2 * R_out,
         " mm, podstavec ", bw, " × ", Db, " mm, náklon ", t, "°"));
echo(str("Tlačítka: kolík ", rod_len, " mm (náhradní ±0,5 mm)"));

// ---------- tvary v souřadnicích hlavy ----------
module ycyl(r, y0, y1, z = zc) translate([0, y0, z]) rotate([-90, 0, 0]) cylinder(r = r, h = y1 - y0);
module box_xz(hw, top, r, bot = -80) {
    // průřez podstavce (x-z) se zaoblenými horními rohy
    hull() {
        for (sx = [-1, 1]) translate([sx * (hw - r), top - r]) circle(r = r, $fn = 32);
        translate([-hw, bot]) square([2 * hw, 1]);
    }
}
module box_y(hw, top, r, y0, y1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) box_xz(hw, top, r);

module head_outer() {
    ycyl(R_out, 0, ring_d);
    box_y(bw / 2, hb, box_r, 0, Db);
}
module head_cavity() {
    // okno
    translate([0, -eps, zc]) rotate([-90, 0, 0]) cylinder(d1 = win_d + 2 * win_chamfer, d2 = win_d, h = win_chamfer + eps);
    ycyl(win_d / 2, -1, lip + 1);
    // kapsa displeje (otevřená dozadu)
    ycyl(r_in, lip, ring_d + 1);
    // drážka pro víčko
    ycyl(r_in + snap + 0.1, ring_d - disc_t / 2 - 0.5, ring_d - disc_t / 2 + 0.5);
    // dutina podstavce (otevřená dozadu)
    box_y(cav_x, hb - wall, max(0.5, box_r - wall), lip, Db + 1);
    // průchod výstupku displeje do podstavce
    translate([-(tab_w / 2 + 1), lip, -10]) cube([tab_w + 2, ring_d - lip + 1, zc + 10]);
    // zářez na páčení víčka nahoře
    translate([-3, ring_d - 1.2, zc + r_in - 1]) cube([6, 2, wall + 2]);
}

// ---------- přední díl ----------
module front() {
    difference() {
        union() {
            intersection() {
                tilted() difference() { head_outer(); head_cavity(); }
                translate([-100, -100, 0]) cube([200, 300, 200]);
            }
            // dno
            intersection() {
                tilted() translate([-cav_x, lip, -50]) cube([2 * cav_x, Db - wall - fit - lip, 100]);
                translate([-100, -100, 0]) cube([200, 300, floor_t]);
            }
            board_bed();
            // vodítka tlačítek pod vrchem podstavce
            // (se šikmou opěrou dopředu, aby se tiskla bez podpor čelem dolů)
            for (x = [boot_x, rst_x]) intersection() {
                hull() {
                    translate([x, btn_y, guide_bot]) cylinder(d = rod_d + 3.6, h = 30);
                    translate([x, btn_y - guide_len - 4, top_z(btn_y - guide_len - 4) - wall - 0.5])
                        cylinder(d = rod_d + 3.6, h = 30);
                }
                tilted() box_y(bw / 2, hb, box_r, 0, Db);
            }
            // dorazy zadní stěny
            tilted() for (sx = [-1, 1], zz = [z_lo + 2, hb - wall - 4])
                translate([sx > 0 ? cav_x - 1.2 : -cav_x, Db - wall - fit - 1.2, zz - 2]) cube([1.2, 1.2, 4]);
        }
        for (x = [boot_x, rst_x]) translate([x, btn_y, guide_bot - 1]) cylinder(d = rod_d + 0.6, h = 60);
        // okénka pro západky zadní stěny
        tilted() for (sx = [-1, 1]) clip_window(sx);
        if (label) for (l = [[boot_x, "BOOT"], [rst_x, "RST"]]) {
            hp = w2h([l[0], btn_y, top_z(btn_y)]);
            tilted() translate([l[0], hp[1] - rod_d / 2 - 4, hb - 0.6]) linear_extrude(1)
                text(l[1], size = 2.8, font = "DejaVu Sans:style=Bold", halign = "center", valign = "center");
        }
    }
}

module board_bed() {
    by0 = usb_edge_y - b_len;
    translate([-3, by0, floor_t - eps]) cube([6, b_len, rib_h + eps]);
    translate([-5, by0 - 0.3 - 2, floor_t - eps]) cube([10, 2, rib_h + pcb_t + 1.5]);
    for (sx = [-1, 1]) translate([sx * (b_w / 2 + 0.3) + (sx > 0 ? 0 : -1.2), by0 - 2.3, floor_t - eps])
        cube([1.2, 4, rib_h + pcb_t + 1]);
}

z_lo = (floor_t + 2 + Db * sin(t)) / cos(t);    // nejnižší z hlavy u zadní stěny nad dnem
clip_z = (z_lo + 2 + hb - wall - 4) / 2;
clip_y0 = Db - wall - fit - clip_len;          // konec ramínka (hlava y)
module clip_window(sx) {
    translate([sx > 0 ? bw / 2 - wall - 1 : -bw / 2 - 1, clip_y0 - 0.1, clip_z - clip_w / 2 - 0.3])
        cube([wall + 2, 2.0, clip_w + 0.6]);
}

// ---------- zadní víčko displeje (tiskne se vnější stranou dolů) ----------
module disc() {
    rd = r_in - fit;
    pad = clamp_gap + clamp_squeeze;
    difference() {
        union() {
            cylinder(r = rd, h = disc_t);
            // obvodový výstupek do drážky (zkosený, ať se dá zacvaknout)
            translate([0, 0, disc_t / 2 - 0.5]) cylinder(r1 = rd + snap, r2 = rd, h = 1);
            // přítlačné mezikruží k okraji DPS displeje
            difference() {
                cylinder(r = R - 1.5, h = disc_t + pad);
                translate([0, 0, -1]) cylinder(r = R - 4, h = disc_t + pad + 2);
            }
        }
        // spodek víčka nad průchodem do podstavce (výstupek s drátky)
        translate([-(tab_w / 2 + 1), -50 - (R - 6), -1]) cube([tab_w + 2, 50, 20]);
    }
}

// ---------- zadní stěna podstavce ----------
module back_head() {
    hw = cav_x - fit;
    translate([0, Db, 0]) rotate([90, 0, 0])
        linear_extrude(wall + fit) box_xz(hw, hb - wall - fit, max(0.5, box_r - wall - fit));
    // ramínka se zuby
    arm(hw);
    mirror([1, 0, 0]) arm(hw);
}
module arm(hw) {
    translate([0, 0, clip_z - clip_w / 2]) linear_extrude(clip_w)
        polygon([[hw - clip_t, clip_y0], [hw + clip_bump, clip_y0], [hw + clip_bump, clip_y0 + 0.5],
                 [hw, clip_y0 + 0.5 + clip_bump * 1.5], [hw, clip_y0 + clip_len + 0.5],
                 [hw - clip_t, clip_y0 + clip_len + 0.5]]);
}
module back() {
    difference() {
        intersection() {
            tilted() back_head();
            translate([-100, -100, fit]) cube([200, 300, 200]);
        }
        translate([0, Db + 20, usb_cz]) rotate([90, 0, 0])
            linear_extrude(40) offset(r = 2) square([usb_hole_w - 4, usb_hole_h - 4], center = true);
    }
}

// ---------- kolíky BOOT a RESET ----------
module rod(len, fn = 32) {
    cb = collar_bot - btn_top;
    cylinder(d = 3, h = cb + eps, $fn = fn);
    translate([0, 0, cb]) cylinder(d = rod_d + 2.5, h = collar_t, $fn = fn);
    translate([0, 0, cb + collar_t - eps]) cylinder(d = rod_d, h = len - cb - collar_t, $fn = fn);
}
module rods() {
    // naležato na seříznuté straně; 2 kusy od každé délky (−0,5 / 0 / +0,5 mm)
    for (i = [0:2], j = [0:1]) translate([0, (i * 2 + j) * 10, 1.2]) rotate([0, 90, 0])
        intersection() {
            rod(rod_len - 0.5 + i * 0.5);
            translate([-20 + 1.2, -20, -1]) cube([20, 40, 200]);
        }
}

// ---------- modely pro náhled ----------
module display_model() {   // souřadnice hlavy
    color("#1d5fa8") {
        ycyl(R, lip + disp_t - 1, lip + disp_t);
        translate([-tab_w / 2, lip + disp_t - 1, zc - tab_len]) cube([tab_w, 1, tab_len]);
    }
    color("#111") ycyl(disp_glass / 2, lip, lip + disp_t - 1);
}
module board_model() {
    by0 = usb_edge_y - b_len;
    color("#2b2b2b") translate([-b_w / 2, by0, pcb_z]) cube([b_w, b_len, pcb_t]);
    color("silver") translate([-usb_w / 2, usb_edge_y - 7.3, pcb_top]) cube([usb_w, 7.5, usb_h]);
    color("#ddd") for (x = [boot_x, rst_x]) translate([x - 1.5, btn_y - 2, pcb_top]) cube([3, 4, btn_h]);
}
module assembly() {
    color("#5b6470") front();
    color("#7a8390") tilted() translate([0, ring_d, zc]) rotate([90, 0, 0]) disc();
    color("#8a93a0") back();
    tilted() display_model();
    board_model();
    for (x = [boot_x, rst_x]) color("#777") translate([x, btn_y, btn_top]) rod(rod_len);
}

if (part == "assembly") assembly();
else if (part == "section") intersection() {
    assembly();
    translate([-200, -100, -10]) cube([200 + section_x, 300, 300]);
}
else if (part == "front") rotate([90, 0, 0]) untilt() front();                       // čelem dolů
else if (part == "disc") disc();                                                   // vnější stranou dolů
else if (part == "back") translate([0, 0, Db]) rotate([-90, 0, 0]) untilt() back(); // vnější stranou dolů
else if (part == "rods") rods();
