// Stojánek pro kulatý displej GC9A01 1,28" nebo GC9B72 2,1" + ESP32-C3 / ESP32-S3 Super Mini
// Kulatý rámeček s displejem (nakloněný dozadu o tilt) sedí na nízkém hranatém podstavci s deskou.
// Bez šroubků: zadní víčko displeje a zadní stěna podstavce se zacvaknou.
// Tlačítka BOOT a RESET jsou pružné jazýčky ve vrchu podstavce s vystouplým hmatníkem.
//
// Díly: front (rámeček + podstavec v jednom kuse), disc (zadní víčko displeje),
//       cover (kryt podstavce: víko s tlačítky + zadní stěna s otvorem pro USB-C).
// STL a náhledy: ./build.sh
//
// Svět: x = šířka, y = hloubka (0 = spodní hrana čela, roste dozadu), z = výška, z = 0 je stůl.
// "Hlava" = rámeček displeje ve vlastních souřadnicích (bez náklonu), převod tilted()/untilt().
// Rozměry a zdroje viz README.md.

/* [Volby] */
board = "C3";        // [C3, S3]
display = "GC9A01_128"; // [GC9A01_128, GC9B72_21]
part = "assembly";   // [assembly, section, front, disc, cover]
tilt = 15;           // náklon displeje dozadu od svislice ve stupních [0:1:30]
wall = 2;            // tloušťka stěn
fit = 0.2;           // vůle mezi díly
box_depth = 40;      // nejmenší hloubka podstavce (prohloubí se, když je potřeba místo na piny)
pin_room = 10;       // volné místo za DPS výstupku displeje na piny / připájené drátky
pin_zone = 5;        // řada pinů je do 5 mm od konce výstupku
box_r = 3;           // zaoblení horních hran podstavce
label = true;        // vyrýt BOOT / RST na podstavec

/* [Displej] */
win_chamfer = 1.2;   // zkosení okna zepředu
clamp_gap = 2.5;     // místo za DPS displeje (součástky, konektor FPC)
clamp_squeeze = 0.3; // o kolik víčko tlačí na displej
disp_t_override = 0; // změřená tloušťka modulu (sklo + DPS), 0 = podle tabulky
snap = 0.4;          // výstupek víčka, který zacvakne do drážky v rámečku

/* [Deska] */
rib_h = 1.5;         // výška podpěry pod deskou (cín zespodu)
floor_t = 1.6;       // tloušťka dna
usb_hole_w = 12.5;   // otvor pro koncovku kabelu USB-C
usb_hole_h = 7.5;

/* [Tlačítka v krytu] */
key_d = 5;           // průměr vystouplého hmatníku nahoře
key_h = 1.5;         // o kolik hmatník vystupuje
key_gap = 0.4;       // mezera mezi kolíčkem jazýčku a tlačítkem na desce
tongue_w = 8;        // šířka pružného jazýčku (jazýček pruží od boku podstavce ke středu)
tongue_t = 1.2;      // tloušťka jazýčku
slot = 0.6;          // šířka prořezu kolem jazýčku
usb_press_gap = 0;   // mezera mezi přítlakem v krytu a pláštěm USB-C (záporná = přitlačí víc)

/* [Kryt – západky] */
clip_len = 9;
clip_t = 1.6;
clip_w = 6;
clip_bump = 0.7;

/* [Hidden] */
section_x = 0;
$fn = 96;
t = tilt;
eps = 0.01;

// Desky – změřeno posuvkou (Pavel, 2026-12-06), deska součástkami nahoru, USB-C od sebe:
// [L délka DPS, W šířka DPS, E tloušťka DPS, U1 přesah USB-C přes hranu DPS, U2 šířka USB-C,
//  U3 levý bok DPS -> osa USB-C, G výška USB-C nad DPS,
//  levé tlačítko [A od hrany DPS u USB-C, B od levého boku], pravé [C, D od pravého boku] (ke středu hmatníku),
//  F vršek hmatníku nad DPS, K průměr hmatníku, BOOT vlevo (true) / vpravo (false)]
// Kótovací list: viz README (Z čeho jsou rozměry).
function board_dims(b) = b == "S3"
    ? [23.60, 18.05, 1.09, 1.76, 8.86, 8.94, 3.06, [8.68, 5.05], [8.68, 5.05], 1.44, 1.34, true]
    : [22.70, 17.80, 0.90, 1.63, 8.86, 8.94, 3.06, [9.19, 5.72], [9.19, 5.72], 2.07, 1.64, true];
