// Krabička pro kulatý displej GC9A01 1,28" nebo GC9B72 2,1" + ESP32-C3 / ESP32-S3 Super Mini
// Stojí na stole pod monitorem, displej je nakloněný dozadu (parametr tilt).
//
// Díly: shell (tělo), bezel (čelní deska s oknem, na ni se přišroubuje displej),
// clamp (příložka, tiskne displej k čelní desce, 2 kusy), base (dno s lůžkem desky),
// rods (tlačítko BOOT – kolík, tři délky).
// STL a náhledy: ./build.sh (volání openscad s -D part=... board=... display=...)
//
// Souřadnice: x = šířka, y = hloubka (0 = spodní hrana čela, roste dozadu), z = výška.
// Rozměry desek a displeje viz README.md v této složce (se zdroji).

/* [Volby] */
board = "C3";        // [C3, S3]
part = "assembly";   // [assembly, section, shell, bezel, clamp, base, rods]
tilt = 25;           // náklon displeje dozadu od svislice ve stupních [5:1:40]
extra_height = 0;    // přidá výšku nad displej (mm); výška se jinak spočítá sama
width_override = 0;  // vnější šířka, 0 = spočítá se podle displeje
depth_override = 0;  // vnější hloubka (půdorys), 0 = spočítá se
wall = 2;            // tloušťka stěn
fit = 0.2;           // vůle mezi díly (čelní deska v rámečku)

/* [Displej] */
display = "GC9A01_128"; // [GC9A01_128, GC9B72_21]
tab_up = true;       // výstupek s kolíky nahoru (víc místa pro dupont kabely za displejem)
win_chamfer = 1.2;   // zkosení okna zepředu
bezel_t = 2.5;       // tloušťka čelní desky
clamp_gap = 2.5;     // mezera mezi zadní stranou DPS displeje a příložkou (součástky, konektor FPC)
clamp_squeeze = 0.3; // o kolik příložka tlačí na displej
disp_t_override = 0; // změřená tloušťka modulu (sklo + DPS), 0 = podle tabulky

/* [Deska] */
pcb_t = 1.0;         // tloušťka DPS desky
rib_h = 3;           // výška podpěry pod deskou (místo pro cín a dráty zespodu)
base_t = 2;          // tloušťka dna
usb_hole_w = 12.5;   // otvor pro USB-C konektor kabelu (koncovka kabelu)
usb_hole_h = 7.5;
btn_h = 1.5;         // výška hmatníku tlačítka nad horní stranou DPS
rod_head_gap = 0.7;  // o kolik vyčnívá hlavička kolíku BOOT nad víko v klidu
boot_side = -1;      // na které straně USB-C je BOOT (-1 vlevo, 1 vpravo při pohledu shora, USB vzadu)

/* [Šrouby] */
screw_hole = 1.7;    // pro samořezný šroub M2
screw_clear = 2.4;

/* [Hidden] */
section_x = 0;
$fn = 64;
t = tilt;
eps = 0.01;

// Rozměry desek: [délka, šířka, výška USB-C konektoru, šířka USB-C,
//                 tlačítko: vzdálenost středu od okraje s USB, vzdálenost od osy desky]
// Délky/šířky: espboards.dev (C3 22,52 × 18, S3 23,5 × 18), TH3D datasheet C3 (22,52 × 18).
// Polohu tlačítek žádný zdroj v číslech neuvádí – je odhadnutá (vedle USB-C), ověř posuvkou.
function board_dims(b) = b == "S3"
    ? [23.5, 18, 3.3, 9.0, 2.6, 6.6]
    : [22.52, 18, 3.3, 9.0, 2.6, 6.6];
B = board_dims(board);
b_len = B[0]; b_w = B[1]; usb_h = B[2]; usb_w = B[3]; btn_from_usb = B[4]; btn_off = B[5];

// Displeje: [průměr kulaté DPS, délka DPS s výstupkem, tloušťka modulu, průměr skla (LCM),
//            aktivní plocha, okno v čelní desce, šířka výstupku s kolíky]
// GC9A01 1,28": DPS 38 × 45,5 × 4,5 mm, aktivní Ø 32,4 (datasheet 1,28" TFT na cdn.shopify.com,
//   protosupplies.com). Šířka výstupku není nikde uvedená, 18 mm je odhad (jen pro náhled a výřez kroužku).
// GC9B72 2,1": výkres TZT: DPS 59,24 × 67,47, LCM Ø 55,92, AA Ø 52,92, celkem 3,51 mm,
//   výstupek 30 mm, 10 kolíků 2,54 mm.
function disp_dims(d) = d == "GC9B72_21"
    ? [59.24, 67.47, 3.51, 55.92, 52.92, 53.6, 30]
    : [38, 45.5, 4.5, 35.6, 32.4, 33, 18];
