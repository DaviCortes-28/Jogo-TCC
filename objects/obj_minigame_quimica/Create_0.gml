randomize();
curso = "quimica";
esc = room_height / 360;

// ----- medidas da cena
bench_y = room_height * 0.78;     // fundo da bancada
front_y = room_height * 0.87;     // início da frente da bancada
bx = room_width * 0.5;            // eixo da garrafa e do tubo
base_y = room_height * 0.85;      // onde a garrafa apoia

corpo_h = 100 * esc;
ombro_h = 28 * esc;
gargalo_h = 22 * esc;
corpo_hw = 30 * esc;
gargalo_hw = 10 * esc;
corpo_topo = base_y - corpo_h;
boca_y = base_y - corpo_h - ombro_h - gargalo_h;

// ----- tubo de papelão com cartão
tubo_w = 26 * esc;
tubo_h = 78 * esc;
slot_h = 11 * esc;
card_h = 3 * esc;
tubo_base = boca_y - 3 * esc;
tubo_topo = tubo_base - tubo_h;
tubo_off = 0;
tubo_vy = 0;
card_off = 0;

// ----- régua de altura e meta (mexa aqui pra ajustar a dificuldade)
M_MAX = 3;                        // metros no topo da régua
h_max = boca_y - 12 * esc;        // pixels equivalentes a M_MAX
rx = room_width * 0.84;
meta = 0.6;                       // 60% da potência máxima = 1,8 m

// ----- interface (frente da bancada)
ui_y = room_height * 0.935;
btn_w = 150 * esc;
btn_h = 28 * esc;
btn_x1 = bx - btn_w / 2;
btn_y1 = ui_y - btn_h / 2;
btn_x2 = bx + btn_w / 2;
btn_y2 = ui_y + btn_h / 2;
med_x1 = room_width * 0.26;
med_x2 = room_width * 0.74;
med_h = 14 * esc;

// ----- pastilhas e prato
past_w = 22 * esc;
past_h = 10 * esc;
prato_x = room_width * 0.20;
prato_y = base_y - 2 * esc;
pastilhas = [];
for (var i = 0; i < 5; i++) {
    var _hx = prato_x - 50 * esc + i * 25 * esc;
    var _hy = prato_y - 1 * esc + ((i mod 2 == 0) ? 0 : 3 * esc);
    array_push(pastilhas, { x: _hx, y: _hy, hx: _hx, hy: _hy, st: 0, slot: -1, vy: 0 });
}
// st: 0 = no prato | 1 = arrastando | 2 = no tubo | 3 = voltando | 4 = sumiu

// ----- bolhas do líquido
bolhas = [];
repeat (24) {
    array_push(bolhas, {
        dx: random_range(-0.8, 0.8) * corpo_hw,
        y: random_range(corpo_topo, base_y - 14 * esc),
        v: random_range(0.15, 0.5) * esc,
        r: random_range(0.8, 2.2) * esc,
        ph: random(360)
    });
}

// ----- estado
estado = 0;        // 0 = montar | 1 = soltar (medidor) | 2 = erupção | 3 = resultado
n_tubo = 0;
arrastando = -1;
hover = -1;
btn_hover = false;
off_x = 0;
off_y = 0;
agulha = 0;
agulha_dir = 1;
agulha_v = 0.018;
precisao = 0;
potencia = 0;
venceu = false;
rotulo_prec = "";
cor_prec = c_white;
erup_t = 0;
erup_start = 16;
erup_dur = 150;
grav = 0.22 * esc;
medida = 0;
res_t = 0;
tempo = 0;
flash = 0;
tremor = 0;
espuma_nivel = 0;
poca = 0;

// ----- efeitos
particulas = [];
manchas = [];
gotejos = [];
repeat (7) {
    array_push(gotejos, {
        dx: random_range(-0.9, 0.9) * gargalo_hw,
        len: 0,
        maxlen: random_range(0.35, 1.0),
        w: random_range(2.2, 3.8) * esc,
        vel: random_range(0.35, 0.8)
    });
}
blob = [];
repeat (11) {
    array_push(blob, {
        dx: random_range(-1, 1) * 13 * esc,
        dy: random_range(-1, 0.4) * 9 * esc,
        r: random_range(5, 10) * esc
    });
}