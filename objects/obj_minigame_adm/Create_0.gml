randomize();
curso = "adm";
esc = room_height / 360;

// ----- setores e itens (3 caixas de cada setor por partida)
setores = [
    { nome: "FINANCEIRO", cor: make_color_rgb(46, 168, 98), escuro: make_color_rgb(22, 104, 58),
      itens: ["Nota fiscal", "Boleto", "Balanço", "Orçamento", "Impostos"] },
    { nome: "RH", cor: make_color_rgb(64, 132, 230), escuro: make_color_rgb(32, 80, 158),
      itens: ["Currículo", "Contratação", "Férias", "Treinamento", "Benefícios"] },
    { nome: "MARKETING", cor: make_color_rgb(244, 156, 44), escuro: make_color_rgb(176, 98, 12),
      itens: ["Campanha", "Anúncio", "Propaganda", "Logomarca", "Pesquisa"] },
    { nome: "LOGÍSTICA", cor: make_color_rgb(156, 98, 210), escuro: make_color_rgb(98, 52, 144),
      itens: ["Estoque", "Entrega", "Frete", "Embalagem", "Transporte"] }
];

total = 12;
fila = [];
for (var s = 0; s < 4; s++) {
    var _it = array_create(5);
    array_copy(_it, 0, setores[s].itens, 0, 5);
    for (var i = 4; i > 0; i--) {
        var _j = irandom(i);
        var _tmp = _it[i];
        _it[i] = _it[_j];
        _it[_j] = _tmp;
    }
    for (var k = 0; k < 3; k++) array_push(fila, { setor: s, item: _it[k] });
}
for (var i = array_length(fila) - 1; i > 0; i--) {
    var _j2 = irandom(i);
    var _tmp2 = fila[i];
    fila[i] = fila[_j2];
    fila[_j2] = _tmp2;
}

// ----- layout
esteira_y = room_height * 0.33;      // topo da esteira (onde as caixas apoiam)
esteira_v = 1.0 * esc;
esteira_off = 0;
cx_w = 70 * esc;
cx_h = 44 * esc;

bin_w = room_width * 0.20;
zona_y1 = room_height * 0.46;
zona_y2 = room_height * 0.98;
bin_x = array_create(4);
for (var i = 0; i < 4; i++) bin_x[i] = room_width * (0.14 + i * 0.24);
bin_pulso = array_create(4, 0);
bin_tremor = array_create(4, 0);
bin_cont = array_create(4, 0);

// ----- regras 
spawn_gap = 130;      // frames entre caixas
spawn_t = 30;
vidas = 3;

// ----- estado
estado = 0;           // 0 = contagem | 1 = jogando | 2 = resultado
intro_t = 2.5 * game_get_speed(gamespeed_fps);
caixas = [];
n_spawn = 0;
certas = 0;
perdidas = 0;
combo = 0;
melhor_combo = 0;
pontos = 0;
arrastando = undefined;
off_x = 0;
off_y = 0;
msg = "";
msg_t = 0;
flash_err = 0;
venceu = false;
res_t = 0;
tempo = 0;
confetes = [];
textos = [];

// ----- ações (métodos)
confete = function(_x, _y, _cor) {
    repeat (26) {
        var _a = random_range(40, 140);
        var _v = random_range(1.5, 5) * esc;
        array_push(confetes, {
            x: _x + random_range(-20, 20) * esc, y: _y,
            vx: lengthdir_x(_v, _a), vy: lengthdir_y(_v, _a),
            cor: choose(_cor, c_white, make_color_rgb(255, 224, 110)),
            vida: irandom_range(28, 55), vida0: 55
        });
    }
};

acertar_caixa = function(_c, _s) {
    _c.st = 2;
    _c.sx = _c.x;
    _c.sy = _c.y;
    _c.t = 0;
    _c.bin = _s;
    certas++;
    bin_cont[_s] += 1;
    combo++;
    melhor_combo = max(melhor_combo, combo);
    var _ganho = 100 * min(combo, 5);
    pontos += _ganho;
    bin_pulso[_s] = 1;
    confete(bin_x[_s], zona_y1 + 40 * esc, setores[_s].cor);
    array_push(textos, { x: bin_x[_s], y: zona_y1 + 10 * esc, txt: "+" + string(_ganho), t: 0, cor: setores[_s].cor });
    if (certas + perdidas >= total) {
        estado = 2;
        venceu = (vidas > 0);
        res_t = 0;
    }
};

errar_caixa = function(_c, _s) {
    _c.st = 3;
    vidas--;
    combo = 0;
    flash_err = 1;
    bin_tremor[_s] = 22;
    msg = _c.item + " é assunto do setor " + setores[_c.setor].nome + "!";
    msg_t = 3.5 * game_get_speed(gamespeed_fps);
    if (vidas <= 0) {
        estado = 2;
        venceu = false;
        res_t = 0;
    }
};

perder_caixa = function(_c) {
    _c.st = 4;
    _c.vy = -3 * esc;
    perdidas++;
    vidas--;
    combo = 0;
    flash_err = 1;
    msg = "Caixa perdida! Fique de olho na esteira.";
    msg_t = 3 * game_get_speed(gamespeed_fps);
    if (vidas <= 0) {
        estado = 2;
        venceu = false;
        res_t = 0;
    }
    else if (certas + perdidas >= total) {
        estado = 2;
        venceu = true;
        res_t = 0;
    }
};