B = board_dims(board);
b_len = B[0]; b_w = B[1]; pcb_t = B[2]; usb_over = B[3]; usb_w = B[4]; usb_x = B[5] - B[1] / 2; usb_h = B[6];
btn_l = B[7]; btn_r = B[8]; btn_h = B[9]; btn_k = B[10]; boot_left = B[11];

// Displeje: [průměr kulaté DPS, délka DPS s výstupkem, tloušťka, průměr skla, aktivní plocha, okno, šířka výstupku]
// GC9A01 1,28": 38 × 45,5 × 4,5 mm, aktivní Ø 32,4 (datasheet 1,28" TFT, protosupplies.com);
//   šířka výstupku 18 mm je odhad. GC9B72 2,1": změřeno posuvkou (Pavel, 2026-12-15)
//   59,37 × 67,42, výstupek 30,5 mm (výkres TZT 59,24 × 67,47, 30); LCM Ø 55,92, AA Ø 52,92,
//   tl. 3,51 podle výkresu.
function disp_dims(d) = d == "GC9B72_21"
    ? [59.37, 67.42, 3.51, 55.92, 52.92, 53.6, 30.5]
    : [38, 45.5, 4.5, 35.6, 32.4, 33, 18];
DD = disp_dims(display);
disp_d = DD[0]; disp_len = DD[1]; disp_glass = DD[3]; win_d = DD[5]; tab_w = DD[6];
// GC9B72 2,1": na zadní straně DPS je u okraje naproti výstupku konektor FPC (asi 10 mm široký, až k hraně),
// mezikruží víčka v tom místě vynechá
fpc_notch = display == "GC9B72_21" ? 16 : 0;
disp_t = disp_t_override > 0 ? disp_t_override : DD[2];

// ---------- rámeček (souřadnice hlavy) ----------
R = disp_d / 2;
r_in = R + 0.3;
R_out = r_in + wall;
lip = wall;
tab_len = disp_len - R;
disc_t = 2;
ring_d = lip + disp_t + clamp_gap + disc_t;

module tilted() multmatrix([[1, 0, 0, 0], [0, cos(t), sin(t), 0], [0, -sin(t), cos(t), 0], [0, 0, 0, 1]]) children();
module untilt() multmatrix([[1, 0, 0, 0], [0, cos(t), -sin(t), 0], [0, sin(t), cos(t), 0], [0, 0, 0, 1]]) children();
function h2w(p) = [p[0], p[1] * cos(t) + p[2] * sin(t), -p[1] * sin(t) + p[2] * cos(t)];

// ---------- podstavec (svět) ----------
bw = max(36, ceil(tab_w + 2 * wall + 4));
cav_x = bw / 2 - wall;
pcb_z = floor_t + rib_h;
pcb_top = pcb_z + pcb_t;
usb_cz = pcb_top + usb_h / 2;
btn_top = pcb_top + btn_h;
// výška podstavce: víko nad konektorem USB-C a nad otvorem pro kabel
hb = ceil((max(usb_cz + usb_hole_h / 2 + 1, pcb_top + usb_h + 1) + wall) * 2) / 2;
plate_top = hb - wall;

// střed displeje: výstupek musí končit nad dnem
zc = max((hb + 1) / cos(t), (floor_t + 2 + (lip + disp_t) * sin(t)) / cos(t) + tab_len);
H = h2w([0, 0, zc + R_out])[2];

// hloubka podstavce: za výstupkem displeje musí zůstat pin_room mm na piny / připájené drátky
// až k zarážce před deskou ESP (zarážka je 2,3 mm před DPS), jinak se podstavec prohloubí
tab_back_y = h2w([0, lip + disp_t, zc - tab_len + pin_zone])[1];
Db = max(box_depth, ceil(tab_back_y + pin_room + 2.3 + b_len + usb_over + 0.3 + fit + wall));
back_in = Db - wall - fit;                 // vnitřní plocha zadní stěny
usb_edge_y = back_in - 0.3;               // čelo konektoru USB-C
pcb_edge_y = usb_edge_y - usb_over;       // hrana DPS u USB-C
// tlačítka: [x, y] středu hmatníku, levé = -x při pohledu zepředu
btns = [[-(b_w / 2 - btn_l[1]), pcb_edge_y - btn_l[0]], [b_w / 2 - btn_r[1], pcb_edge_y - btn_r[0]]];
btn_names = boot_left ? ["BOOT", "RST"] : ["RST", "BOOT"];

