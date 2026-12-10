var _w = room_width;
var _h = room_height;

// fundo: o vão da emenda fica escuro
draw_set_alpha(1);
draw_set_color(make_color_rgb(8, 8, 12));
draw_rectangle(0, 0, _w, _h, false);

// chapas de metal (faixas que acompanham a curva da emenda)
var _c_longe = make_color_rgb(48, 52, 62);
var _c_perto = make_color_rgb(112, 118, 130);

draw_primitive_begin(pr_trianglestrip);
for (var i = 0; i < N; i++) {
    draw_vertex_color(px[i], 0, _c_longe, 1);
    draw_vertex_color(px[i], py[i] - gap, _c_perto, 1);
}
draw_primitive_end();

draw_primitive_begin(pr_trianglestrip);
for (var i = 0; i < N; i++) {
    draw_vertex_color(px[i], py[i] + gap, _c_perto, 1);
    draw_vertex_color(px[i], _h, _c_longe, 1);
}
draw_primitive_end();

// riscos no metal
draw_set_alpha(0.16);
for (var i = 0; i < array_length(arranhoes); i++) {
    var _a = arranhoes[i];
    draw_set_color(_a.claro ? c_white : c_black);
    draw_line(_a.x, _a.y, _a.x + _a.len, _a.y + _a.incl);
}

// brilho nas bordas da emenda
draw_set_alpha(0.35);
for (var i = 0; i < N - 1; i++) {
    draw_line_width_color(px[i], py[i] - gap, px[i + 1], py[i + 1] - gap, 1, c_white, c_white);
    draw_line_width_color(px[i], py[i] + gap, px[i + 1], py[i + 1] + gap, 1, c_white, c_white);
}
draw_set_alpha(1);

// rebites
for (var i = 0; i < array_length(rebites); i++) {
    var _r = rebites[i];
    draw_circle_color(_r.x, _r.y, rebite_r, make_color_rgb(150, 155, 165), make_color_rgb(40, 42, 50), false);
    draw_circle_color(_r.x - rebite_r * 0.3, _r.y - rebite_r * 0.3, rebite_r * 0.35, c_white, make_color_rgb(150, 155, 165), false);
}

// cordão de solda (laranja quente -> cinza frio)
var _fim = floor(prog);
for (var i = i_ini; i <= _fim; i++) {
    if (!weld_ok[i]) continue;
    var _cor = merge_color(make_color_rgb(110, 114, 126), make_color_rgb(255, 120, 20), heat[i]);
    var _bx = px[i] + rip_x[i];
    var _by = py[i] + rip_y[i];
    draw_circle_color(_bx, _by, bead_r * rip_s[i], _cor, _cor, false);
    if (i mod 4 == 0) {   // marcas de "escama" típicas do cordão
        draw_circle_color(_bx, _by, bead_r * rip_s[i], make_color_rgb(60, 62, 72), make_color_rgb(60, 62, 72), true);
    }
}

// ambiente escurece com o arco aceso
if (escuro > 0.01) {
    draw_set_alpha(escuro);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _w, _h, false);
    draw_set_alpha(1);
}

// brilho do metal quente (fica por cima do escurecimento)
gpu_set_blendmode(bm_add);
for (var i = i_ini; i <= _fim; i += 2) {
    if (weld_ok[i] && heat[i] > 0.25) {
        draw_set_alpha(heat[i] * 0.35);
        draw_circle_color(px[i] + rip_x[i], py[i] + rip_y[i], bead_r * 2.2, make_color_rgb(255, 110, 20), c_black, false);
    }
}
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);

// círculo-alvo
if (estado < 2) {
    var _cor_alvo = c_white;
    if (estado == 1 && arco && !dentro) _cor_alvo = c_red;
    else if (dentro) _cor_alvo = c_lime;

    var _rr = raio * (1 + 0.04 * sin(current_time / 140));
    draw_set_color(_cor_alvo);
    draw_set_alpha(0.12);
    draw_circle(cx, cy, _rr, false);
    draw_set_alpha(1);
    for (var k = 0; k < 2; k++) draw_circle_color(cx, cy, _rr - k, _cor_alvo, _cor_alvo, true);
}

// fumaça
for (var i = 0; i < array_length(fumaca); i++) {
    var _s = fumaca[i];
    draw_set_alpha(0.25 * _s.vida / _s.vida0);
    draw_circle_color(_s.x, _s.y, _s.r, make_color_rgb(150, 150, 160), make_color_rgb(150, 150, 160), false);
}
draw_set_alpha(1);

// faíscas
gpu_set_blendmode(bm_add);
for (var i = 0; i < array_length(faiscas); i++) {
    var _f = faiscas[i];
    draw_set_alpha(_f.vida / _f.vida0);
    draw_line_width_color(_f.x, _f.y, _f.x - _f.vx * 1.6, _f.y - _f.vy * 1.6, max(1, esc), _f.cor, _f.cor);
}

// luz do arco (núcleo branco, aura azulada e halo quente)
if (arco && estado == 1) {
    var _fl = random_range(0.75, 1);
    draw_set_alpha(0.9 * _fl);
    draw_circle_color(mouse_x, mouse_y, raio * 0.35 * _fl, c_white, c_black, false);
    draw_set_alpha(0.55 * _fl);
    draw_circle_color(mouse_x, mouse_y, raio * 1.1, make_color_rgb(120, 170, 255), c_black, false);
    draw_set_alpha((bom ? 0.35 : 0.12) * _fl);
    draw_circle_color(mouse_x, mouse_y, raio * 2.2, make_color_rgb(255, 150, 50), c_black, false);
}
draw_set_alpha(1);
gpu_set_blendmode(bm_normal);

// maçarico (ponta no mouse, cabo pra cima e pra direita)
var _tx = mouse_x + 30 * esc;
var _ty = mouse_y - 46 * esc;
var _ponta = arco ? make_color_rgb(255, 210, 130) : make_color_rgb(140, 140, 150);
draw_line_width_color(mouse_x, mouse_y, _tx, _ty, 5 * esc, _ponta, make_color_rgb(70, 72, 82));
draw_line_width_color(_tx, _ty, _tx + 22 * esc, _ty - 34 * esc, 9 * esc, make_color_rgb(35, 37, 45), make_color_rgb(35, 37, 45));

draw_set_color(c_white);