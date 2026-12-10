var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_alpha(1);
draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// título
draw_set_color(c_white);
draw_text(_gw * 0.5, _gh * 0.07, "SOLDA");

if (estado == 0) {
    draw_set_color(c_yellow);
    draw_text(_gw * 0.5, _gh * 0.14, "Segure o botão esquerdo e mantenha o maçarico dentro do círculo");
    draw_set_color(c_white);
    draw_text_transformed(_gw * 0.5, _gh * 0.5, string(ceil(intro_t / game_get_speed(gamespeed_fps))), 2, 2, 0);
}

if (estado == 2) {
    draw_set_alpha(0.7);
    draw_set_color(c_black);
    draw_rectangle(_gw * 0.2, _gh * 0.36, _gw * 0.8, _gh * 0.66, false);
    draw_set_alpha(1);

    if (venceu) {
        draw_set_color(c_lime);
        draw_text(_gw * 0.5, _gh * 0.43, "Solda perfeita!");
        draw_set_color(c_white);
        draw_text(_gw * 0.5, _gh * 0.52, string(round(cobertura * 100)) + "% da emenda soldada");
        draw_text(_gw * 0.5, _gh * 0.60, "Você dominou a soldagem!");
    } else {
        draw_set_color(c_red);
        draw_text(_gw * 0.5, _gh * 0.43, "A solda falhou...");
        draw_set_color(c_white);
        draw_text(_gw * 0.5, _gh * 0.52, string(round(cobertura * 100)) + "% soldado (meta: " + string(round(meta * 100)) + "%)");
        draw_set_color(c_yellow);
        draw_text(_gw * 0.5, _gh * 0.60, "Clique para tentar de novo");
    }
}

// barra de qualidade da solda
if (estado >= 1) {
    var _bx = _gw * 0.2;
    var _bw = _gw * 0.6;
    var _by = _gh * 0.90;
    var _bh = _gh * 0.03;

    draw_set_color(c_dkgray);
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
    draw_set_color(cobertura_viva >= meta ? c_lime : c_orange);
    draw_rectangle(_bx, _by, _bx + _bw * cobertura_viva, _by + _bh, false);
    draw_set_color(c_white);
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);
    draw_line(_bx + _bw * meta, _by - _bh * 0.4, _bx + _bw * meta, _by + _bh * 1.4);
}

draw_set_color(c_gray);
draw_text(_gw * 0.5, _gh * 0.96, "[Esc] sair");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);