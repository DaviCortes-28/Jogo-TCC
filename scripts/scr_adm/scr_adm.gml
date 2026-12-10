// caixa de papelão em 3/4 (frente, topo e lateral). O texto é desenhado no GUI.
// Convenção do rótulo: centro em (x, y + 0.12 * h), largura útil de 0.82 * w
function caixa_desenhar(_x, _y, _w, _h, _a) {
    var _k = _w / 70;
    var _x1 = _x - _w / 2;
    var _y1 = _y - _h / 2;
    var _x2 = _x + _w / 2;
    var _y2 = _y + _h / 2;
    var _dx = 8 * _k;
    var _dy = 6 * _k;
    var _cl = make_color_rgb(150, 106, 60);
    var _ct = make_color_rgb(232, 192, 134);
    var _fita = make_color_rgb(240, 222, 172);
    var _f1 = make_color_rgb(216, 166, 106);
    var _f2 = make_color_rgb(178, 130, 78);

    // lateral direita
    draw_primitive_begin(pr_trianglefan);
    draw_vertex_color(_x2, _y1, _cl, _a);
    draw_vertex_color(_x2 + _dx, _y1 - _dy, _cl, _a);
    draw_vertex_color(_x2 + _dx, _y2 - _dy, _cl, _a);
    draw_vertex_color(_x2, _y2, _cl, _a);
    draw_primitive_end();
    // topo
    draw_primitive_begin(pr_trianglefan);
    draw_vertex_color(_x1, _y1, _ct, _a);
    draw_vertex_color(_x1 + _dx, _y1 - _dy, _ct, _a);
    draw_vertex_color(_x2 + _dx, _y1 - _dy, _ct, _a);
    draw_vertex_color(_x2, _y1, _ct, _a);
    draw_primitive_end();
    // fita no topo
    draw_primitive_begin(pr_trianglefan);
    draw_vertex_color(_x - 6 * _k, _y1, _fita, _a);
    draw_vertex_color(_x - 6 * _k + _dx, _y1 - _dy, _fita, _a);
    draw_vertex_color(_x + 6 * _k + _dx, _y1 - _dy, _fita, _a);
    draw_vertex_color(_x + 6 * _k, _y1, _fita, _a);
    draw_primitive_end();

    draw_set_alpha(_a);
    // frente
    draw_rectangle_color(_x1, _y1, _x2, _y2, _f1, _f1, _f2, _f2, false);
    draw_set_color(_fita);
    draw_rectangle(_x - 6 * _k, _y1, _x + 6 * _k, _y1 + 9 * _k, false);
    // etiqueta
    var _lx1 = _x1 + 0.09 * _w;
    var _lx2 = _x2 - 0.09 * _w;
    var _ly1 = _y1 + 0.36 * _h;
    var _ly2 = _y2 - 0.12 * _h;
    draw_set_color(make_color_rgb(250, 248, 240));
    draw_rectangle(_lx1, _ly1, _lx2, _ly2, false);
    draw_set_color(make_color_rgb(150, 120, 84));
    draw_rectangle(_lx1, _ly1, _lx2, _ly2, true);
    // contorno
    draw_set_color(make_color_rgb(110, 76, 40));
    draw_rectangle(_x1, _y1, _x2, _y2, true);
    draw_set_alpha(1);
}

// ícones brancos dos setores (0 = Financeiro, 1 = RH, 2 = Marketing, 3 = Logística)
function setor_icone_desenhar(_i, _x, _y, _s) {
    draw_set_color(c_white);
    switch (_i) {
        case 0:   // gráfico de barras
            draw_rectangle(_x - 8 * _s, _y + 7 * _s - 6 * _s, _x - 4 * _s, _y + 7 * _s, false);
            draw_rectangle(_x - 2 * _s, _y + 7 * _s - 10 * _s, _x + 2 * _s, _y + 7 * _s, false);
            draw_rectangle(_x + 4 * _s, _y + 7 * _s - 15 * _s, _x + 8 * _s, _y + 7 * _s, false);
            break;
        case 1:   // pessoa
            draw_circle(_x, _y - 4 * _s, 4 * _s, false);
            draw_roundrect_ext(_x - 7 * _s, _y + 1 * _s, _x + 7 * _s, _y + 9 * _s, 6 * _s, 6 * _s, false);
            break;
        case 2:   // megafone
            draw_triangle(_x - 7 * _s, _y - 3 * _s, _x - 7 * _s, _y + 3 * _s, _x + 6 * _s, _y + 8 * _s, false);
            draw_triangle(_x - 7 * _s, _y - 3 * _s, _x + 6 * _s, _y + 8 * _s, _x + 6 * _s, _y - 8 * _s, false);
            draw_rectangle(_x - 6 * _s, _y + 3 * _s, _x - 3 * _s, _y + 8 * _s, false);
            draw_line_width(_x + 8 * _s, _y - 3 * _s, _x + 11 * _s, _y - 5 * _s, max(1, _s));
            draw_line_width(_x + 8 * _s, _y, _x + 12 * _s, _y, max(1, _s));
            draw_line_width(_x + 8 * _s, _y + 3 * _s, _x + 11 * _s, _y + 5 * _s, max(1, _s));
            break;
        case 3:   // caminhão
            draw_rectangle(_x - 10 * _s, _y - 6 * _s, _x + 2 * _s, _y + 4 * _s, false);
            draw_rectangle(_x + 3 * _s, _y - 2 * _s, _x + 10 * _s, _y + 4 * _s, false);
            draw_circle(_x - 6 * _s, _y + 6 * _s, 2.4 * _s, false);
            draw_circle(_x + 6 * _s, _y + 6 * _s, 2.4 * _s, false);
            break;
    }
}

function coracao_desenhar(_x, _y, _r, _cor) {
    draw_set_color(_cor);
    draw_circle(_x - _r * 0.5, _y - _r * 0.25, _r * 0.55, false);
    draw_circle(_x + _r * 0.5, _y - _r * 0.25, _r * 0.55, false);
    draw_triangle(_x - _r * 1.02, _y - _r * 0.05, _x + _r * 1.02, _y - _r * 0.05, _x, _y + _r * 1.05, false);
}

function estrela_desenhar(_x, _y, _r, _cor) {
    draw_set_color(_cor);
    draw_primitive_begin(pr_trianglefan);
    draw_vertex(_x, _y);
    for (var i = 0; i <= 10; i++) {
        var _rr = (i mod 2 == 0) ? _r : _r * 0.45;
        var _a = 90 + i * 36;
        draw_vertex(_x + lengthdir_x(_rr, _a), _y + lengthdir_y(_rr, _a));
    }
    draw_primitive_end();
}