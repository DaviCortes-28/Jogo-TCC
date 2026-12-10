var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _kx = _gw / room_width;
var _ky = _gh / room_height;
var _kg = _gh / 360;
var _fps = game_get_speed(gamespeed_fps);
var _bt = zona_y1 + 40 * esc;

draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_alpha(1);

// ----- topo: título, pontos, combo, vidas
draw_set_color(make_color_rgb(24, 40, 80));
draw_text(_gw * 0.5, _gh * 0.04, "CENTRAL DE DISTRIBUIÇÃO");

draw_set_halign(fa_left);
draw_set_color(make_color_rgb(40, 56, 96));
draw_text(_gw * 0.03, _gh * 0.04, "Pontos: " + string(pontos));
if (combo >= 2) {
    draw_set_color(make_color_rgb(220, 120, 20));
    draw_text(_gw * 0.03, _gh * 0.095, "COMBO x" + string(combo));
}
draw_set_halign(fa_right);
draw_set_color(make_color_rgb(90, 100, 124));
draw_text_transformed(_gw * 0.97, _gh * 0.095, "[Esc] sair", 0.7, 0.7, 0);
draw_set_halign(fa_center);

for (var i = 0; i < 3; i++) {
    coracao_desenhar(_gw * 0.84 + i * 30 * _kg, _gh * 0.04, 9 * _kg, (i < vidas) ? make_color_rgb(228, 58, 74) : make_color_rgb(150, 156, 170));
}

if (estado < 2) {
    draw_set_color(make_color_rgb(40, 56, 96));
    draw_text(_gw * 0.5, _gh * 0.095, "Arraste cada caixa para o setor certo");
    draw_set_color(make_color_rgb(90, 100, 124));
    draw_text_transformed(_gw * 0.5, _gh * 0.145, "Caixas: " + string(certas + perdidas) + " / " + string(total), 0.8, 0.8, 0);
}

// ----- nome e contador de cada setor
for (var s = 0; s < 4; s++) {
    var _xs = bin_x[s] * _kx;
    var _nm = setores[s].nome;
    var _kn = min(0.8, (bin_w * 0.84 * 0.84 * _kx) / max(1, string_width(_nm)));
    draw_set_color(setores[s].escuro);
    draw_text_transformed(_xs, (_bt + 75 * esc) * _ky, _nm, _kn, _kn, 0);
    draw_text_transformed(_xs, (_bt + 112 * esc) * _ky, string(bin_cont[s]), 0.8, 0.8, 0);
}

// ----- item escrito em cada caixa
for (var i = 0; i < array_length(caixas); i++) {
    var _c = caixas[i];
    if (_c.alpha <= 0.15) continue;
    var _cw = _c.w * _c.sc;
    var _ch = _c.h * _c.sc;
    var _k2 = min(0.7, (_cw * 0.8 * _kx) / max(1, string_width(_c.item)));
    draw_set_alpha(_c.alpha);
    draw_set_color(make_color_rgb(50, 36, 22));
    draw_text_transformed(_c.x * _kx, (_c.y + 0.12 * _ch) * _ky, _c.item, _k2, _k2, 0);
}
draw_set_alpha(1);

// ----- pontos flutuantes
for (var i = 0; i < array_length(textos); i++) {
    var _tx = textos[i];
    draw_set_alpha(1 - _tx.t / 50);
    draw_set_color(c_black);
    draw_text_transformed(_tx.x * _kx + 2, _tx.y * _ky + 2, _tx.txt, 1.2, 1.2, 0);
    draw_set_color(_tx.cor);
    draw_text_transformed(_tx.x * _kx, _tx.y * _ky, _tx.txt, 1.2, 1.2, 0);
}
draw_set_alpha(1);

// ----- aviso de erro (diz de qual setor é o item)
if (msg_t > 0 && estado < 2) {
    var _mw = min(1, (_gw * 0.88) / max(1, string_width(msg)));
    draw_set_alpha(0.8);
    draw_set_color(make_color_rgb(40, 20, 20));
    draw_roundrect_ext(_gw * 0.04, _gh * 0.435, _gw * 0.96, _gh * 0.505, 10, 10, false);
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(255, 170, 70));
    draw_text_transformed(_gw * 0.5, _gh * 0.47, msg, _mw, _mw, 0);
}

// ----- contagem inicial
if (estado == 0) {
    var _n = string(max(1, ceil(intro_t / _fps)));
    draw_set_color(c_black);
    draw_text_transformed(_gw * 0.5 + 3, _gh * 0.46 + 3, _n, 2.5, 2.5, 0);
    draw_set_color(c_white);
    draw_text_transformed(_gw * 0.5, _gh * 0.46, _n, 2.5, 2.5, 0);
}

// ----- resultado
if (estado == 2 && res_t > 20) {
    draw_set_alpha(0.86);
    draw_set_color(make_color_rgb(14, 22, 42));
    draw_roundrect_ext(_gw * 0.14, _gh * 0.12, _gw * 0.86, _gh * 0.90, 16, 16, false);
    draw_set_alpha(1);
    draw_set_color(venceu ? make_color_rgb(46, 168, 98) : make_color_rgb(230, 70, 70));
    draw_roundrect_ext(_gw * 0.14, _gh * 0.12, _gw * 0.86, _gh * 0.90, 16, 16, true);

    draw_set_color(venceu ? c_lime : c_red);
    draw_text(_gw * 0.5, _gh * 0.19, venceu ? "TUDO NO LUGAR!" : "A EMPRESA ENTROU EM CRISE...");

    // uma estrela por coração que sobrou
    for (var i = 0; i < 3; i++) {
        var _on = venceu && (i < vidas);
        estrela_desenhar(_gw * 0.5 + (i - 1) * 46 * _kg, _gh * 0.30, 16 * _kg, _on ? make_color_rgb(255, 214, 64) : make_color_rgb(70, 78, 98));
    }

    draw_set_color(c_white);
    draw_text(_gw * 0.5, _gh * 0.41, "Caixas no setor certo: " + string(certas) + " de " + string(total));
    draw_set_color(make_color_rgb(190, 200, 214));
    draw_text_transformed(_gw * 0.5, _gh * 0.48, "Pontos: " + string(pontos) + "   |   Melhor combo: x" + string(melhor_combo), 0.8, 0.8, 0);

    var _expl = venceu
        ? "Cada setor cuida de uma área da empresa: o Financeiro controla o dinheiro, o RH cuida das pessoas, o Marketing divulga a marca e a Logística movimenta os produtos. Quem administra precisa saber organizar tudo isso!"
        : "Dica: Financeiro = dinheiro e impostos. RH = pessoas e contratações. Marketing = divulgação e marca. Logística = estoque e entrega.";
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    draw_text_ext_transformed(_gw * 0.5, _gh * 0.55, _expl, -1, (_gw * 0.64) / 0.78, 0.78, 0.78, 0);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);
    draw_text(_gw * 0.5, _gh * 0.84, venceu ? "Clique para continuar" : "Clique para tentar de novo");
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);