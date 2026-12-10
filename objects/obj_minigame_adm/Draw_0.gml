var _s = esc;
var _w = room_width;
var _h = room_height;
draw_set_alpha(1);

// ---------- parede
draw_rectangle_color(0, 0, _w, _h * 0.64, make_color_rgb(224, 232, 242), make_color_rgb(224, 232, 242), make_color_rgb(178, 192, 214), make_color_rgb(178, 192, 214), false);
draw_set_alpha(0.12);
draw_set_color(make_color_rgb(70, 90, 130));
for (var _gx = 0; _gx < _w; _gx += 78 * _s) draw_line_width(_gx, 0, _gx, _h * 0.64, 2 * _s);
draw_set_alpha(1);
draw_set_color(make_color_rgb(98, 108, 128));
draw_rectangle(0, _h * 0.62, _w, _h * 0.64, false);

// ---------- piso com perspectiva
draw_rectangle_color(0, _h * 0.64, _w, _h, make_color_rgb(136, 144, 160), make_color_rgb(136, 144, 160), make_color_rgb(82, 88, 104), make_color_rgb(82, 88, 104), false);
draw_set_alpha(0.22);
draw_set_color(c_black);
for (var i = 1; i < 6; i++) {
    var _fy = lerp(_h * 0.64, _h, power(i / 6, 1.5));
    draw_line(0, _fy, _w, _fy);
}
for (var i = -7; i <= 7; i++) {
    var _fxb = _w * 0.5 + i * _w * 0.16;
    draw_line(_w * 0.5 + (_fxb - _w * 0.5) * 0.3, _h * 0.64, _fxb, _h);
}
draw_set_alpha(1);

// ---------- quadro branco com gráfico
var _wx1 = _w * 0.05;
var _wy1 = _h * 0.13;
var _wx2 = _w * 0.29;
var _wy2 = _h * 0.28;
draw_set_color(make_color_rgb(120, 128, 146));
draw_rectangle(_wx1 - 3 * _s, _wy1 - 3 * _s, _wx2 + 3 * _s, _wy2 + 3 * _s, false);
draw_set_color(make_color_rgb(248, 250, 252));
draw_rectangle(_wx1, _wy1, _wx2, _wy2, false);
var _alt = [0.35, 0.5, 0.42, 0.7, 0.9];
var _cb5 = [make_color_rgb(46, 168, 98), make_color_rgb(64, 132, 230), make_color_rgb(244, 156, 44), make_color_rgb(156, 98, 210), make_color_rgb(46, 168, 98)];
var _slot = (_wx2 - _wx1 - 24 * _s) / 5;
var _bmax = (_wy2 - _wy1) - 14 * _s;
var _pxa = 0;
var _pya = 0;
for (var i = 0; i < 5; i++) {
    var _bx1 = _wx1 + 12 * _s + i * _slot + _slot * 0.19;
    var _bx2 = _bx1 + _slot * 0.62;
    var _by1 = _wy2 - 6 * _s - _alt[i] * _bmax;
    draw_set_color(_cb5[i]);
    draw_rectangle(_bx1, _by1, _bx2, _wy2 - 6 * _s, false);
    var _cxp = (_bx1 + _bx2) / 2;
    draw_set_color(make_color_rgb(230, 60, 60));
    if (i > 0) draw_line_width(_pxa, _pya, _cxp, _by1 - 3 * _s, max(1, _s));
    draw_circle(_cxp, _by1 - 3 * _s, max(1.5, 1.6 * _s), false);
    _pxa = _cxp;
    _pya = _by1 - 3 * _s;
}
draw_set_color(make_color_rgb(150, 156, 170));
draw_rectangle(_wx1, _wy2 + 3 * _s, _wx2, _wy2 + 6 * _s, false);

