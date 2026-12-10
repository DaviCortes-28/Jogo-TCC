randomize();
curso = "informatica";
esc = room_height / 360;   // escala conforme o tamanho da room

// ----- placa-mãe
bx1 = room_width * 0.05;
by1 = room_height * 0.07;
bx2 = room_width * 0.95;
by2 = room_height * 0.66;
bw = bx2 - bx1;
bh = by2 - by1;

// posiciona qualquer coisa em fração da placa (0 a 1)
placa_x = function(_f) { return bx1 + bw * _f; };
placa_y = function(_f) { return by1 + bh * _f; };

// ----- soquete da CPU
sock_cx = placa_x(0.40);
sock_cy = placa_y(0.46);
cav_w = 44 * esc;       // cavidade escura (mesmo tamanho da CPU)
frame_w = 62 * esc;     // moldura de metal
snap = 36 * esc;        // distância máxima pra "encaixar"

// ----- trilhas da placa
tracos = [];
for (var k = 0; k < 8; k++) {   // soquete -> slots de RAM
    var _y = sock_cy - frame_w * 0.4 + k * (frame_w * 0.8 / 7);
    var _xa = sock_cx + frame_w * 0.5;
    var _xb = placa_x(0.52);
    var _jog = (k - 3.5) * 2.2 * esc;
    array_push(tracos, [_xa, _y, _xb, _y]);
    array_push(tracos, [_xb, _y, _xb + 10 * esc, _y + _jog]);
    array_push(tracos, [_xb + 10 * esc, _y + _jog, placa_x(0.60), _y + _jog]);
}
for (var k = 0; k < 6; k++) {   // soquete -> chipset
    var _x = sock_cx - frame_w * 0.3 + k * (frame_w * 0.6 / 5);
    var _ya = sock_cy + frame_w * 0.5;
    var _yb = placa_y(0.66);
    var _dx = (k - 2.5) * 3 * esc;
    array_push(tracos, [_x, _ya, _x, _yb]);
    array_push(tracos, [_x, _yb, _x + _dx, _yb + 10 * esc]);
    array_push(tracos, [_x + _dx, _yb + 10 * esc, _x + _dx, placa_y(0.74)]);
}
repeat (30) {   // trilhas decorativas
    var _x = random_range(placa_x(0.04), placa_x(0.96));
    var _y = random_range(placa_y(0.04), placa_y(0.96));
    var _d = choose(0, 45, 90, 135);
    var _l = random_range(14, 50) * esc;
    var _x2 = clamp(_x + lengthdir_x(_l, _d), bx1 + 4 * esc, bx2 - 4 * esc);
    var _y2 = clamp(_y + lengthdir_y(_l, _d), by1 + 4 * esc, by2 - 4 * esc);
    var _x3 = clamp(_x2 + lengthdir_x(_l * 0.6, _d + 45), bx1 + 4 * esc, bx2 - 4 * esc);
    var _y3 = clamp(_y2 + lengthdir_y(_l * 0.6, _d + 45), by1 + 4 * esc, by2 - 4 * esc);
    array_push(tracos, [_x, _y, _x2, _y2]);
    array_push(tracos, [_x2, _y2, _x3, _y3]);
}

// ----- bandeja de peças
tray_x1 = room_width * 0.05;
tray_x2 = room_width * 0.95;
tray_y1 = room_height * 0.75;
tray_y2 = room_height * 0.97;

ordem = [0, 1, 2, 3];
for (var i = array_length(ordem) - 1; i > 0; i--) {   // embaralha
    var _j = irandom(i);
    var _t = ordem[i];
    ordem[i] = ordem[_j];
    ordem[_j] = _t;
}
pecas = [];
for (var i = 0; i < 4; i++) {
    var _tam = peca_tam(ordem[i]);
    var _hx = tray_x1 + (tray_x2 - tray_x1) * (i + 0.5) / 4;
    var _hy = (tray_y1 + tray_y2) / 2;
    array_push(pecas, {
        tipo: ordem[i],
        w: _tam[0] * esc, h: _tam[1] * esc,
        hx: _hx, hy: _hy,
        x: _hx, y: _hy,
        voltando: false
    });
}

// ----- estado
estado = 0;       // 0 = jogando, 1 = encaixando, 2 = concluído
arrastando = -1;
hover = -1;
off_x = 0;
off_y = 0;
peca_ok = undefined;
erros = 0;
msg_padrao = "Arraste a peça certa para o espaço escuro da placa.";
msg = msg_padrao;
msg_t = 0;
shake_t = 0;
flash_t = 0;
fim_t = 0;
leds = 0;
particulas = [];

// ----- etiquetas impressas na placa (se ficarem grandes, diminua esc_rot)
rotulos = true;
esc_rot = 0.4;