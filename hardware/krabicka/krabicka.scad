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
fit = 0.3;           // vůle mezi díly (PETG)
box_depth = 40;      // nejmenší hloubka podstavce (prohloubí se, když je potřeba místo na piny)
pin_room = 10;       // volné místo za DPS výstupku displeje na piny / připájené drátky
pin_zone = 5;        // řada pinů je do 5 mm od konce výstupku
box_r = 3;           // zaoblení horních hran podstavce
label = true;        // vyrýt BOOT / RST na podstavec

/* [Displej] */
win_chamfer = 1.2;   // zkosení okna zepředu
clamp_gap = 2.5;     // místo za DPS displeje (součástky, konektor FPC)
clamp_squeeze = 0.2; // o kolik víčko tlačí na displej
disp_t_override = 0; // změřená tloušťka modulu (sklo + DPS), 0 = podle tabulky
snap = 0.6;          // výstupek víčka, který zacvakne do drážky v rámečku
snap_beam_t = 1.2;   // pružné oblouky na okraji víčka, na kterých jsou výstupky
snap_slot = 0.8;     // prořez za pružným obloukem

/* [Deska] */
rib_h = 1.5;         // výška podpěry pod deskou (cín zespodu)
board_gap = 0.5;     // vůle mezi deskou ESP a zarážkami kolem ní
floor_t = 1.6;       // tloušťka dna
usb_hole_w = 9.6;    // otvor pro koncovku kabelu USB-C (kovová část 8,4 × 2,6 mm + vůle)
usb_hole_h = 4.2;
usb_hole_r = 1.8;    // zaoblení rohů otvoru
usb_plug_w = 12.4;   // kapsa zvenku pro plastovou koncovku kabelu (bez ní se konektor nezasune celý)
usb_plug_h = 6.6;
usb_plug_r = 3;
usb_plug_wall = 0.8; // zbytek stěny v kapse kolem otvoru

/* [Tlačítka v krytu] */
key_d = 5;           // průměr důlku pro prst na konci jazýčku
key_gap = 0.3;       // mezera mezi kolíčkem jazýčku a tlačítkem na desce
peg_d = 3.6;         // průměr kolíčku, který tlačí na tlačítko desky
tongue_len = 14;     // délka pružného jazýčku (vede zepředu dozadu, ohyb je vpředu)
tongue_max_w = 7;    // největší šířka jazýčku
tongue_t = 1.4;      // tloušťka jazýčku
slot = 1.0;          // šířka prořezu kolem jazýčku
lid_gap = 0.8;       // mezera mezi přední hranou víka a zadní stranou rámečku
usb_press_gap = 0;   // mezera mezi přítlakem v krytu a pláštěm USB-C (záporná = přitlačí víc)

/* [Kryt – západky] */
clip_t = 1.6;         // tloušťka pružné západky (visí z víka dolů)
clip_w = 6;           // šířka západky (ve směru zasouvání)
clip_bump = 0.6;      // o kolik zub západky zapadne do okénka v boku
clip_h = 2.5;         // výška zubu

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
back_lip = 1.2;      // rámeček přesahuje za víčko, aby okraj za drážkou byl silný (0,5 + 1,2 mm)
disc_y = lip + disp_t + clamp_gap + disc_t;   // vnější plocha víčka displeje
ring_d = disc_y + back_lip;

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
hb = ceil((max(usb_cz + 7.5 / 2 + 1, pcb_top + usb_h + 1) + wall) * 2) / 2;
plate_top = hb - wall;

// střed displeje: výstupek musí končit nad dnem
zc = max((hb + 1) / cos(t), (floor_t + 2 + (lip + disp_t) * sin(t)) / cos(t) + tab_len);
H = h2w([0, 0, zc + R_out])[2];

// hloubka podstavce: za výstupkem displeje musí zůstat pin_room mm na piny / připájené drátky
// až k zarážce před deskou ESP (zarážka je board_gap + 2 mm před DPS), jinak se podstavec prohloubí
tab_back_y = h2w([0, lip + disp_t, zc - tab_len + pin_zone])[1];
Db = max(box_depth, ceil(tab_back_y + pin_room + board_gap + 2 + b_len + usb_over + 0.3 + fit + wall));
back_in = Db - wall - fit;                 // vnitřní plocha zadní stěny
usb_edge_y = back_in - 0.2;               // čelo konektoru USB-C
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
    ycyl(r_in + snap + 0.1, disc_y - disc_t / 2 - 0.5, disc_y - disc_t / 2 + 0.5);
    // zářez na páčení víčka nahoře
    translate([-3, disc_y - 1.2, zc + r_in - 1]) cube([6, back_lip + 2.2, wall + 2]);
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
                translate([sx > 0 ? cav_x - 1.2 : -cav_x, back_in - 1.25, floor_t - eps]) cube([1.2, 1.2, clip_zb - floor_t - 0.5]);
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
lid_front_y = (ring_d + lid_gap + (hb - wall) * sin(t)) / cos(t);

