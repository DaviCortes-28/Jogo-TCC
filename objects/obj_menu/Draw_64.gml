var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _s = _h / 360;   // escala proporcional à tela

// fundo
draw_set_color(make_color_rgb(20, 20, 40));
draw_rectangle(0, 0, _w, _h, false);

draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

if (tela == "menu") {
    // título flutuando de leve
    var _oscila = sin(current_time / 400) * 4 * _s;
    draw_set_color(c_yellow);
    draw_text_transformed(_w / 2, _h * 0.25 + _oscila, "NOME DO JOGO", _s * 2, _s * 2, 0);

    // opções
    var _txt;
    for (var i = 0; i < array_length(opcoes); i++) {
        if (i == selecionado) {
            draw_set_color(c_white);
            _txt = "> " + opcoes[i] + " <";
        } else {
            draw_set_color(c_gray);
            _txt = opcoes[i];
        }
        draw_text_transformed(_w / 2, _h * 0.55 + i * 30 * _s, _txt, _s, _s, 0);
    }

    draw_set_color(c_dkgray);
    draw_text_transformed(_w / 2, _h * 0.93, "[W/S] mover   [E] confirmar", _s * 0.6, _s * 0.6, 0);
}
else if (tela == "creditos") {
    draw_set_color(c_yellow);
    draw_text_transformed(_w / 2, _h * 0.12, "Créditos", _s * 1.5, _s * 1.5, 0);

    draw_set_color(c_white);
    for (var i = 0; i < array_length(creditos); i++) {
        draw_text_transformed(_w / 2, _h * 0.3 + i * 22 * _s, creditos[i], _s * 0.8, _s * 0.8, 0);
    }

    draw_set_color(c_dkgray);
    draw_text_transformed(_w / 2, _h * 0.93, "[E] voltar", _s * 0.6, _s * 0.6, 0);
}

// devolve o estado padrão, senão o resto do jogo herda o alinhamento centralizado
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);