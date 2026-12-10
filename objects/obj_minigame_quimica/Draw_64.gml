var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _kx = _gw / room_width;
var _ky = _gh / room_height;
var _fps = game_get_speed(gamespeed_fps);

draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);

// título e saída
draw_set_color(make_color_rgb(24, 48, 72));
draw_text(_gw * 0.5, _gh * 0.04, "EXPERIMENTO: ERUPÇÃO");
draw_set_halign(fa_right);
draw_set_color(make_color_rgb(70, 90, 110));
draw_text(_gw * 0.97, _gh * 0.04, "[Esc] sair");
draw_set_halign(fa_center);

// instrução
var _instr = "";
if (estado == 0) _instr = "Arraste as pastilhas para o tubo. Mais pastilhas, mais pressão!";
else if (estado == 1) _instr = "Clique quando a agulha estiver no verde para soltar todas juntas!";
draw_set_color(make_color_rgb(30, 60, 96));
draw_text(_gw * 0.5, _gh * 0.095, _instr);

// rótulos da régua
draw_set_halign(fa_right);
draw_set_color(make_color_rgb(24, 48, 72));
for (var _m = 0; _m <= M_MAX; _m++) {
    var _yy = (boca_y - (_m / M_MAX) * h_max) * _ky;
    draw_text_transformed((rx - 20 * esc) * _kx, _yy, string(_m) + " m", 0.75, 0.75, 0);
}
draw_set_halign(fa_left);
var _mt = "META " + metros_txt(meta * M_MAX) + " m";
var _avail = _gw - (rx + 20 * esc) * _kx - 8;
var _mk = min(0.75, _avail / max(1, string_width(_mt)));
draw_set_color(make_color_rgb(210, 40, 40));
draw_text_transformed((rx + 20 * esc) * _kx, (boca_y - meta * h_max) * _ky, _mt, _mk, _mk, 0);
draw_set_halign(fa_center);

// faixa da bancada
draw_set_color(c_white);
if (estado == 0) {
    draw_set_halign(fa_left);
    draw_text(_gw * 0.05, ui_y * _ky, "Tubo: " + string(n_tubo) + "/5");
    draw_set_halign(fa_center);
    draw_set_color((n_tubo > 0) ? c_white : make_color_rgb(200, 204, 214));
    draw_text(bx * _kx, ui_y * _ky, (n_tubo > 0) ? "PRONTO!" : "Coloque pastilhas");
}
else {
    draw_set_color(make_color_rgb(200, 204, 214));
    draw_text_transformed(med_x1 * _kx, (ui_y + 15 * esc) * _ky, "fraco", 0.6, 0.6, 0);
    draw_text_transformed(med_x2 * _kx, (ui_y + 15 * esc) * _ky, "fraco", 0.6, 0.6, 0);
    draw_text_transformed(bx * _kx, (ui_y + 15 * esc) * _ky, "perfeito", 0.6, 0.6, 0);
    if (estado == 1 && abs(agulha - 0.5) < 0.1) {
        draw_set_color(c_lime);
        draw_text(bx * _kx, (ui_y - 17 * esc) * _ky, "AGORA!");
    }
}

// avaliação do solte
if (estado == 2 && erup_t < 110) {
    var _pulso = 1.5 + 0.2 * sin(erup_t * 0.4);
    draw_set_color(c_black);
    draw_text_transformed(_gw * 0.5 + 3, _gh * 0.30 + 3, rotulo_prec, _pulso, _pulso, 0);
    draw_set_color(cor_prec);
    draw_text_transformed(_gw * 0.5, _gh * 0.30, rotulo_prec, _pulso, _pulso, 0);
}

// painel de resultado
if (estado == 3 && res_t > 20) {
    draw_set_alpha(0.82);
    draw_set_color(make_color_rgb(14, 22, 36));
    draw_roundrect_ext(_gw * 0.17, _gh * 0.2, _gw * 0.83, _gh * 0.8, 16, 16, false);
    draw_set_alpha(1);
    draw_set_color(venceu ? make_color_rgb(40, 190, 110) : make_color_rgb(230, 70, 70));
    draw_roundrect_ext(_gw * 0.17, _gh * 0.2, _gw * 0.83, _gh * 0.8, 16, 16, true);

    draw_set_color(venceu ? c_lime : c_red);
    draw_text(_gw * 0.5, _gh * 0.28, venceu ? "EXPERIMENTO CONCLUÍDO!" : "A ERUPÇÃO FOI FRACA...");
    draw_set_color(c_white);
    draw_text(_gw * 0.5, _gh * 0.37, "Altura do gêiser: " + metros_txt(medida) + " m");
    draw_set_color(make_color_rgb(190, 200, 214));
    draw_text_transformed(_gw * 0.5, _gh * 0.44, "Meta: " + metros_txt(meta * M_MAX) + " m   |   Pastilhas: " + string(n_tubo) + "   |   Precisão: " + string(round(precisao * 100)) + "%", 0.8, 0.8, 0);

    var _expl = venceu
        ? "Por que funciona? O gás CO2 dissolvido no refrigerante escapa de uma vez ao encontrar a superfície rugosa das pastilhas. É um fenômeno físico: nenhuma substância nova é formada. Segurança: faça este experimento ao ar livre e com óculos de proteção."
        : "Dica: use 4 ou 5 pastilhas e solte todas de uma vez, com a agulha no verde. Quanto mais rápido elas caem juntas, maior a quantidade de gás liberada.";
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    draw_text_ext_transformed(_gw * 0.5, _gh * 0.50, _expl, -1, (_gw * 0.58) / 0.78, 0.78, 0.78, 0);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);
    draw_text(_gw * 0.5, _gh * 0.74, venceu ? "Clique para continuar" : "Clique para tentar de novo");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);