// pružný jazýček nad každým tlačítkem: vede zepředu (ohyb) dozadu (volný konec nad tlačítkem)
function tongue_w(p) = min(tongue_max_w, 2 * abs(p[0]) - slot);
function tongue_x0(p) = p[0] - tongue_w(p) / 2;
function tongue_y1(p) = p[1] + peg_d / 2 + 1.2;      // volný konec
function tongue_y0(p) = p[1] - tongue_len;           // ohyb
module tongue_cut(p) {
    x0 = tongue_x0(p); w = tongue_w(p); y0 = tongue_y0(p); y1 = tongue_y1(p);
    translate([0, 0, hb - wall - 1]) linear_extrude(wall + 2) difference() {
        translate([x0 - slot, y0]) square([w + 2 * slot, y1 - y0 + slot]);
        translate([x0, y0 - 1]) square([w, y1 - y0 + 1]);
    }
    // ztenčení zespodu na tongue_t
    translate([x0, y0, hb - wall - 1]) cube([w, y1 - y0, 1 + wall - tongue_t]);
    // důlek pro prst
    dd = 0.5; rr = (key_d * key_d / 4 + dd * dd) / (2 * dd);
    translate([p[0], p[1], hb + rr - dd]) sphere(r = rr, $fn = 64);
}

module board_bed() {
    by0 = pcb_edge_y - b_len;
    translate([-3, by0, floor_t - eps]) cube([6, b_len, rib_h + eps]);
    translate([-5, by0 - board_gap - 2, floor_t - eps]) cube([10, 2, rib_h + pcb_t + 1.5]);
    for (sx = [-1, 1]) translate([sx * (b_w / 2 + board_gap) + (sx > 0 ? 0 : -1.2), by0 - board_gap - 2, floor_t - eps])
        cube([1.2, 4, rib_h + pcb_t + 1]);
    // zarážky za zadní hranou DPS (vedle konektoru USB-C), deska nemůže dozadu
    for (sx = [-1, 1]) let(xa = usb_x + sx * (usb_w / 2 + 0.8), xb = sx * (b_w / 2 - 0.8))
        translate([min(xa, xb), pcb_edge_y + board_gap, floor_t - eps]) cube([abs(xb - xa), back_in - 0.1 - pcb_edge_y - board_gap, rib_h + pcb_t + 0.8]);
}

// západky krytu: pružné jazýčky visí z víka dolů uvnitř bočních lišt, zub zapadne do okénka v boku
clip_x = cav_x - 1 - 0.4 - clip_t;    // vnitřní plocha západky (vnější je těsně uvnitř lišty)
clip_zb = floor_t + rib_h + 1;        // spodek zubu
clip_y0 = back_in - 4 - clip_w;            // západky vedle desky ESP, kousek před zadní stěnou
module clip_window(sx) {
    translate([sx > 0 ? cav_x - 1 : -bw / 2 - 1, clip_y0 - 0.3, clip_zb - clip_bump - 0.6])
        cube([wall + 2, clip_w + 0.6, clip_h + 2 * clip_bump + 1.1]);
}

// ---------- zadní víčko displeje (tiskne se vnější stranou dolů) ----------
module disc() {
    rd = r_in - fit;
    pad = clamp_gap + clamp_squeeze;
    r_s = rd - snap_beam_t;                     // vnitřní hrana pružného oblouku
    beams = [45, 135, 205, 335];                 // středy oblouků (nahoře zářez na páčení, dole sukně)
    span = 56;                                   // úhel oblouku
    module sector(a, w, r = R + 5) rotate(a - w / 2) rotate_extrude(angle = w) translate([0, -1]) square([r, disc_t + 2]);
    difference() {
        union() {
            cylinder(r = rd, h = disc_t);
            // sukně dolů do průchodu krkem až k víku podstavce: zakryje škvíru pod víčkem
            // a víčko nejde pootočit (vybrání FPC je vždy nahoře)
            rotate([-90, 0, 0]) translate([0, -disc_y, -zc]) untilt() disc_skirt();
            // zuby na pružných obloucích (plochou stranou ven, náběh směrem k displeji)
            intersection() {
                translate([0, 0, disc_t / 2 - 0.5]) cylinder(r1 = rd + snap, r2 = rd, h = 1);
                union() for (a = beams) sector(a, span - 16);
            }
            // mezikruží, které tlačí na okraj DPS displeje
            difference() {
                cylinder(r = r_s - snap_slot - 0.3, h = disc_t + pad);
                translate([0, 0, -1]) cylinder(r = r_s - snap_slot - 2.6, h = disc_t + pad + 2);
                // vybrání pro konektor FPC u horního okraje DPS displeje (naproti výstupku)
                if (fpc_notch > 0) translate([-fpc_notch / 2, 0, disc_t]) cube([fpc_notch, R, pad + 1]);
            }
        }
        // prořezy za oblouky: okraj víčka pruží dovnitř a zuby zacvaknou do drážky v rámečku
        for (a = beams) intersection() {
            translate([0, 0, -1]) difference() { cylinder(r = r_s, h = disc_t + 2); cylinder(r = r_s - snap_slot, h = disc_t + 2); }
            sector(a, span);
        }
    }
}

