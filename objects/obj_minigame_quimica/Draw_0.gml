var _s = esc;
var _w = room_width;
var _h = room_height;
draw_set_alpha(1);

// ---------- parede de azulejos
draw_rectangle_color(0, 0, _w, bench_y, make_color_rgb(208, 232, 234), make_color_rgb(208, 232, 234), make_color_rgb(164, 200, 210), make_color_rgb(164, 200, 210), false);
draw_set_alpha(0.18);
draw_set_color(make_color_rgb(86, 126, 142));
for (var _gx = 0; _gx < _w; _gx += 30 * _s) draw_line(_gx, 0, _gx, bench_y);
for (var _gy = 0; _gy < bench_y; _gy += 30 * _s) draw_line(0, _gy, _w, _gy);
draw_set_alpha(1);

// pôster da tabela periódica
tabela_periodica_desenhar(_w * 0.05, _h * 0.08, _s);

// placa de segurança: óculos de proteção
var _px = _w * 0.15;
var _py = _h * 0.44;
draw_set_color(make_color_rgb(40, 40, 46));
draw_roundrect_ext(_px - 19 * _s, _py - 19 * _s, _px + 19 * _s, _py + 19 * _s, 5 * _s, 5 * _s, false);
draw_set_color(make_color_rgb(250, 200, 40));
draw_roundrect_ext(_px - 17 * _s, _py - 17 * _s, _px + 17 * _s, _py + 17 * _s, 4 * _s, 4 * _s, false);
draw_set_color(make_color_rgb(40, 40, 46));
draw_circle(_px - 6.5 * _s, _py, 6 * _s, false);
draw_circle(_px + 6.5 * _s, _py, 6 * _s, false);
draw_set_color(make_color_rgb(190, 230, 250));
draw_circle(_px - 6.5 * _s, _py, 4.2 * _s, false);
draw_circle(_px + 6.5 * _s, _py, 4.2 * _s, false);
draw_set_color(make_color_rgb(40, 40, 46));
draw_line_width(_px - 1 * _s, _py, _px + 1 * _s, _py, 2 * _s);
draw_line_width(_px - 12.5 * _s, _py, _px - 15 * _s, _py - 1 * _s, 1.6 * _s);
draw_line_width(_px + 12.5 * _s, _py, _px + 15 * _s, _py - 1 * _s, 1.6 * _s);

// prateleira com vidraria
var _sh = _h * 0.31;
draw_set_color(make_color_rgb(140, 98, 60));
draw_rectangle(_w * 0.29, _sh, _w * 0.78, _sh + 5 * _s, false);
draw_set_color(make_color_rgb(98, 66, 38));
draw_rectangle(_w * 0.29, _sh + 5 * _s, _w * 0.78, _sh + 7 * _s, false);
erlenmeyer_desenhar(_w * 0.32, _sh, _s, make_color_rgb(90, 200, 120), 0.55);
erlenmeyer_desenhar(_w * 0.385, _sh, _s * 0.85, make_color_rgb(70, 150, 230), 0.5);
erlenmeyer_desenhar(_w * 0.62, _sh, _s * 0.9, make_color_rgb(200, 90, 200), 0.6);
erlenmeyer_desenhar(_w * 0.685, _sh, _s, make_color_rgb(250, 170, 50), 0.45);
var _tcor = [make_color_rgb(230, 80, 80), make_color_rgb(90, 200, 120), make_color_rgb(70, 150, 230)];
for (var i = 0; i < 3; i++) tubo_ensaio_desenhar(_w * 0.735 + i * 9 * _s, _sh, _s, _tcor[i], 0.55 + i * 0.1);

// ---------- bancada
draw_rectangle_color(0, bench_y, _w, front_y, make_color_rgb(198, 206, 216), make_color_rgb(198, 206, 216), make_color_rgb(150, 160, 174), make_color_rgb(150, 160, 174), false);
draw_set_color(make_color_rgb(238, 242, 248));
draw_line_width(0, bench_y, _w, bench_y, 2 * _s);
draw_rectangle_color(0, front_y, _w, _h, make_color_rgb(104, 72, 48), make_color_rgb(104, 72, 48), make_color_rgb(62, 40, 26), make_color_rgb(62, 40, 26), false);
draw_set_color(make_color_rgb(40, 26, 16));
draw_line_width(0, front_y, _w, front_y, 2 * _s);
for (var _dx = _w * 0.25; _dx < _w; _dx += _w * 0.25) draw_line_width(_dx, front_y, _dx, _h, 2 * _s);