DD = disp_dims(display);
disp_d = DD[0]; disp_len = DD[1]; disp_glass = DD[3]; win_d = DD[5]; tab_w = DD[6];
disp_t = disp_t_override > 0 ? disp_t_override : DD[2];

// ---------- odvozené rozměry ----------
ring_w = 1.2;
R = disp_d / 2;
r_ring = R + 0.3;                                   // vnitřní poloměr vymezovacího kroužku
tab_len = disp_len - R;                             // od středu displeje po konec výstupku
tab_dir = tab_up ? 1 : -1;
v_c = tab_up ? 1.5 + r_ring + ring_w : 2.5 + tab_len;  // střed displeje od spodní hrany čelní desky
bezel_len = tab_up ? v_c + tab_len + 2.5 : v_c + r_ring + ring_w + 2.5;
r_boss = r_ring + ring_w + 2.6;                     // šroubky příložek na úhlopříčkách (45°)
s_boss = r_boss * sin(45);
boss_h = disp_t + clamp_gap;
// spodní lem čela: aspoň 5 mm a tak, aby dolní příložka nenarazila do dna
w_clamp = bezel_t + boss_h + 2.5;
u0 = max(5, (base_t + 0.8 + w_clamp * sin(t)) / cos(t) - (v_c - s_boss - 3.5) - fit);
face_len = u0 + bezel_len + wall + 1.5 + extra_height;
H = face_len * cos(t);                              // celková výška
y_top = face_len * sin(t);                          // kde začíná rovné víko
width = width_override > 0 ? width_override : max(50, ceil(2 * (r_ring + ring_w) + 2 * wall + 2 * fit + 3));
depth = depth_override > 0 ? depth_override : max(60, ceil(y_top + 32));
bezel_w = width - 2 * wall;
pad_x = 0.6 * sqrt(R * R - s_boss * s_boss);        // kde příložka tlačí na DPS
skip = asin(min(1, (tab_w / 2 + 1) / R)) + 5;       // kroužek vynechaný u výstupku

pcb_z = base_t + rib_h;                             // spodek DPS desky
pcb_top = pcb_z + pcb_t;
usb_edge_y = depth - wall - 0.3;                    // hrana desky s USB-C (u zadní stěny)
usb_cz = pcb_top + usb_h / 2;
btn_top = pcb_top + btn_h;
boot_x = boot_side * btn_off;
rst_x = -boot_x;
btn_y = usb_edge_y - btn_from_usb;
tube_bot = max(btn_top + 2, pcb_top + usb_h + 0.5);
rod_len = H - btn_top + rod_head_gap;

post_x = width / 2 - wall - 3;
post_pos = [[post_x, 0.45 * depth], [-post_x, 0.45 * depth],
            [post_x, depth - wall - 3], [-post_x, depth - wall - 3]];
post_h = 8;

echo(str("Krabička ", display, " + ", board, ": výška ", H, " mm, půdorys ", width, " × ", depth, " mm, náklon ", t, "°"));
echo(str("Kolík BOOT: délka dříku ", rod_len, " mm (náhradní ±0,5 mm)"));

// lokální souřadnice čela: x, u (nahoru po čele od spodní hrany), w (ven z čela, ke čtenáři)
module face() {
    multmatrix([[1, 0, 0, 0],
                [0, sin(t), -cos(t), 0],
                [0, cos(t),  sin(t), 0],
                [0, 0, 0, 1]]) children();
}

// ---------- tělo ----------
module profile(ext = 0) {
    // ext > 0 prodlouží čelo pod podlahu (pro vnitřní dutinu s otevřeným dnem)
    polygon([[-ext * tan(t), -ext], [depth, -ext], [depth, H], [y_top, H]]);
}
module in_x(w) { rotate([90, 0, 90]) translate([0, 0, -w/2]) linear_extrude(w) children(); }

module outer_solid() { in_x(width) profile(); }

