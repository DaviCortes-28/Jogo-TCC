if (dialogo_ativo) {
    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

draw_set_font(fnt_dialogo);

draw_set_color(c_yellow);
draw_text_transformed(_gui_w * 0.05, _gui_h * 0.05, npc_nome, escala_texto, escala_texto, 0);

draw_set_color(c_white);
draw_text_ext_transformed(_gui_w * 0.05, _gui_h * 0.12, frases[frase_atual], -1, (_gui_w * 0.85) / escala_texto, escala_texto, escala_texto, 0);

draw_set_color(c_dkgray);
draw_text_transformed(_gui_w * 0.9, _gui_h * 0.9, "[E]", escala_texto, escala_texto, 0);

}