// ---------- régua de altura e linha da meta
var _ry0 = boca_y;
var _ry1 = boca_y - h_max;
draw_set_alpha(0.75);
draw_set_color(make_color_rgb(30, 40, 56));
draw_roundrect_ext(rx - 6 * _s, _ry1 - 6 * _s, rx + 6 * _s, _ry0 + 6 * _s, 5 * _s, 5 * _s, false);
draw_set_alpha(1);
if (medida > 0.01) {
    var _fy = _ry0 - (medida / M_MAX) * h_max;
    draw_rectangle_color(rx - 3 * _s, _fy, rx + 3 * _s, _ry0, make_color_rgb(160, 240, 255), make_color_rgb(160, 240, 255), make_color_rgb(40, 150, 220), make_color_rgb(40, 150, 220), false);
}
draw_set_color(make_color_rgb(220, 232, 244));
for (var _m = 0; _m <= M_MAX * 2; _m++) {
    var _ty = _ry0 - (_m / (M_MAX * 2)) * h_max;
    var _lg = (_m mod 2 == 0) ? 8 * _s : 5 * _s;
    draw_line_width(rx - 6 * _s - _lg, _ty, rx - 6 * _s, _ty, max(1, _s * 0.8));
}
var _ymeta = _ry0 - meta * h_max;
draw_set_color(make_color_rgb(235, 60, 60));
for (var _dd = _w * 0.30; _dd < rx - 8 * _s; _dd += 14 * _s) draw_line_width(_dd, _ymeta, _dd + 7 * _s, _ymeta, max(1, _s));
draw_triangle(rx + 7 * _s, _ymeta, rx + 15 * _s, _ymeta - 4 * _s, rx + 15 * _s, _ymeta + 4 * _s, false);
// limite teórico com as pastilhas já colocadas
if (estado < 2 && n_tubo > 0) {
    var _ylim = _ry0 - (n_tubo / 5) * h_max;
    draw_set_color(make_color_rgb(80, 210, 255));
    draw_triangle(rx - 7 * _s, _ylim, rx - 14 * _s, _ylim - 4 * _s, rx - 14 * _s, _ylim + 4 * _s, false);
}

// ---------- manchas e poça na bancada
for (var i = 0; i < array_length(manchas); i++) {
    var _mc = manchas[i];
    draw_set_alpha(0.75);
    if (_mc.tipo == 0) draw_ellipse_color(_mc.x - _mc.r * 1.2, _mc.y - _mc.r * 0.45, _mc.x + _mc.r * 1.2, _mc.y + _mc.r * 0.45, make_color_rgb(250, 240, 218), make_color_rgb(210, 184, 140), false);
    else draw_ellipse_color(_mc.x - _mc.r * 1.2, _mc.y - _mc.r * 0.45, _mc.x + _mc.r * 1.2, _mc.y + _mc.r * 0.45, make_color_rgb(120, 66, 30), make_color_rgb(70, 36, 16), false);
}
draw_set_alpha(0.9);
var _pw = 18 * _s + poca;
draw_ellipse_color(bx - _pw, base_y - 2 * _s, bx + _pw, base_y + 6 * _s + poca * 0.08, make_color_rgb(130, 72, 34), make_color_rgb(66, 34, 14), false);
draw_set_alpha(1);

// ---------- tampa e prato
draw_set_color(make_color_rgb(30, 120, 150));
draw_roundrect_ext(_w * 0.68 - 9 * _s, base_y - 8 * _s, _w * 0.68 + 9 * _s, base_y + 1 * _s, 3 * _s, 3 * _s, false);
draw_set_color(make_color_rgb(110, 200, 220));
draw_rectangle(_w * 0.68 - 7 * _s, base_y - 7 * _s, _w * 0.68 + 7 * _s, base_y - 5.5 * _s, false);

draw_set_alpha(0.3);
draw_set_color(c_black);
draw_ellipse(prato_x - 80 * _s, prato_y - 8 * _s, prato_x + 82 * _s, prato_y + 14 * _s, false);
draw_set_alpha(1);
draw_ellipse_color(prato_x - 76 * _s, prato_y - 12 * _s, prato_x + 76 * _s, prato_y + 10 * _s, make_color_rgb(228, 236, 242), make_color_rgb(170, 184, 198), false);
draw_ellipse_color(prato_x - 64 * _s, prato_y - 8 * _s, prato_x + 64 * _s, prato_y + 6 * _s, make_color_rgb(150, 164, 180), make_color_rgb(198, 210, 224), false);