module shell() {
    difference() {
        union() {
            difference() {
                outer_solid();
                in_x(width - 2 * wall) offset(delta = -wall) profile(50);
                // rámeček pro čelní desku (otevřený do stran až ke stěnám)
                face() translate([-bezel_w/2, u0, -bezel_t]) cube([bezel_w, bezel_len + 0.01, bezel_t + 1]);
            }
            // horní doraz čelní desky
            intersection() {
                outer_solid();
                face() translate([-bezel_w/2, u0 + bezel_len - 1.5, -bezel_t - 3]) cube([bezel_w, 30, 3]);
            }
            // sloupky pro šrouby dna (se zkosením, aby se tiskly bez podpor dnem vzhůru)
            for (p = post_pos) post(p);
            // vodítko kolíku BOOT a otvor na reset (kancelářská sponka)
            tube(boot_x, 6.6);
            tube(rst_x, 4.6);
        }
        // otvory
        for (p = post_pos) translate([p[0], p[1], base_t - eps]) cylinder(d = screw_hole, h = post_h - 1);
        translate([boot_x, btn_y, tube_bot - 1]) cylinder(d = 3.5, h = H);
        translate([rst_x, btn_y, tube_bot - 1]) cylinder(d = 1.8, h = H);
        // USB-C
        translate([0, depth + 1, usb_cz]) rotate([90, 0, 0])
            linear_extrude(wall + 3) offset(r = 2) square([usb_hole_w - 4, usb_hole_h - 4], center = true);
        // dno: všechno pod z = 0 pryč
        translate([-width, -50, -50]) cube([2 * width, depth + 100, 50]);
    }
}

module post(p) {
    sx = p[0] > 0 ? 1 : -1;
    x_in = width/2 - wall;
    hull() {
        translate([sx * x_in - (sx > 0 ? 6 : 0), p[1] - 3, base_t]) cube([6, 6, post_h]);
        translate([sx * x_in - (sx > 0 ? 0.5 : 0), p[1] - 3, base_t + post_h + 7]) cube([0.5, 6, 0.5]);
    }
}

module tube(x, d) {
    translate([x, btn_y, tube_bot]) cylinder(d = d, h = H - tube_bot);
}

// ---------- čelní deska (tiskne se čelem dolů) ----------
module bezel() {
    bw = bezel_w - 2 * fit;
    bl = bezel_len - 2 * fit;
    vc = v_c - fit;
    difference() {
        union() {
            translate([-bw/2, 0, 0]) cube([bw, bl, bezel_t]);
            // vymezovací kroužek (u výstupku s kolíky vynechaný)
            translate([0, vc, bezel_t]) rotate([0, 0, 90 * tab_dir + skip])
                rotate_extrude(angle = 360 - 2 * skip) translate([r_ring, 0]) square([ring_w, min(disp_t, 3)]);
            for (a = [45, 135, 225, 315]) translate([r_boss * cos(a), vc + r_boss * sin(a), bezel_t])
                cylinder(d = 5, h = boss_h);
        }
        translate([0, vc, -eps]) cylinder(d1 = win_d + 2 * win_chamfer, d2 = win_d, h = win_chamfer + eps);
        translate([0, vc, -1]) cylinder(d = win_d, h = bezel_t + 2);
        for (a = [45, 135, 225, 315]) translate([r_boss * cos(a), vc + r_boss * sin(a), bezel_t + 0.6])
            cylinder(d = screw_hole, h = boss_h);
    }
}

// ---------- příložka displeje (2 kusy: nad a pod středem) ----------
module clamp() {
    pad = clamp_gap + clamp_squeeze;
    difference() {
        union() {
            translate([-(s_boss + 3), -3.5, 0]) cube([2 * (s_boss + 3), 7, 2.5]);
            for (sx = [-1, 1]) translate([sx * pad_x - 2, -3.5, -pad]) cube([4, 7, pad + eps]);
        }
        for (sx = [-1, 1]) translate([sx * s_boss, 0, -5]) cylinder(d = screw_clear, h = 10);
    }
}