echo(str("Stojánek ", display, " + ", board, ": výška ", H, " mm, rámeček Ø ", 2 * R_out,
         " mm, podstavec ", bw, " × ", Db, " × ", hb, " mm, náklon ", t, "°"));

module ycyl(r, y0, y1, z = zc) translate([0, y0, z]) rotate([-90, 0, 0]) cylinder(r = r, h = y1 - y0);
module box_xz(hw, top, r, bot = -1) {
    hull() {
        for (sx = [-1, 1]) translate([sx * (hw - r), top - r]) circle(r = r, $fn = 32);
        translate([-hw, bot]) square([2 * hw, 1]);
    }
}
// průřez x-z protažený po y (svět)
module box_y(hw, top, r, y0, y1, bot = -1) translate([0, y1, 0]) rotate([90, 0, 0]) linear_extrude(y1 - y0) box_xz(hw, top, r, bot);
// poloprostor za čelní rovinou (hlava y >= y0)
module behind(y0) tilted() translate([-100, y0, -100]) cube([200, 300, 300]);

module ring_outer() tilted() ycyl(R_out, 0, ring_d);
module ring_cavity() tilted() {
    translate([0, -eps, zc]) rotate([-90, 0, 0]) cylinder(d1 = win_d + 2 * win_chamfer, d2 = win_d, h = win_chamfer + eps);
    ycyl(win_d / 2, -1, lip + 1);
    ycyl(r_in, lip, ring_d + 1);
    ycyl(r_in + snap + 0.1, ring_d - disc_t / 2 - 0.5, ring_d - disc_t / 2 + 0.5);
    // zářez na páčení víčka nahoře
    translate([-3, ring_d - 1.2, zc + r_in - 1]) cube([6, 2, wall + 2]);
}
// krk mezi rámečkem a podstavcem: plná výplň v šířce podstavce od podstavce až po střed rámečku,
// aby rámeček neseděl na podstavci jen tenkými klíny (vnitřek pak vyřízne ring_cavity a průchod)
module neck() intersection() {
    tilted() translate([-bw / 2, 0, -50]) cube([bw, ring_d, zc + 50]);
    translate([-bw / 2, -100, 0]) cube([bw, 300, 300]);
}
module box_outer() intersection() { box_y(bw / 2, hb, box_r, -20, Db, 0); behind(0); }
module box_cavity() intersection() { box_y(cav_x, hb - wall, max(0.5, box_r - wall), -20, Db + 1, -1); behind(lip); }

// ---------- přední díl ----------
module front() {
    difference() {
        union() {
            difference() {
                union() { ring_outer(); box_outer(); neck(); }
                ring_cavity();
                box_cavity();
                // průchod výstupku displeje krkem do podstavce, vzadu otevřený: displej se zasouvá zezadu
                // a výstupek s piny/drátky projede dozadu volně; po stranách zůstanou plné stěny krku
                tilted() translate([-(tab_w / 2 + 1), lip, -10]) cube([tab_w + 2, ring_d + 1 - lip, zc + 10]);
                translate([-100, -100, -100]) cube([200, 300, 100]);   // pod stolem
            }
            // dno
            intersection() { box_cavity(); translate([-100, -100, 0]) cube([200, back_in + 100, floor_t]); }
            board_bed();
            // dorazy zadní stěny krytu
            for (sx = [-1, 1])
                translate([sx > 0 ? cav_x - 1.2 : -cav_x, back_in - 1.25, floor_t - eps]) cube([1.2, 1.2, clip_z - clip_w / 2 - floor_t - 0.3]);
            // lišty, na kterých leží víko
            intersection() {
                for (sx = [-1, 1]) translate([sx > 0 ? cav_x - 1 : -cav_x, -20, hb - wall - 1]) cube([1, back_in - 0.1 + 20, 1]);
                behind(ring_d + 3);
            }
        }
        // otevřený vrch za rámečkem (zavře ho kryt); tudy se vkládá displej a deska
        intersection() {
            translate([-cav_x, -20, hb - wall - eps]) cube([2 * cav_x, Db + 30, wall + 1]);
            behind(ring_d);
        }
        // ostré horní rohy v místě zadní stěny krytu
        translate([-cav_x, back_in - 0.1, hb - wall - 1.2]) cube([2 * cav_x, Db - back_in + 1, wall + 2]);
        for (sx = [-1, 1]) clip_window(sx);
        // důlky pro výstupky víka
        for (sx = [-1, 1]) translate([sx * cav_x, lid_front_y + 3, hb - wall / 2]) sphere(r = 0.7, $fn = 16);
    }
}