for (var i = 0; i < array_length(pastilhas); i++) {
    var _pa = pastilhas[i];
    if (_pa.st == 0 || _pa.st == 3) {
        var _sc = (i == hover && arrastando == -1) ? _s * 1.12 : _s;
        pastilha_desenhar(_pa.x, _pa.y, _sc, 1);
    }
}

// ---------- garrafa
var _tr = (tremor > 0) ? random_range(-1.4, 1.4) * _s * tremor : 0;
garrafa_desenhar(bx + _tr, base_y, _s, bolhas);

// espuma escorrendo
for (var i = 0; i < array_length(gotejos); i++) {
    var _g = gotejos[i];
    var _len = _g.len * (gargalo_h + ombro_h + corpo_h * 0.85);
    if (_len > 1) {
        var _y0 = boca_y + 6 * _s;
        draw_line_width_color(bx + _tr + _g.dx, _y0, bx + _tr + _g.dx, _y0 + _len, _g.w, make_color_rgb(252, 244, 226), make_color_rgb(226, 204, 166));
        draw_circle_color(bx + _tr + _g.dx, _y0 + _len, _g.w * 0.62, make_color_rgb(252, 244, 226), make_color_rgb(226, 204, 166), false);
    }
}
// espuma na boca
if (espuma_nivel > 0.02) {
    for (var i = 0; i < array_length(blob); i++) {
        var _bl = blob[i];
        var _rr = _bl.r * espuma_nivel * (1 + 0.08 * sin(tempo * 0.3 + i));
        draw_circle_color(bx + _tr + _bl.dx * espuma_nivel, boca_y + _bl.dy * espuma_nivel, _rr, make_color_rgb(252, 244, 226), make_color_rgb(214, 190, 150), false);
    }
}

// ---------- tubo de papelão, cartão e pastilhas dentro
var _t0 = tubo_topo + tubo_off;
var _t1 = tubo_base + tubo_off;
var _kraft1 = make_color_rgb(204, 160, 106);
var _kraft2 = make_color_rgb(152, 110, 68);

// dica: seta quando o tubo está vazio
if (estado == 0 && n_tubo == 0 && arrastando == -1) {
    var _ay = tubo_topo - 14 * _s + sin(tempo * 0.12) * 3 * _s;
    draw_set_color(make_color_rgb(40, 160, 230));
    draw_triangle(bx - 7 * _s, _ay - 8 * _s, bx + 7 * _s, _ay - 8 * _s, bx, _ay + 2 * _s, false);
}

// cartão sob as pastilhas
if (card_off < tubo_w * 3) {
    draw_set_color(make_color_rgb(246, 244, 236));
    draw_rectangle(bx - tubo_w * 0.6 + card_off, tubo_base - card_h, bx + tubo_w * 0.6 + card_off, tubo_base, false);
    draw_set_color(make_color_rgb(150, 146, 130));
    draw_rectangle(bx - tubo_w * 0.6 + card_off, tubo_base - card_h, bx + tubo_w * 0.6 + card_off, tubo_base, true);
}
// fundo translúcido do tubo
draw_set_alpha(0.22);
draw_set_color(c_white);
draw_rectangle(bx - tubo_w / 2, _t0, bx + tubo_w / 2, _t1, false);
draw_set_alpha(1);
// pastilhas no tubo
for (var i = 0; i < array_length(pastilhas); i++) {
    var _pt2 = pastilhas[i];
    if (_pt2.st == 2) pastilha_desenhar(_pt2.x, _pt2.y, _s, 1);
}
// paredes do tubo
draw_rectangle_color(bx - tubo_w / 2 - 2 * _s, _t0, bx - tubo_w / 2 + 1 * _s, _t1, _kraft1, _kraft2, _kraft2, _kraft1, false);
draw_rectangle_color(bx + tubo_w / 2 - 1 * _s, _t0, bx + tubo_w / 2 + 2 * _s, _t1, _kraft2, _kraft1, _kraft1, _kraft2, false);
draw_set_alpha(0.8);
draw_set_color(make_color_rgb(40, 150, 190));
draw_rectangle(bx - tubo_w / 2 - 2 * _s, _t0 + tubo_h * 0.55, bx + tubo_w / 2 + 2 * _s, _t0 + tubo_h * 0.55 + 6 * _s, false);
draw_set_alpha(1);
draw_ellipse_color(bx - tubo_w / 2 - 2 * _s, _t0 - 3 * _s, bx + tubo_w / 2 + 2 * _s, _t0 + 4 * _s, _kraft1, _kraft2, false);
draw_set_color(make_color_rgb(70, 50, 30));
draw_ellipse(bx - tubo_w / 2 + 1 * _s, _t0 - 1.5 * _s, bx + tubo_w / 2 - 1 * _s, _t0 + 2.5 * _s, false);

