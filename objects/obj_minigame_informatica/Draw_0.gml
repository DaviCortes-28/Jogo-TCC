var _s = esc;
var _w = room_width;
var _h = room_height;
var _ouro = make_color_rgb(235, 195, 70);
draw_set_alpha(1);

// ---------- mesa escura
draw_rectangle_color(0, 0, _w, _h, make_color_rgb(26, 28, 38), make_color_rgb(26, 28, 38), make_color_rgb(10, 11, 16), make_color_rgb(10, 11, 16), false);
draw_set_alpha(0.05);
draw_set_color(c_white);
for (var _gx = 0; _gx < _w; _gx += 20 * _s) draw_line(_gx, 0, _gx, _h);
for (var _gy = 0; _gy < _h; _gy += 20 * _s) draw_line(0, _gy, _w, _gy);
draw_set_alpha(1);

// ---------- placa-mãe: sombra, borda e circuito
draw_set_alpha(0.45);
draw_set_color(c_black);
draw_roundrect_ext(bx1 + 5 * _s, by1 + 7 * _s, bx2 + 5 * _s, by2 + 7 * _s, 4 * _s, 4 * _s, false);
draw_set_alpha(1);
draw_set_color(make_color_rgb(6, 36, 28));
draw_roundrect_ext(bx1 - 3 * _s, by1 - 3 * _s, bx2 + 3 * _s, by2 + 3 * _s, 4 * _s, 4 * _s, false);
draw_rectangle_color(bx1, by1, bx2, by2, make_color_rgb(20, 104, 76), make_color_rgb(20, 104, 76), make_color_rgb(10, 66, 50), make_color_rgb(10, 66, 50), false);

// trilhas
draw_set_color(make_color_rgb(40, 170, 128));
draw_set_alpha(0.55);
var _tl = max(1, _s * 1.2);
for (var i = 0; i < array_length(tracos); i++) {
    var _t = tracos[i];
    draw_line_width(_t[0], _t[1], _t[2], _t[3], _tl);
    if (i mod 3 == 0) draw_circle(_t[2], _t[3], _tl * 1.3, false);
}
draw_set_alpha(1);

// furos de fixação
var _furos = [[0.025, 0.05], [0.975, 0.05], [0.025, 0.95], [0.975, 0.95]];
for (var i = 0; i < 4; i++) {
    var _fxp = placa_x(_furos[i][0]);
    var _fyp = placa_y(_furos[i][1]);
    draw_circle_color(_fxp, _fyp, 5 * _s, _ouro, make_color_rgb(150, 110, 30), false);
    draw_circle_color(_fxp, _fyp, 2.6 * _s, make_color_rgb(8, 24, 20), make_color_rgb(8, 24, 20), false);
}

// ---------- componentes
// painel de portas (I/O)
var _ix1 = placa_x(0.03);
var _iy1 = placa_y(0.10);
var _ix2 = placa_x(0.13);
var _iy2 = placa_y(0.90);
draw_rectangle_color(_ix1, _iy1, _ix2, _iy2, make_color_rgb(58, 62, 76), make_color_rgb(40, 43, 56), make_color_rgb(24, 26, 36), make_color_rgb(40, 43, 56), false);
draw_set_color(make_color_rgb(100, 106, 124));
draw_rectangle(_ix1, _iy1, _ix2, _iy2, true);
var _cor_porta = [make_color_rgb(40, 110, 220), make_color_rgb(40, 110, 220), make_color_rgb(30, 30, 36), make_color_rgb(200, 70, 70), make_color_rgb(70, 190, 100), make_color_rgb(30, 30, 36)];
for (var k = 0; k < 6; k++) {
    var _py = placa_y(0.16 + k * 0.12);
    draw_set_color(_cor_porta[k]);
    draw_rectangle(_ix1 + 4 * _s, _py, _ix2 - 4 * _s, _py + 12 * _s, false);
    draw_set_color(make_color_rgb(8, 9, 14));
    draw_rectangle(_ix1 + 6 * _s, _py + 3 * _s, _ix2 - 6 * _s, _py + 9 * _s, false);
}

// dissipadores (VRM e chipset)
dissipador_desenhar(placa_x(0.22), placa_y(0.04), placa_x(0.56), placa_y(0.16), false, _s);
dissipador_desenhar(placa_x(0.17), placa_y(0.20), placa_x(0.27), placa_y(0.66), true, _s);
dissipador_desenhar(placa_x(0.58), placa_y(0.68), placa_x(0.70), placa_y(0.83), true, _s);