// ---------- dno s lůžkem desky ----------
module base() {
    y0 = 3.6;
    y1 = depth - wall - 0.2;
    bx = width/2 - wall - 0.2;
    by0 = usb_edge_y - b_len;
    difference() {
        union() {
            translate([-bx, y0, 0]) cube([2 * bx, y1 - y0, base_t]);
            // podpěra pod deskou mezi řadami vývodů
            translate([-3, by0, base_t - eps]) cube([6, b_len, rib_h + eps]);
            // zarážka na straně antény
            translate([-5, by0 - 0.3 - 2, base_t - eps]) cube([10, 2, rib_h + pcb_t + 1.5]);
            // boční vodítka u zarážky (mimo řady vývodů, jen u konce desky)
            for (sx = [-1, 1]) translate([sx * (b_w/2 + 0.3) + (sx > 0 ? 0 : -1.2), by0 - 2.3, base_t - eps])
                cube([1.2, 4, rib_h + pcb_t + 1]);
        }
        for (p = post_pos) {
            translate([p[0], p[1], -1]) cylinder(d = screw_clear, h = 10);
            translate([p[0], p[1], -eps]) cylinder(d1 = 4.4, d2 = screw_clear, h = 1);
        }
    }
}

// ---------- kolík BOOT (3 délky) ----------
module rod(len, fn = 32) {
    cylinder(d = 6, h = 1.6, $fn = fn);
    cylinder(d = 2.9, h = 1.6 + len, $fn = fn);
}
module rods() {
    // tisknou se naležato, osmiboké, dřík i hlavička leží plochou stranou na podložce
    k = cos(22.5);
    for (i = [0:2]) translate([0, i * 9, 0]) {
        translate([0, 0, 3 * k]) rotate([0, 90, 0]) rotate([0, 0, 22.5]) cylinder(d = 6, h = 1.6, $fn = 8);
        translate([0, 0, 1.45 * k]) rotate([0, 90, 0]) rotate([0, 0, 22.5])
            cylinder(d = 2.9, h = 1.6 + rod_len - 0.5 + i * 0.5, $fn = 8);
    }
}

// ---------- jednoduché modely pro náhled ----------
module display_model() {
    // DPS + sklo, v lokálních souřadnicích čelní desky (z roste dozadu)
    color("#1d5fa8") translate([0, 0, disp_t - 1]) hull() {
        cylinder(d = disp_d, h = 1);
        translate([-tab_w/2, tab_dir > 0 ? tab_len - 2 : -tab_len, 0]) cube([tab_w, 2, 1]);
    }
    color("#111") cylinder(d = disp_glass, h = disp_t - 1);
    color("#3a3") translate([-tab_w/2 + 2, tab_dir > 0 ? tab_len - 3 : -tab_len + 0.5, disp_t])
        cube([tab_w - 4, 2.5, 8]);
}
module board_model() {
    by0 = usb_edge_y - b_len;
    color("#2b2b2b") translate([-b_w/2, by0, pcb_z]) cube([b_w, b_len, pcb_t]);
    color("silver") translate([-usb_w/2, usb_edge_y - 7.3, pcb_top]) cube([usb_w, 7.5, usb_h]);
    color("#ddd") for (x = [boot_x, rst_x]) translate([x - 1.5, btn_y - 2, pcb_top]) cube([3, 4, btn_h]);
    color("#c9a227") translate([-4, by0 + 6, pcb_top]) cube([8, 8, 0.9]);
}

module assembly() {
    color("#d9d4c7") shell();
    face() translate([0, u0 + fit, 0]) rotate([0, 180, 0]) {
        color("#333") bezel();
        translate([0, v_c - fit, bezel_t]) display_model();
        for (sy = [-1, 1]) color("#777") translate([0, v_c - fit + sy * s_boss, bezel_t + boss_h]) clamp();
    }
    color("#bbb") base();
    board_model();
    color("#c33") translate([boot_x, btn_y, btn_top + rod_len + 1.6]) rotate([180, 0, 0]) rod(rod_len);
}

if (part == "assembly") assembly();
else if (part == "section") intersection() {           // náhled řezu (polovina)
    assembly();
    translate([-200, -100, -10]) cube([200 + section_x, 300, 300]);
}
else if (part == "shell") rotate([180, 0, 0]) translate([0, 0, -H]) shell();   // tisk víkem dolů
else if (part == "bezel") bezel();                                             // čelem dolů
else if (part == "clamp") translate([0, 0, 2.5]) rotate([180, 0, 0]) clamp();    // plochou stranou dolů
else if (part == "base") base();
else if (part == "rods") rods();
