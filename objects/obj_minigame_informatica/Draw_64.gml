var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);

// título
draw_set_color(c_white);
draw_text(_gw * 0.5, _gh * 0.035, "MONTAGEM DO PC");

// tentativas e sair
draw_set_color(c_gray);
draw_set_halign(fa_left);
draw_text(_gw * 0.05, _gh * 0.035, "Erros: " + string(erros));
draw_set_halign(fa_right);
draw_text(_gw * 0.95, _gh * 0.035, "[Esc] sair");
draw_set_halign(fa_center);

// faixa de mensagem
draw_set_alpha(0.6);
draw_set_color(c_black);
draw_roundrect_ext(_gw * 0.04, _gh * 0.675, _gw * 0.96, _gh * 0.735, 8, 8, false);
draw_set_alpha(1);

var _txt = msg;
var _cor = c_yellow;
if (msg_t > 0) _cor = c_orange;
else if (estado == 0 && hover != -1) {
    _txt = peca_nome(pecas[hover].tipo);
    _cor = c_white;
}
if (estado == 2) {
    _txt = "CPU instalada! Ela executa as instruções dos programas.";
    _cor = c_lime;
}

// encolhe o texto se ele não couber na faixa
var _tw = string_width(_txt);
var _k = (_tw > 0) ? min(1, (_gw * 0.9) / _tw) : 1;
draw_set_color(_cor);
draw_text_transformed(_gw * 0.5, _gh * 0.705, _txt, _k, _k, 0);

// banner de sucesso
if (estado == 2 && fim_t > 20) {
    draw_set_alpha(0.75);
    draw_set_color(c_black);
    draw_roundrect_ext(_gw * 0.22, _gh * 0.095, _gw * 0.78, _gh * 0.215, 8, 8, false);
    draw_set_alpha(1);
    draw_set_color(c_lime);
    draw_text(_gw * 0.5, _gh * 0.135, "SISTEMA INICIADO!");
    draw_set_color(c_white);
    draw_text(_gw * 0.5, _gh * 0.185, "Você montou o computador!");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);