// slots de RAM
for (var k = 0; k < 4; k++) {
    var _sx = placa_x(0.62 + k * 0.05);
    var _sw = 4.5 * _s;
    draw_set_color(make_color_rgb(12, 14, 20));
    draw_rectangle(_sx - _sw, placa_y(0.06), _sx + _sw, placa_y(0.62), false);
    draw_set_color(make_color_rgb(70, 76, 92));
    draw_rectangle(_sx - _sw, placa_y(0.06), _sx + _sw, placa_y(0.62), true);
    draw_set_color(make_color_rgb(225, 220, 200));
    draw_rectangle(_sx - _sw, placa_y(0.06), _sx + _sw, placa_y(0.06) + 6 * _s, false);
    draw_set_color(make_color_rgb(150, 120, 50));
    draw_line_width(_sx, placa_y(0.09), _sx, placa_y(0.60), max(1, _s * 0.8));
}

// conector de energia de 24 pinos
draw_set_color(make_color_rgb(228, 224, 206));
draw_rectangle(placa_x(0.86), placa_y(0.08), placa_x(0.92), placa_y(0.58), false);
draw_set_color(make_color_rgb(120, 118, 106));
draw_rectangle(placa_x(0.86), placa_y(0.08), placa_x(0.92), placa_y(0.58), true);
draw_set_color(make_color_rgb(40, 40, 46));
for (var k = 0; k < 12; k++) {
    var _py = placa_y(0.10 + k * 0.039);
    draw_rectangle(placa_x(0.868), _py, placa_x(0.884), _py + 5 * _s, false);
    draw_rectangle(placa_x(0.896), _py, placa_x(0.912), _py + 5 * _s, false);
}

// slot M.2
draw_set_color(make_color_rgb(14, 16, 22));
draw_rectangle(placa_x(0.30), placa_y(0.62), placa_x(0.52), placa_y(0.66), false);
draw_set_color(make_color_rgb(205, 175, 85));
for (var k = 0; k < 6; k++) {
    var _mx2 = placa_x(0.30) + k * 3 * _s;
    draw_rectangle(_mx2, placa_y(0.62), _mx2 + 1.6 * _s, placa_y(0.66), false);
}
draw_circle_color(placa_x(0.54), placa_y(0.64), 3.5 * _s, _ouro, make_color_rgb(150, 110, 30), false);

// capacitores
for (var k = 0; k < 5; k++) {
    var _ccx = placa_x(0.20 + k * 0.045);
    var _ccy = placa_y(0.74);
    draw_circle_color(_ccx, _ccy, 6 * _s, make_color_rgb(205, 210, 220), make_color_rgb(110, 116, 130), false);
    draw_set_color(make_color_rgb(70, 76, 90));
    draw_circle(_ccx, _ccy, 6 * _s, true);
    draw_line_width(_ccx - 3 * _s, _ccy, _ccx + 3 * _s, _ccy, max(1, _s * 0.8));
    draw_line_width(_ccx, _ccy - 3 * _s, _ccx, _ccy + 3 * _s, max(1, _s * 0.8));
}

// bateria da placa
draw_circle_color(placa_x(0.47), placa_y(0.76), 9 * _s, make_color_rgb(225, 228, 236), make_color_rgb(120, 126, 140), false);
draw_set_color(make_color_rgb(70, 76, 90));
draw_circle(placa_x(0.47), placa_y(0.76), 9 * _s, true);
draw_circle(placa_x(0.47), placa_y(0.76), 5 * _s, true);

// slot PCIe
draw_set_color(make_color_rgb(14, 16, 22));
draw_rectangle(placa_x(0.17), placa_y(0.84), placa_x(0.55), placa_y(0.89), false);
draw_set_color(make_color_rgb(70, 76, 92));
draw_rectangle(placa_x(0.17), placa_y(0.84), placa_x(0.55), placa_y(0.89), true);
draw_set_color(make_color_rgb(225, 220, 200));
draw_rectangle(placa_x(0.53), placa_y(0.84), placa_x(0.55), placa_y(0.89), false);