// dica de encaixe: contorno pulsante ao arrastar
if (arrastando != -1 && estado == 0) {
    draw_set_alpha(0.5 + 0.3 * sin(tempo * 0.2));
    draw_set_color(make_color_rgb(80, 210, 255));
    draw_roundrect_ext(bx - tubo_w, tubo_topo - 24 * _s, bx + tubo_w, tubo_base + 14 * _s, 6 * _s, 6 * _s, true);
    draw_set_alpha(1);
}

// ---------- partículas do gêiser
for (var i = 0; i < array_length(particulas); i++) {
    var _q = particulas[i];
    if (_q.tipo == 0) draw_circle_color(_q.x, _q.y, _q.r, make_color_rgb(252, 244, 226), make_color_rgb(220, 196, 156), false);
    else if (_q.tipo == 1) draw_circle_color(_q.x, _q.y, _q.r, make_color_rgb(150, 86, 40), make_color_rgb(74, 38, 16), false);
    else draw_circle_color(_q.x, _q.y, _q.r, make_color_rgb(244, 236, 220), make_color_rgb(214, 196, 168), false);
}

// clarão no instante da reação
if (flash > 0) {
    draw_set_alpha(flash * 0.3);
    draw_set_color(c_white);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}

// ---------- faixa de interface na frente da bancada
draw_set_alpha(0.55);
draw_set_color(c_black);
draw_rectangle(0, front_y, _w, _h, false);
draw_set_alpha(1);

if (estado == 0) {
    var _bc = (n_tubo == 0) ? make_color_rgb(90, 96, 108) : (btn_hover ? make_color_rgb(96, 226, 138) : make_color_rgb(50, 182, 102));
    draw_set_color(make_color_rgb(20, 60, 36));
    draw_roundrect_ext(btn_x1, btn_y1 + 3 * _s, btn_x2, btn_y2 + 3 * _s, 7 * _s, 7 * _s, false);
    draw_set_color(_bc);
    draw_roundrect_ext(btn_x1, btn_y1, btn_x2, btn_y2, 7 * _s, 7 * _s, false);
    draw_set_alpha(0.25);
    draw_set_color(c_white);
    draw_roundrect_ext(btn_x1 + 3 * _s, btn_y1 + 2 * _s, btn_x2 - 3 * _s, btn_y1 + btn_h * 0.45, 5 * _s, 5 * _s, false);
    draw_set_alpha(1);
}
else {
    // medidor: o verde do centro é a queda simultânea perfeita
    var _seg = 70;
    for (var i = 0; i < _seg; i++) {
        var _f0 = i / _seg;
        var _f1 = (i + 1) / _seg;
        var _pr = clamp(1 - abs((_f0 + _f1) / 2 - 0.5) / 0.35, 0, 1);
        var _cc = (_pr < 0.5) ? merge_color(make_color_rgb(210, 50, 50), make_color_rgb(240, 200, 50), _pr * 2) : merge_color(make_color_rgb(240, 200, 50), make_color_rgb(60, 220, 110), (_pr - 0.5) * 2);
        draw_set_color(_cc);
        draw_rectangle(lerp(med_x1, med_x2, _f0), ui_y - med_h / 2, lerp(med_x1, med_x2, _f1) + 1, ui_y + med_h / 2, false);
    }
    draw_set_color(c_white);
    draw_rectangle(med_x1, ui_y - med_h / 2, med_x2, ui_y + med_h / 2, true);
    var _ax = lerp(med_x1, med_x2, agulha);
    draw_set_color(c_white);
    draw_triangle(_ax - 5 * _s, ui_y - med_h / 2 - 9 * _s, _ax + 5 * _s, ui_y - med_h / 2 - 9 * _s, _ax, ui_y - med_h / 2 - 1 * _s, false);
    draw_line_width(_ax, ui_y - med_h / 2 - 1 * _s, _ax, ui_y + med_h / 2 + 1 * _s, max(1, 1.6 * _s));
}

// ---------- pastilha arrastada (sempre por cima)
if (arrastando != -1) {
    var _pdr = pastilhas[arrastando];
    pastilha_desenhar(_pdr.x, _pdr.y, _s * 1.15, 1);
}

draw_set_alpha(1);
draw_set_color(c_white);