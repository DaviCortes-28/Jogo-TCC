if (keyboard_check_pressed(vk_escape)) {
    minigame_concluir(curso, false);
    exit;
}

var _mx = mouse_x;
var _my = mouse_y;
var _fps = game_get_speed(gamespeed_fps);

if (shake_t > 0) shake_t--;
if (flash_t > 0) flash_t--;
if (msg_t > 0) {
    msg_t--;
    if (msg_t == 0) msg = msg_padrao;
}

if (estado == 0) {

    if (arrastando == -1) {
        // peça sob o mouse
        hover = -1;
        for (var i = array_length(pecas) - 1; i >= 0; i--) {
            var _ph = pecas[i];
            if (!_ph.voltando && point_in_rectangle(_mx, _my, _ph.x - _ph.w / 2, _ph.y - _ph.h / 2, _ph.x + _ph.w / 2, _ph.y + _ph.h / 2)) {
                hover = i;
                break;
            }
        }
        if (hover != -1 && mouse_check_button_pressed(mb_left)) {
            arrastando = hover;
            off_x = pecas[hover].x - _mx;
            off_y = pecas[hover].y - _my;
        }
    }
    else {
        // arrastando
        var _pd = pecas[arrastando];
        _pd.x = _mx + off_x;
        _pd.y = _my + off_y;

        if (mouse_check_button_released(mb_left)) {
            var _dist = point_distance(_pd.x, _pd.y, sock_cx, sock_cy);

            if (_dist <= snap) {
                if (_pd.tipo == 0) {
                    peca_ok = _pd;
                    estado = 1;          // CPU certa: encaixa
                }
                else {
                    erros++;
                    msg = peca_erro(_pd.tipo);
                    msg_t = 4 * _fps;
                    shake_t = 18;
                    flash_t = 24;
                    _pd.voltando = true;
                }
            }
            else {
                _pd.voltando = true;
            }
            arrastando = -1;
            hover = -1;
        }
    }
}
else if (estado == 1) {
    // a CPU desliza até o soquete
    peca_ok.x = lerp(peca_ok.x, sock_cx, 0.3);
    peca_ok.y = lerp(peca_ok.y, sock_cy, 0.3);

    if (point_distance(peca_ok.x, peca_ok.y, sock_cx, sock_cy) < 0.6) {
        peca_ok.x = sock_cx;
        peca_ok.y = sock_cy;
        estado = 2;
        fim_t = 0;
        repeat (60) {
            var _ang = random(360);
            var _vel = random_range(1.5, 5.5) * esc;
            array_push(particulas, {
                x: sock_cx, y: sock_cy,
                vx: lengthdir_x(_vel, _ang), vy: lengthdir_y(_vel, _ang),
                vida: irandom_range(25, 55), vida0: 55,
                cor: choose(c_white, c_lime, make_color_rgb(120, 255, 170), make_color_rgb(255, 230, 120))
            });
        }
    }
}
else if (estado == 2) {
    fim_t++;
    leds = min(1, leds + 0.04);
    if (fim_t >= 3 * _fps) minigame_concluir(curso, true);
}

// peças que voltam pra bandeja
for (var i = 0; i < array_length(pecas); i++) {
    var _pr = pecas[i];
    if (_pr.voltando) {
        _pr.x = lerp(_pr.x, _pr.hx, 0.25);
        _pr.y = lerp(_pr.y, _pr.hy, 0.25);
        if (point_distance(_pr.x, _pr.y, _pr.hx, _pr.hy) < 0.5) {
            _pr.x = _pr.hx;
            _pr.y = _pr.hy;
            _pr.voltando = false;
        }
    }
}

// partículas
for (var i = array_length(particulas) - 1; i >= 0; i--) {
    var _pt = particulas[i];
    _pt.x += _pt.vx;
    _pt.y += _pt.vy;
    _pt.vx *= 0.95;
    _pt.vy *= 0.95;
    _pt.vida--;
    if (_pt.vida <= 0) array_delete(particulas, i, 1);
}

// cursor
if (arrastando != -1) window_set_cursor(cr_drag);
else if (hover != -1 && estado == 0) window_set_cursor(cr_handpoint);
else window_set_cursor(cr_default);