// portas SATA
for (var k = 0; k < 4; k++) {
    var _sx2 = placa_x(0.73 + k * 0.05);
    draw_set_color(make_color_rgb(18, 18, 24));
    draw_rectangle(_sx2, placa_y(0.72), _sx2 + bw * 0.04, placa_y(0.80), false);
    draw_set_color(make_color_rgb(190, 150, 60));
    draw_rectangle(_sx2 + 3 * _s, placa_y(0.72) + 3 * _s, _sx2 + bw * 0.04 - 3 * _s, placa_y(0.72) + 5 * _s, false);
}

// LED de status
var _led_c = merge_color(make_color_rgb(130, 20, 20), make_color_rgb(40, 255, 120), leds);
draw_circle_color(placa_x(0.94), placa_y(0.93), 3 * _s, _led_c, _led_c, false);

// etiquetas impressas na placa
if (rotulos) {
    draw_set_font(fnt_dialogo);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.55);
    draw_set_color(make_color_rgb(215, 240, 230));
    var _ts = esc_rot * _s;
    draw_text_transformed(sock_cx, sock_cy - frame_w * 0.5 - 7 * _s, "CPU", _ts, _ts, 0);
    draw_text_transformed(placa_x(0.695), placa_y(0.66), "DIMM", _ts, _ts, 0);
    draw_text_transformed(placa_x(0.41), placa_y(0.69), "M.2", _ts, _ts, 0);
    draw_text_transformed(placa_x(0.36), placa_y(0.81), "PCIe x16", _ts, _ts, 0);
    draw_text_transformed(placa_x(0.80), placa_y(0.93), "IF-BOARD v1.0", _ts, _ts, 0);
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

// ---------- soquete da CPU
var _sh = (shake_t > 0) ? random_range(-1.5, 1.5) * _s : 0;
var _cx = sock_cx + _sh;
var _cy = sock_cy;
var _fw = frame_w / 2;
var _cw = cav_w / 2;

// moldura de metal
draw_rectangle_color(_cx - _fw, _cy - _fw, _cx + _fw, _cy + _fw, make_color_rgb(150, 156, 170), make_color_rgb(120, 126, 140), make_color_rgb(80, 85, 100), make_color_rgb(120, 126, 140), false);
draw_set_color(make_color_rgb(40, 44, 56));
draw_rectangle(_cx - _fw, _cy - _fw, _cx + _fw, _cy + _fw, true);
// alavanca
draw_set_color(make_color_rgb(190, 196, 208));
draw_line_width(_cx - _fw, _cy + _fw - 3 * _s, _cx - _fw - 10 * _s, _cy + _fw - 3 * _s, 2 * _s);
draw_circle(_cx - _fw - 10 * _s, _cy + _fw - 3 * _s, 2.2 * _s, false);
// marcador de canto na moldura
draw_set_color(make_color_rgb(235, 195, 70));
draw_triangle(_cx - _fw + 1 * _s, _cy - _fw + 1 * _s, _cx - _fw + 6 * _s, _cy - _fw + 1 * _s, _cx - _fw + 1 * _s, _cy - _fw + 6 * _s, false);

// cavidade escura (o espaço da CPU)
draw_set_color(make_color_rgb(4, 6, 8));
draw_rectangle(_cx - _cw, _cy - _cw, _cx + _cw, _cy + _cw, false);
// pinos do soquete
draw_set_color(make_color_rgb(32, 38, 46));
for (var gx = 0; gx < 8; gx++) {
    for (var gy = 0; gy < 8; gy++) {
        draw_circle(_cx - _cw + (gx + 0.5) * (cav_w / 8), _cy - _cw + (gy + 0.5) * (cav_w / 8), max(0.7, _s * 0.8), false);
    }
}
// sombra interna
draw_set_alpha(0.55);
draw_set_color(c_black);
draw_rectangle(_cx - _cw, _cy - _cw, _cx + _cw, _cy - _cw + 4 * _s, false);
draw_rectangle(_cx - _cw, _cy - _cw, _cx - _cw + 4 * _s, _cy + _cw, false);
draw_set_alpha(1);