// přední hrana víka (svět y) – rovina zadní strany rámečku ve výšce spodku víka
lid_front_y = (ring_d + fit + (hb - wall) * sin(t)) / cos(t);

// prořez kolem jazýčku a jeho ztenčení: jazýček vede od boku víka (ohyb) ke středu (volný konec)
function tongue_free(p) = sign(p[0]) * max(slot / 2, abs(p[0]) - key_d / 2 - 0.6);
module tongue_cut(p) {
    s_ = sign(p[0]);
    xf = tongue_free(p);                  // volný konec
    xh = s_ * (cav_x - fit - 1.5);         // ohyb (u boku nechá okraj 1,5 mm)
    x0 = min(xf, xh); x1 = max(xf, xh);
    y0 = p[1] - tongue_w / 2; y1 = p[1] + tongue_w / 2;
    translate([0, 0, hb - wall - 1]) linear_extrude(wall + 2) difference() {
        translate([s_ > 0 ? x0 - slot : x0, y0 - slot]) square([x1 - x0 + slot, y1 - y0 + 2 * slot]);
        translate([x0 - (s_ > 0 ? 0 : 1), y0]) square([x1 - x0 + 1, y1 - y0]);
    }
    translate([x0, y0, hb - wall - 1]) cube([x1 - x0, y1 - y0, 1 + wall - tongue_t]);
}

module board_bed() {
    by0 = pcb_edge_y - b_len;
    translate([-3, by0, floor_t - eps]) cube([6, b_len, rib_h + eps]);
    translate([-5, by0 - 0.3 - 2, floor_t - eps]) cube([10, 2, rib_h + pcb_t + 1.5]);
    for (sx = [-1, 1]) translate([sx * (b_w / 2 + 0.3) + (sx > 0 ? 0 : -1.2), by0 - 2.3, floor_t - eps])
        cube([1.2, 4, rib_h + pcb_t + 1]);
    // zarážky za zadní hranou DPS (vedle konektoru USB-C), deska nemůže dozadu
    for (sx = [-1, 1]) let(xa = usb_x + sx * (usb_w / 2 + 0.6), xb = sx * (b_w / 2 - 0.8))
        translate([min(xa, xb), pcb_edge_y + 0.2, floor_t - eps]) cube([abs(xb - xa), back_in - 0.1 - pcb_edge_y - 0.2, rib_h + pcb_t + 0.8]);
}

clip_z = (floor_t + plate_top) / 2;
clip_y0 = back_in - clip_len;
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
            translate([0, 0, disc_t / 2 - 0.5]) cylinder(r1 = rd + snap, r2 = rd, h = 1);
            difference() {
                cylinder(r = R - 1.5, h = disc_t + pad);
                translate([0, 0, -1]) cylinder(r = R - 4, h = disc_t + pad + 2);
                // vybrání pro konektor FPC u horního okraje DPS displeje (naproti výstupku)
                if (fpc_notch > 0) translate([-fpc_notch / 2, 0, disc_t]) cube([fpc_notch, R, pad + 1]);
            }
        }
    }
}