// sukně víčka (svět): v šířce průchodu, od víka podstavce nahoru po kruh víčka, tloušťka víčka
module disc_skirt() intersection() {
    tilted() translate([-(tab_w / 2 + 1 - fit), disc_y - disc_t, 0]) cube([tab_w + 2 - 2 * fit, disc_t, zc]);
    translate([-50, -50, hb]) cube([100, 200, 200]);
}

// ---------- kryt podstavce: víko s tlačítky + zadní stěna (svět) ----------
module cover() {
    hw = cav_x - fit;
    // kolíčky jazýčků (kryt se tiskne víkem dolů, kolíčky rostou svisle nahoru);
    // přidávají se až po prořezech, aby je ztenčení jazýčku neodřízlo
    for (p = btns) {
        zt = hb - tongue_t;
        translate([p[0], p[1], btn_top + key_gap]) cylinder(d = peg_d, h = zt - btn_top - key_gap + 0.2);
        rd_ = min(peg_d + 2, tongue_w(p) - 0.4);
        translate([p[0], p[1], zt - 1.2]) cylinder(d1 = peg_d, d2 = rd_, h = 1.4);
    }
    difference() {
        union() {
            // víko
            intersection() {
                translate([-hw, -20, hb - wall]) cube([2 * hw, Db + 20, wall]);
                behind(ring_d + lid_gap);
            }
            // v průchodu krkem víko pokračuje až k sukni víčka displeje (jinak tam zůstala škvíra s drátky)
            intersection() {
                translate([-(tab_w / 2 + 1 - fit), -20, hb - wall]) cube([tab_w + 2 - 2 * fit, Db + 20, wall]);
                behind(disc_y + fit);
            }
            // zadní stěna
            translate([0, Db, 0]) rotate([90, 0, 0]) linear_extrude(wall + fit)
                translate([-hw, fit]) square([2 * hw, hb - fit]);
            clip(); mirror([1, 0, 0]) clip();
            // výstupky do důlků v bocích
            for (sx = [-1, 1]) translate([sx * hw, lid_front_y + 3, hb - wall / 2]) sphere(r = 0.5, $fn = 16);
            // přítlak na plášť konektoru USB-C: drží desku dole a na místě (bez pásky)
            usb_press();
        }
        for (p = btns) tongue_cut(p);
        translate([usb_x, Db + 1, usb_cz]) rotate([90, 0, 0])
            linear_extrude(wall + fit + 2) offset(r = usb_hole_r) square([usb_hole_w - 2 * usb_hole_r, usb_hole_h - 2 * usb_hole_r], center = true);
        // kapsa pro plastovou koncovku: konektor kabelu dojede až na doraz
        translate([usb_x, Db + 1, usb_cz]) rotate([90, 0, 0])
            linear_extrude(1 + wall + fit - usb_plug_wall) offset(r = usb_plug_r) square([usb_plug_w - 2 * usb_plug_r, usb_plug_h - 2 * usb_plug_r], center = true);
        // popisky na jazýčcích (podél jazýčku, v půlce mezi ohybem a důlkem)
        if (label) for (i = [0, 1]) let(p = btns[i])
            translate([p[0], (tongue_y0(p) + p[1] - key_d / 2) / 2, hb - 0.4])
                linear_extrude(1) rotate(90) text(btn_names[i], size = min(2.6, tongue_w(p) - 2.4),
                    font = "DejaVu Sans:style=Bold", halign = "center", valign = "center");
    }
}
module usb_press() {
    z0 = pcb_top + usb_h + usb_press_gap;
    y0 = usb_edge_y - 5.5; y1 = usb_edge_y - 1;
    translate([usb_x, 0, 0]) rotate([90, 0, 90]) linear_extrude(usb_w - 2, center = true)
        polygon([[y0, hb - wall + eps], [y0, z0], [y1 - 1, z0], [y1, z0 + 1], [y1, hb - wall + eps]]);
}
// pravá západka (levá je zrcadlo). Kryt se nasazuje shora (kolíčky by vodorovně narazily do USB-C),
// zub má proto náběh zespodu; nahoře je zkosený na 45° kvůli tisku víkem dolů a jde i vypáčit.
module clip() {
    xo = cav_x + clip_bump;              // vrchol zubu
    lead = xo - (cav_x - 0.3);
    zb = clip_zb;
    translate([clip_x, clip_y0, zb - lead]) cube([clip_t, clip_w, hb - wall - zb + lead + eps]);
    translate([0, clip_y0, 0]) rotate([90, 0, 0]) mirror([0, 0, 1]) linear_extrude(clip_w)
        polygon([[clip_x + eps, zb - lead], [cav_x - 0.3, zb - lead], [xo, zb], [xo, zb + clip_h],
                 [clip_x + eps, zb + clip_h + xo - clip_x]]);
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
    color("#7a8390") tilted() translate([0, disc_y, zc]) rotate([90, 0, 0]) disc();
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
else if (part == "cover") translate([0, 0, hb]) rotate([180, 0, 0]) cover();     // víkem dolů, bez podpor