// ---------- relógio de parede (usa a hora real do computador)
var _rx = _w * 0.90;
var _ry = _h * 0.14;
draw_set_color(make_color_rgb(60, 66, 84));
draw_circle(_rx, _ry, 17 * _s, false);
draw_set_color(make_color_rgb(250, 250, 246));
draw_circle(_rx, _ry, 14.5 * _s, false);
draw_set_color(make_color_rgb(90, 96, 116));
for (var i = 0; i < 12; i++) {
    var _ta = i * 30;
    draw_line_width(_rx + lengthdir_x(11.5 * _s, _ta), _ry + lengthdir_y(11.5 * _s, _ta), _rx + lengthdir_x(13.5 * _s, _ta), _ry + lengthdir_y(13.5 * _s, _ta), max(1, _s * 0.8));
}
var _am = 90 - current_minute * 6;
var _ah = 90 - (current_hour mod 12) * 30 - current_minute * 0.5;
draw_set_color(make_color_rgb(40, 44, 60));
draw_line_width(_rx, _ry, _rx + lengthdir_x(8 * _s, _ah), _ry + lengthdir_y(8 * _s, _ah), max(1, 1.8 * _s));
draw_line_width(_rx, _ry, _rx + lengthdir_x(12 * _s, _am), _ry + lengthdir_y(12 * _s, _am), max(1, 1.2 * _s));
draw_set_color(make_color_rgb(230, 60, 60));
draw_circle(_rx, _ry, 1.4 * _s, false);

// ---------- esteira
var _ey = esteira_y;
draw_set_color(make_color_rgb(70, 76, 92));
for (var _lx = _w * 0.06; _lx < _w; _lx += _w * 0.16) {
    draw_rectangle(_lx - 3 * _s, _ey + 20 * _s, _lx + 3 * _s, _h * 0.60, false);
}
draw_rectangle_color(0, _ey + 10 * _s, _w, _ey + 22 * _s, make_color_rgb(150, 158, 176), make_color_rgb(150, 158, 176), make_color_rgb(88, 94, 112), make_color_rgb(88, 94, 112), false);
draw_rectangle_color(0, _ey, _w, _ey + 10 * _s, make_color_rgb(58, 62, 74), make_color_rgb(58, 62, 74), make_color_rgb(34, 36, 46), make_color_rgb(34, 36, 46), false);
draw_set_color(make_color_rgb(88, 94, 110));
for (var _bx = -24 * _s + esteira_off; _bx < _w; _bx += 24 * _s) {
    draw_line_width(_bx, _ey + 1 * _s, _bx - 4 * _s, _ey + 9 * _s, max(1, _s));
}
draw_set_color(make_color_rgb(250, 200, 40));
draw_rectangle(0, _ey - 1 * _s, _w, _ey + 1 * _s, false);
draw_set_color(make_color_rgb(60, 66, 84));
for (var _pp = 14 * _s; _pp < _w; _pp += 40 * _s) draw_circle(_pp, _ey + 16 * _s, 1.4 * _s, false);

