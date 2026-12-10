// formata metros com vírgula (ex.: 1,8)
function metros_txt(_v) {
    return string_replace(string_format(_v, 1, 1), ".", ",");
}

function pastilha_desenhar(_x, _y, _s, _a) {
    var _w = 22 * _s;
    var _h = 10 * _s;
    draw_set_alpha(_a * 0.28);
    draw_set_color(c_black);
    draw_roundrect_ext(_x - _w / 2 + 1.5 * _s, _y - _h / 2 + 2 * _s, _x + _w / 2 + 1.5 * _s, _y + _h / 2 + 2 * _s, _h / 2, _h / 2, false);
    draw_set_alpha(_a);
    draw_set_color(make_color_rgb(214, 232, 224));
    draw_roundrect_ext(_x - _w / 2, _y - _h / 2, _x + _w / 2, _y + _h / 2, _h / 2, _h / 2, false);
    draw_set_color(make_color_rgb(250, 255, 252));
    draw_roundrect_ext(_x - _w / 2 + 2.5 * _s, _y - _h / 2 + 1 * _s, _x + _w / 2 - 2.5 * _s, _y - 0.5 * _s, 1.5 * _s, 1.5 * _s, false);
    draw_set_color(make_color_rgb(150, 184, 172));
    draw_line_width(_x - _w / 2 + 3 * _s, _y + _h / 2 - 1.3 * _s, _x + _w / 2 - 3 * _s, _y + _h / 2 - 1.3 * _s, max(1, _s * 0.8));
    draw_set_color(make_color_rgb(110, 148, 136));
    draw_roundrect_ext(_x - _w / 2, _y - _h / 2, _x + _w / 2, _y + _h / 2, _h / 2, _h / 2, true);
    draw_set_alpha(1);
}

function erlenmeyer_desenhar(_x, _base, _s, _cor, _nivel) {
    var _bw = 20 * _s;
    var _nw = 6 * _s;
    var _h = 36 * _s;
    var _gh = 14 * _s;
    var _ly = _base - _h * _nivel;
    var _hw = _bw + (_nw - _bw) * _nivel;
    var _lw = max(1, _s * 0.9);

    draw_set_alpha(0.22);
    draw_set_color(c_white);
    draw_triangle(_x - _bw, _base, _x + _bw, _base, _x - _nw, _base - _h, false);
    draw_triangle(_x + _bw, _base, _x + _nw, _base - _h, _x - _nw, _base - _h, false);
    draw_rectangle(_x - _nw, _base - _h - _gh, _x + _nw, _base - _h, false);

    draw_set_alpha(0.92);
    draw_set_color(_cor);
    draw_triangle(_x - _bw, _base, _x + _bw, _base, _x - _hw, _ly, false);
    draw_triangle(_x + _bw, _base, _x + _hw, _ly, _x - _hw, _ly, false);

    draw_set_alpha(1);
    draw_set_color(make_color_rgb(70, 100, 118));
    draw_line_width(_x - _bw, _base, _x - _nw, _base - _h, _lw);
    draw_line_width(_x + _bw, _base, _x + _nw, _base - _h, _lw);
    draw_line_width(_x - _bw, _base, _x + _bw, _base, _lw);
    draw_line_width(_x - _nw, _base - _h, _x - _nw, _base - _h - _gh, _lw);
    draw_line_width(_x + _nw, _base - _h, _x + _nw, _base - _h - _gh, _lw);
    draw_rectangle(_x - _nw - 1.5 * _s, _base - _h - _gh - 2 * _s, _x + _nw + 1.5 * _s, _base - _h - _gh, false);
    draw_set_alpha(0.5);
    draw_set_color(c_white);
    draw_line_width(_x - _bw * 0.62, _base - 4 * _s, _x - _nw * 1.3, _base - _h + 4 * _s, _lw);
    draw_set_alpha(1);
}

