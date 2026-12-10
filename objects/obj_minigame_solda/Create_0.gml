randomize();
curso = "mecanica";
esc = room_height / 360;   // escala dos efeitos conforme o tamanho da room

// ----- caminho da solda (a emenda entre as duas chapas)
N = 240;
px = array_create(N);
py = array_create(N);
var _ybase = room_height * 0.5;
var _amp = room_height * 0.10;
for (var i = 0; i < N; i++) {
    var _t = i / (N - 1);
    px[i] = room_width * _t;
    py[i] = _ybase + sin(_t * pi * 3) * _amp + sin(_t * pi * 8) * _amp * 0.12;
}
i_ini = floor(N * 0.12);   // onde a solda começa
i_fim = floor(N * 0.88);   // onde termina
gap = max(2, room_height * 0.012);   // largura do vão da emenda

// ----- cordão de solda
bead_r = room_height * 0.024;
weld_ok = array_create(N, false);
heat = array_create(N, 0);
rip_x = array_create(N, 0);
rip_y = array_create(N, 0);
rip_s = array_create(N, 1);
for (var i = 0; i < N; i++) {
    rip_x[i] = random_range(-1, 1) * bead_r * 0.25;
    rip_y[i] = random_range(-1, 1) * bead_r * 0.35;
    rip_s[i] = random_range(0.8, 1.1);
}

// ----- ajustar dificuldade
raio = room_height * 0.075;                          // tamanho do círculo
dur = 7 * game_get_speed(gamespeed_fps);             // duração em frames (7 s)
vel_prog = (i_fim - i_ini) / dur;
meta = 0.8;                                          // 80% pra vencer
prog = i_ini;
cx = px[i_ini];
cy = py[i_ini];

// ----- estado
estado = 0;      // 0 = contagem, 1 = soldando, 2 = resultado
intro_t = 3 * game_get_speed(gamespeed_fps);
res_t = 0;
arco = false;
dentro = false;
bom = false;
escuro = 0;
cobertura_viva = 0;
cobertura = 0;
venceu = false;

// ----- efeitos
faiscas = [];
fumaca = [];

// ----- detalhes das chapas (gerados uma vez só)
arranhoes = [];
repeat (60) {
    var _x = random(room_width);
    var _i = clamp(round(_x / room_width * (N - 1)), 0, N - 1);
    array_push(arranhoes, {
        x: _x,
        y: py[_i] + choose(-1, 1) * random_range(room_height * 0.05, room_height * 0.33),
        len: random_range(10, 50) * esc,
        incl: random_range(-3, 3) * esc,
        claro: choose(true, false)
    });
}
rebites = [];
rebite_r = max(2, room_height * 0.012);
for (var k = 0; k < 9; k++) {
    var _rx = room_width * (0.08 + k * 0.105);
    array_push(rebites, { x: _rx, y: room_height * 0.07 });
    array_push(rebites, { x: _rx, y: room_height * 0.93 });
}

window_set_cursor(cr_none);   // esconde o mouse: o maçarico é desenhado no lugar