// ---------- kryt podstavce: víko s tlačítky + zadní stěna (svět) ----------
module cover() {
    hw = cav_x - fit;
    difference() {
        union() {
            // víko
            intersection() {
                translate([-hw, -20, hb - wall]) cube([2 * hw, Db + 20, wall]);
                behind(ring_d + fit);
            }
            // zadní stěna
            translate([0, Db, 0]) rotate([90, 0, 0]) linear_extrude(wall + fit)
                translate([-hw, fit]) square([2 * hw, hb - fit]);
            arm(hw);
            mirror([1, 0, 0]) arm(hw);
            // výstupky do důlků v bocích
            for (sx = [-1, 1]) translate([sx * hw, lid_front_y + 3, hb - wall / 2]) sphere(r = 0.5, $fn = 16);
            // kolíčky jazýčků a vystouplé hmatníky
            for (p = btns) {
                translate([p[0], p[1], btn_top + key_gap]) cylinder(d = 3, h = hb - tongue_t - btn_top - key_gap + eps);
                translate([p[0], p[1], hb - eps]) cylinder(d1 = key_d, d2 = key_d - 1, h = key_h + eps);
            }
            // přítlak na plášť konektoru USB-C: drží desku dole a na místě (bez pásky)
            usb_press();
        }
        for (p = btns) tongue_cut(p);
        translate([usb_x, Db + 1, usb_cz]) rotate([90, 0, 0])
            linear_extrude(wall + fit + 2) offset(r = 2) square([usb_hole_w - 4, usb_hole_h - 4], center = true);
        if (label) for (i = [0, 1])
            translate([(i == 0 ? -1 : 1) * max(abs(btns[i][0]), 5.5), btns[i][1] - tongue_w / 2 - slot - 3, hb - 0.6])
                linear_extrude(1) text(btn_names[i], size = 2.6, font = "DejaVu Sans:style=Bold", halign = "center", valign = "center");
    }
}
module usb_press() {
    z0 = pcb_top + usb_h + usb_press_gap;
    y0 = usb_edge_y - 5.5; y1 = usb_edge_y - 1;
    translate([usb_x, 0, 0]) rotate([90, 0, 90]) linear_extrude(usb_w - 2, center = true)
        polygon([[y0, hb - wall + eps], [y0, z0], [y1 - 1, z0], [y1, z0 + 1], [y1, hb - wall + eps]]);
}
module arm(hw) {
    translate([0, 0, clip_z - clip_w / 2]) linear_extrude(clip_w)
        polygon([[hw - clip_t, clip_y0], [hw + clip_bump, clip_y0], [hw + clip_bump, clip_y0 + 0.5],
                 [hw, clip_y0 + 0.5 + clip_bump * 1.5], [hw, back_in + 0.5],
                 [hw - clip_t, back_in + 0.5]]);
}

// ---------- modely pro náhled ----------
module display_model() {   // souřadnice hlavy
    color("#1d5fa8") {
        ycyl(R, lip + disp_t - 1, lip + disp_t);
        translate([-tab_w / 2, lip + disp_t - 1, zc - tab_len]) cube([tab_w, 1, tab_len]);
    }
    // lišta s piny 2,54 mm (plast 2,5 + piny 6 mm dozadu) u konce výstupku
    pins_w = min(tab_w - 2, (display == "GC9B72_21" ? 10 : 8) * 2.54);
    color("#222") translate([-pins_w / 2, lip + disp_t, zc - tab_len + 1]) cube([pins_w, 2.5, 2.54]);
    color("gold") for (i = [0 : (display == "GC9B72_21" ? 9 : 7)])
        translate([-pins_w / 2 + 1.27 + i * 2.54 - 0.32, lip + disp_t, zc - tab_len + 1 + 1.27 - 0.32]) cube([0.64, 8.5, 0.64]);
    color("#111") ycyl(disp_glass / 2, lip, lip + disp_t - 1);
}
module board_model() {
    by0 = pcb_edge_y - b_len;
    color("#2b2b2b") translate([-b_w / 2, by0, pcb_z]) cube([b_w, b_len, pcb_t]);
    color("silver") translate([usb_x - usb_w / 2, usb_edge_y - 7.3, pcb_top]) cube([usb_w, 7.3, usb_h]);
    color("#ddd") for (p = btns) translate([p[0], p[1], pcb_top]) cylinder(d = btn_k, h = btn_h);
}
module assembly() {
    color("#5b6470") front();
    color("#7a8390") tilted() translate([0, ring_d, zc]) rotate([90, 0, 0]) disc();
    color("#8a93a0") cover();
    tilted() display_model();
    board_model();
}

if (part == "assembly") assembly();
else if (part == "section") intersection() {
    assembly();
    translate([-200, -100, -10]) cube([200 + section_x, 300, 300]);
}
else if (part == "front") rotate([90, 0, 0]) untilt() front();                     // čelem dolů
else if (part == "disc") disc();                                                 // vnější stranou dolů
else if (part == "cover") translate([0, 0, Db]) rotate([-90, 0, 0]) cover();     // zadní stěnou dolů