function tubo_ensaio_desenhar(_x, _base, _s, _cor, _nivel) {
    var _hw = 4.5 * _s;
    var _h = 34 * _s;
    draw_set_alpha(0.92);
    draw_set_color(_cor);
    draw_roundrect_ext(_x - _hw + 0.6 * _s, _base - _h * _nivel, _x + _hw - 0.6 * _s, _base - 0.6 * _s, _hw, _hw, false);
    draw_set_alpha(0.25);
    draw_set_color(c_white);
    draw_roundrect_ext(_x - _hw, _base - _h, _x + _hw, _base, _hw, _hw, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(70, 100, 118));
    draw_roundrect_ext(_x - _hw, _base - _h, _x + _hw, _base, _hw, _hw, true);
}

function tabela_periodica_desenhar(_x, _y, _s) {
    var _c = 5 * _s;
    var _pw = 18 * _c + 10 * _s;
    var _ph = 7 * _c + 16 * _s;
    var _cores = [
        make_color_rgb(226, 84, 84),
        make_color_rgb(240, 150, 60),
        make_color_rgb(240, 208, 84),
        make_color_rgb(96, 200, 130),
        make_color_rgb(150, 110, 220)
    ];
    draw_set_color(make_color_rgb(90, 66, 44));
    draw_rectangle(_x - 2 * _s, _y - 2 * _s, _x + _pw + 2 * _s, _y + _ph + 2 * _s, false);
    draw_set_color(make_color_rgb(246, 246, 240));
    draw_rectangle(_x, _y, _x + _pw, _y + _ph, false);
    draw_set_color(make_color_rgb(40, 70, 120));
    draw_rectangle(_x + 5 * _s, _y + 4 * _s, _x + _pw - 5 * _s, _y + 9 * _s, false);
    for (var r = 0; r < 7; r++) {
        for (var c = 0; c < 18; c++) {
            if (r == 0 && c > 0 && c < 17) continue;
            if ((r == 1 || r == 2) && c > 1 && c < 12) continue;
            var _idx = 4;
            if (c == 0) _idx = 0;
            else if (c == 1) _idx = 1;
            else if (c <= 11) _idx = 2;
            else if (c <= 16) _idx = 3;
            draw_set_color(_cores[_idx]);
            draw_rectangle(_x + 5 * _s + c * _c, _y + 12 * _s + r * _c, _x + 5 * _s + (c + 1) * _c - 0.8 * _s, _y + 12 * _s + (r + 1) * _c - 0.8 * _s, false);
        }
    }
}

