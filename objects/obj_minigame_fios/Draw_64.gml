var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_color(c_white);
draw_text(_gw * 0.5, _gh * 0.15, concluido ? "Conectado!" : "Ligue os fios da mesma cor");

draw_set_color(c_gray);
draw_text(_gw * 0.5, _gh * 0.88, "[Esc] sair");

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);