// ---------- caixas dos setores
var _bt = zona_y1 + 40 * _s;
var _bb = _h * 0.97;
var _seg = !is_undefined(arrastando);
for (var s = 0; s < 4; s++) {
    var _x = bin_x[s] + ((bin_tremor[s] > 0) ? random_range(-1.6, 1.6) * _s : 0);
    var _bwt = bin_w * 0.96 / 2;
    var _bwb = bin_w * 0.84 / 2;
    var _cor = setores[s].cor;
    var _esc2 = setores[s].escuro;

    // sombra no chão
    draw_set_alpha(0.3);
    draw_set_color(c_black);
    draw_ellipse(_x - _bwb * 1.1, _bb - 4 * _s, _x + _bwb * 1.25, _bb + 6 * _s, false);
    draw_set_alpha(1);

    // corpo (degradê do setor)
    draw_primitive_begin(pr_trianglefan);
    draw_vertex_color(_x - _bwt, _bt, _cor, 1);
    draw_vertex_color(_x + _bwt, _bt, _cor, 1);
    draw_vertex_color(_x + _bwb, _bb, _esc2, 1);
    draw_vertex_color(_x - _bwb, _bb, _esc2, 1);
    draw_primitive_end();

    // brilho lateral
    draw_set_alpha(0.2);
    draw_line_width_color(_x - _bwt + 6 * _s, _bt + 6 * _s, _x - _bwb + 6 * _s, _bb - 8 * _s, 3 * _s, c_white, c_white);
    draw_set_alpha(1);

    // abertura de cima
    draw_ellipse_color(_x - _bwt, _bt - 7 * _s, _x + _bwt, _bt + 7 * _s, make_color_rgb(10, 12, 18), make_color_rgb(10, 12, 18), false);
    draw_set_color(merge_color(_cor, c_white, 0.55));
    draw_ellipse(_x - _bwt, _bt - 7 * _s, _x + _bwt, _bt + 7 * _s, true);

    // ícone, placa do nome e marcador de quantidade
    setor_icone_desenhar(s, _x, _bt + 30 * _s, _s * 1.5);
    draw_set_color(make_color_rgb(250, 248, 240));
    draw_roundrect_ext(_x - _bwb * 0.9, _bt + 62 * _s, _x + _bwb * 0.9, _bt + 88 * _s, 5 * _s, 5 * _s, false);
    draw_set_color(_esc2);
    draw_roundrect_ext(_x - _bwb * 0.9, _bt + 62 * _s, _x + _bwb * 0.9, _bt + 88 * _s, 5 * _s, 5 * _s, true);
    draw_set_color(make_color_rgb(250, 248, 240));
    draw_circle(_x, _bt + 112 * _s, 11 * _s, false);
    draw_set_color(_esc2);
    draw_circle(_x, _bt + 112 * _s, 11 * _s, true);

    // flash de acerto e flash de erro
    if (bin_pulso[s] > 0) {
        draw_primitive_begin(pr_trianglefan);
        draw_vertex_color(_x - _bwt, _bt, c_white, bin_pulso[s] * 0.5);
        draw_vertex_color(_x + _bwt, _bt, c_white, bin_pulso[s] * 0.5);
        draw_vertex_color(_x + _bwb, _bb, c_white, bin_pulso[s] * 0.5);
        draw_vertex_color(_x - _bwb, _bb, c_white, bin_pulso[s] * 0.5);
        draw_primitive_end();
    }
    if (bin_tremor[s] > 0) {
        var _ea = bin_tremor[s] / 22 * 0.45;
        draw_primitive_begin(pr_trianglefan);
        draw_vertex_color(_x - _bwt, _bt, c_red, _ea);
        draw_vertex_color(_x + _bwt, _bt, c_red, _ea);
        draw_vertex_color(_x + _bwb, _bb, c_red, _ea);
        draw_vertex_color(_x - _bwb, _bb, c_red, _ea);
        draw_primitive_end();
    }

    // contorno pulsante no setor sob a caixa que está sendo arrastada
    if (_seg && estado == 1 && point_in_rectangle(arrastando.x, arrastando.y, bin_x[s] - bin_w * 0.62, zona_y1, bin_x[s] + bin_w * 0.62, zona_y2)) {
        draw_set_alpha(0.5 + 0.3 * sin(tempo * 0.25));
        draw_set_color(c_white);
        for (var k = 0; k < 3; k++) {
            draw_rectangle(_x - _bwt - 3 * _s - k, _bt - 10 * _s - k, _x + _bwt + 3 * _s + k, _bb + k, true);
        }
        draw_set_alpha(0.12);
        draw_rectangle(_x - _bwt, _bt - 8 * _s, _x + _bwt, _bb, false);
        draw_set_alpha(1);
    }
}

// ---------- caixas de papelão (a que está na mão fica por último)
for (var pass = 0; pass < 2; pass++) {
    for (var i = 0; i < array_length(caixas); i++) {
        var _c = caixas[i];
        if ((_c.st == 1) != (pass == 1)) continue;
        var _cw = _c.w * _c.sc;
        var _ch = _c.h * _c.sc;

        if (_c.st != 2 && _c.st != 4) {
            var _sy = (_c.st == 1) ? _c.y + _ch / 2 + 14 * _s : _c.y + _ch / 2;
            draw_set_alpha(0.28);
            draw_set_color(c_black);
            draw_ellipse(_c.x - _cw * 0.5, _sy - 2 * _s, _c.x + _cw * 0.6, _sy + 4 * _s, false);
            draw_set_alpha(1);
        }
        caixa_desenhar(_c.x, _c.y, _cw, _ch, _c.alpha);

        if (_c.hover && _c.st == 0) {
            draw_set_color(c_white);
            draw_set_alpha(0.6 + 0.3 * sin(tempo * 0.2));
            draw_rectangle(_c.x - _cw / 2 - 2 * _s, _c.y - _ch / 2 - 2 * _s, _c.x + _cw / 2 + 2 * _s, _c.y + _ch / 2 + 2 * _s, true);
            draw_set_alpha(1);
        }
    }
}

// ---------- confete
for (var i = 0; i < array_length(confetes); i++) {
    var _cf = confetes[i];
    draw_set_alpha(_cf.vida / _cf.vida0);
    draw_set_color(_cf.cor);
    draw_rectangle(_cf.x, _cf.y, _cf.x + 3 * _s, _cf.y + 3 * _s, false);
}
draw_set_alpha(1);

// ---------- clarão vermelho quando erra
if (flash_err > 0) {
    draw_set_alpha(flash_err * 0.28);
    draw_set_color(c_red);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}
draw_set_color(c_white);