// garrafa de refrigerante genérica (sem marca), aberta e cheia
function garrafa_desenhar(_x, _base, _s, _bolhas) {
    var _ch = 100 * _s;
    var _oh = 28 * _s;
    var _gh = 22 * _s;
    var _chw = 30 * _s;
    var _ghw = 10 * _s;
    var _copo = 14 * _s;
    var _topo_corpo = _base - _ch;
    var _topo_ombro = _topo_corpo - _oh;
    var _boca = _topo_ombro - _gh;
    var _borda = make_color_rgb(62, 30, 14);
    var _meio = make_color_rgb(132, 74, 36);
    var _p1 = make_color_rgb(70, 76, 92);
    var _p2 = make_color_rgb(108, 116, 136);

    // sombra no chão
    draw_set_alpha(0.35);
    draw_set_color(c_black);
    draw_ellipse(_x - _chw * 1.15, _base - 3 * _s, _x + _chw * 1.35, _base + 7 * _s, false);
    draw_set_alpha(1);

    // base plástica
    draw_rectangle_color(_x - _chw, _base - _copo, _x, _base, _p1, _p2, _p2, _p1, false);
    draw_rectangle_color(_x, _base - _copo, _x + _chw, _base, _p2, _p1, _p1, _p2, false);

    // corpo (degradê horizontal: borda escura, centro claro)
    draw_rectangle_color(_x - _chw, _topo_corpo, _x, _base - _copo, _borda, _meio, _meio, _borda, false);
    draw_rectangle_color(_x, _topo_corpo, _x + _chw, _base - _copo, _meio, _borda, _borda, _meio, false);

    // ombro arredondado
    var _n = 10;
    draw_primitive_begin(pr_trianglestrip);
    for (var i = 0; i <= _n; i++) {
        var _t = i / _n;
        var _yy = _topo_corpo - _oh * _t;
        var _hw = _ghw + (_chw - _ghw) * cos(_t * pi / 2);
        draw_vertex_color(_x - _hw, _yy, _borda, 1);
        draw_vertex_color(_x, _yy, _meio, 1);
    }
    draw_primitive_end();
    draw_primitive_begin(pr_trianglestrip);
    for (var i = 0; i <= _n; i++) {
        var _t2 = i / _n;
        var _yy2 = _topo_corpo - _oh * _t2;
        var _hw2 = _ghw + (_chw - _ghw) * cos(_t2 * pi / 2);
        draw_vertex_color(_x, _yy2, _meio, 1);
        draw_vertex_color(_x + _hw2, _yy2, _borda, 1);
    }
    draw_primitive_end();

    // gargalo: líquido até perto da boca e plástico vazio acima
    var _liq = _boca + _gh * 0.4;
    draw_rectangle_color(_x - _ghw, _liq, _x, _topo_ombro + 1, _borda, _meio, _meio, _borda, false);
    draw_rectangle_color(_x, _liq, _x + _ghw, _topo_ombro + 1, _meio, _borda, _borda, _meio, false);
    draw_set_alpha(0.3);
    draw_set_color(make_color_rgb(200, 220, 235));
    draw_rectangle(_x - _ghw, _boca, _x + _ghw, _liq, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(214, 226, 238));
    draw_rectangle(_x - _ghw - 2 * _s, _boca + 6 * _s, _x + _ghw + 2 * _s, _boca + 8.5 * _s, false);
    draw_rectangle(_x - _ghw - 1 * _s, _boca, _x + _ghw + 1 * _s, _boca + 2.5 * _s, false);

    // rótulo genérico (faixa azul-petróleo com frasco de laboratório)
    var _ly1 = _topo_corpo + 24 * _s;
    var _ly2 = _topo_corpo + 66 * _s;
    var _e1 = make_color_rgb(20, 96, 118);
    var _e2 = make_color_rgb(56, 170, 190);
    draw_rectangle_color(_x - _chw, _ly1, _x, _ly2, _e1, _e2, _e2, _e1, false);
    draw_rectangle_color(_x, _ly1, _x + _chw, _ly2, _e2, _e1, _e1, _e2, false);
    draw_set_color(make_color_rgb(236, 248, 250));
    draw_rectangle(_x - _chw, _ly1, _x + _chw, _ly1 + 2 * _s, false);
    draw_rectangle(_x - _chw, _ly2 - 2 * _s, _x + _chw, _ly2, false);
    var _ey = (_ly1 + _ly2) / 2;
    draw_set_color(make_color_rgb(244, 250, 252));
    draw_circle(_x, _ey, 11 * _s, false);
    draw_set_color(_e1);
    draw_triangle(_x - 6 * _s, _ey + 6 * _s, _x + 6 * _s, _ey + 6 * _s, _x, _ey - 3 * _s, false);
    draw_rectangle(_x - 2 * _s, _ey - 7 * _s, _x + 2 * _s, _ey - 2 * _s, false);

    // brilhos do plástico
    draw_set_alpha(0.28);
    draw_set_color(c_white);
    draw_rectangle(_x - _chw * 0.66, _topo_corpo + 8 * _s, _x - _chw * 0.66 + 4 * _s, _base - _copo - 6 * _s, false);
    draw_rectangle(_x - _chw * 0.4, _topo_corpo + 12 * _s, _x - _chw * 0.4 + 1.6 * _s, _base - _copo - 20 * _s, false);
    draw_rectangle(_x - _ghw * 0.5, _boca + 9 * _s, _x - _ghw * 0.5 + 2 * _s, _topo_ombro, false);
    draw_set_alpha(1);

    // bolhas subindo
    for (var j = 0; j < array_length(_bolhas); j++) {
        var _bb = _bolhas[j];
        var _bxx = _x + _bb.dx + sin(current_time * 0.004 + _bb.ph) * 1.2 * _s;
        if (_bb.y > _topo_corpo + 2 * _s && _bb.y < _base - _copo - 2 * _s && (_bb.y < _ly1 || _bb.y > _ly2)) {
            draw_set_alpha(0.45);
            draw_circle_color(_bxx, _bb.y, _bb.r, make_color_rgb(255, 232, 196), make_color_rgb(200, 150, 100), false);
        }
    }
    draw_set_alpha(1);
}