if (keyboard_check_pressed(vk_escape)) {
    minigame_concluir(curso, false);
    exit;
}

var _mx = mouse_x;
var _my = mouse_y;
var _hov = false;
tempo++;

if (msg_t > 0) msg_t--;
if (flash_err > 0) flash_err = max(0, flash_err - 0.05);
for (var i = 0; i < 4; i++) {
    if (bin_pulso[i] > 0) bin_pulso[i] = max(0, bin_pulso[i] - 0.06);
    if (bin_tremor[i] > 0) bin_tremor[i]--;
}
esteira_off += esteira_v;
if (esteira_off >= 24 * esc) esteira_off -= 24 * esc;

// ----- contagem inicial
if (estado == 0) {
    intro_t--;
    if (intro_t <= 0) estado = 1;
}

// ----- jogando: velocidade, novas caixas e pegar caixa
if (estado == 1) {
    esteira_v = (1.0 + 0.45 * n_spawn / total) * esc;

    spawn_t--;
    if (spawn_t <= 0 && n_spawn < total) {
        var _inf = fila[n_spawn];
        var _ry = esteira_y - cx_h / 2 - 1 * esc;
        array_push(caixas, {
            x: -cx_w, y: _ry, vx: -cx_w, ry: _ry, w: cx_w, h: cx_h,
            setor: _inf.setor, item: _inf.item,
            st: 0, sx: 0, sy: 0, t: 0, vy: 0, bin: 0, alpha: 1, sc: 1, hover: false
        });
        n_spawn++;
        spawn_t = spawn_gap;
    }

    for (var i = 0; i < array_length(caixas); i++) caixas[i].hover = false;
    if (is_undefined(arrastando)) {
        for (var i = array_length(caixas) - 1; i >= 0; i--) {
            var _cb = caixas[i];
            if (_cb.st == 0 && point_in_rectangle(_mx, _my, _cb.x - _cb.w / 2, _cb.y - _cb.h / 2, _cb.x + _cb.w / 2, _cb.y + _cb.h / 2)) {
                _cb.hover = true;
                _hov = true;
                if (mouse_check_button_pressed(mb_left)) {
                    arrastando = _cb;
                    _cb.st = 1;
                    off_x = _cb.x - _mx;
                    off_y = _cb.y - _my;
                }
                break;
            }
        }
    }
}

// ----- movimento das caixas
if (estado >= 1) {
    for (var i = array_length(caixas) - 1; i >= 0; i--) {
        var _b = caixas[i];
        if (estado == 2 && (_b.st == 0 || _b.st == 1 || _b.st == 3)) continue;

        switch (_b.st) {
            case 0: {   // na esteira
                _b.x += esteira_v;
                _b.vx = _b.x;
                if (_b.x - _b.w / 2 > room_width) perder_caixa(_b);
                break;
            }
            case 1: {   // na mão do jogador
                _b.vx += esteira_v;
                _b.sc = 1.1;
                _b.x = _mx + off_x;
                _b.y = _my + off_y;
                if (mouse_check_button_released(mb_left)) {
                    arrastando = undefined;
                    var _alvo = -1;
                    for (var s = 0; s < 4; s++) {
                        if (point_in_rectangle(_b.x, _b.y, bin_x[s] - bin_w * 0.62, zona_y1, bin_x[s] + bin_w * 0.62, zona_y2)) _alvo = s;
                    }
                    if (_alvo == -1) _b.st = 3;
                    else if (_alvo == _b.setor) acertar_caixa(_b, _alvo);
                    else errar_caixa(_b, _alvo);
                }
                break;
            }
            case 2: {   // entrando na caixa do setor
                _b.t += 0.07;
                var _tt = min(1, _b.t);
                _b.x = lerp(_b.sx, bin_x[_b.bin], _tt);
                _b.y = lerp(_b.sy, zona_y1 + 70 * esc, _tt * _tt);
                _b.alpha = 1 - _tt * _tt;
                _b.sc = 1.1 - 0.55 * _tt;
                if (_b.t >= 1) _b.st = 5;
                break;
            }
            case 3: {   // voltando pra esteira
                _b.vx += esteira_v;
                _b.sc = lerp(_b.sc, 1, 0.3);
                _b.x = lerp(_b.x, _b.vx, 0.25);
                _b.y = lerp(_b.y, _b.ry, 0.25);
                if (_b.vx - _b.w / 2 > room_width) {
                    perder_caixa(_b);
                }
                else if (abs(_b.x - _b.vx) < 8 * esc && abs(_b.y - _b.ry) < 3 * esc) {
                    _b.st = 0;
                    _b.sc = 1;
                    _b.x = _b.vx;
                    _b.y = _b.ry;
                }
                break;
            }
            case 4: {   // caiu da esteira
                _b.vy += 0.5 * esc;
                _b.y += _b.vy;
                _b.x += esteira_v * 0.6;
                if (_b.y > room_height + 40 * esc) _b.st = 5;
                break;
            }
        }
        if (_b.st == 5) array_delete(caixas, i, 1);
    }
}

// ----- resultado
if (estado == 2) {
    res_t++;
    if (res_t > 50 && mouse_check_button_pressed(mb_left)) {
        if (venceu) minigame_concluir(curso, true);
        else room_restart();
    }
}

// ----- efeitos
for (var i = array_length(confetes) - 1; i >= 0; i--) {
    var _cf = confetes[i];
    _cf.x += _cf.vx;
    _cf.y += _cf.vy;
    _cf.vy += 0.16 * esc;
    _cf.vx *= 0.98;
    _cf.vida--;
    if (_cf.vida <= 0) array_delete(confetes, i, 1);
}
for (var i = array_length(textos) - 1; i >= 0; i--) {
    var _tx = textos[i];
    _tx.y -= 0.5 * esc;
    _tx.t++;
    if (_tx.t > 50) array_delete(textos, i, 1);
}

// ----- cursor
if (!is_undefined(arrastando)) window_set_cursor(cr_drag);
else if (_hov || estado == 2) window_set_cursor(cr_handpoint);
else window_set_cursor(cr_default);