// brilho quando uma peça está perto
if (arrastando != -1 && estado == 0) {
    var _pg = pecas[arrastando];
    if (point_distance(_pg.x, _pg.y, sock_cx, sock_cy) <= snap) {
        draw_set_alpha(0.55 + 0.25 * sin(current_time / 100));
        draw_set_color(make_color_rgb(120, 200, 255));
        for (var k = 0; k < 3; k++) draw_rectangle(_cx - _cw - k, _cy - _cw - k, _cx + _cw + k, _cy + _cw + k, true);
        draw_set_alpha(1);
    }
}
// piscada vermelha quando erra
if (flash_t > 0) {
    draw_set_alpha(0.6 * flash_t / 24);
    draw_set_color(c_red);
    draw_rectangle(_cx - _fw, _cy - _fw, _cx + _fw, _cy + _fw, false);
    draw_set_alpha(1);
}

// ---------- LEDs RGB e aura (quando a CPU encaixa)
if (leds > 0) {
    gpu_set_blendmode(bm_add);
    for (var i = 0; i < 48; i++) {
        var _lx = lerp(bx1 + 4 * _s, bx2 - 4 * _s, i / 47);
        var _lc = make_color_hsv((i * 5 + current_time * 0.12) mod 255, 230, 255);
        draw_set_alpha(leds * 0.9);
        draw_circle_color(_lx, by2 - 3 * _s, 2.2 * _s, _lc, _lc, false);
        draw_set_alpha(leds * 0.25);
        draw_circle_color(_lx, by2 - 3 * _s, 6 * _s, _lc, c_black, false);
    }
    draw_set_alpha(leds * 0.5);
    draw_circle_color(sock_cx, sock_cy, frame_w * 1.1, make_color_rgb(60, 255, 150), c_black, false);
    gpu_set_blendmode(bm_normal);
    draw_set_alpha(1);
}

// ---------- bandeja de peças
draw_set_color(make_color_rgb(22, 24, 34));
draw_roundrect_ext(tray_x1, tray_y1, tray_x2, tray_y2, 8 * _s, 8 * _s, false);
draw_set_color(make_color_rgb(70, 76, 98));
draw_roundrect_ext(tray_x1, tray_y1, tray_x2, tray_y2, 8 * _s, 8 * _s, true);
for (var i = 0; i < 4; i++) {
    var _hx = tray_x1 + (tray_x2 - tray_x1) * (i + 0.5) / 4;
    var _cw2 = (tray_x2 - tray_x1) / 4 - 10 * _s;
    draw_set_color((hover == i && arrastando == -1) ? make_color_rgb(24, 26, 38) : make_color_rgb(14, 15, 22));
    draw_roundrect_ext(_hx - _cw2 / 2, tray_y1 + 5 * _s, _hx + _cw2 / 2, tray_y2 - 5 * _s, 6 * _s, 6 * _s, false);
    if (hover == i && arrastando == -1 && estado == 0) {
        draw_set_color(make_color_rgb(120, 200, 255));
        draw_roundrect_ext(_hx - _cw2 / 2, tray_y1 + 5 * _s, _hx + _cw2 / 2, tray_y2 - 5 * _s, 6 * _s, 6 * _s, true);
    }
}

// ---------- peças
for (var i = 0; i < array_length(pecas); i++) {
    if (i == arrastando) continue;
    var _pp = pecas[i];
    var _sc = (i == hover && arrastando == -1 && estado == 0) ? _s * 1.07 : _s;
    peca_desenhar(_pp.tipo, _pp.x, _pp.y, _sc, 1);
}
if (arrastando != -1) {
    var _pa = pecas[arrastando];
    draw_set_alpha(0.35);
    draw_set_color(c_black);
    draw_roundrect_ext(_pa.x - _pa.w / 2 + 5 * _s, _pa.y - _pa.h / 2 + 6 * _s, _pa.x + _pa.w / 2 + 5 * _s, _pa.y + _pa.h / 2 + 6 * _s, 4 * _s, 4 * _s, false);
    draw_set_alpha(1);
    peca_desenhar(_pa.tipo, _pa.x, _pa.y, _s * 1.1, 1);
}

// ---------- partículas do encaixe
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(particulas); i++) {
    var _pt = particulas[i];
    draw_set_alpha(_pt.vida / _pt.vida0);
    draw_line_width_color(_pt.x, _pt.y, _pt.x - _pt.vx * 1.8, _pt.y - _pt.vy * 1.8, max(1, _s * 1.2), _pt.cor, _pt.cor);
}
gpu_set_blendmode(bm_normal);
draw_set_alpha(1);
draw_set_color(c_white);