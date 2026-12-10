if (keyboard_check_pressed(vk_escape)) {
    minigame_concluir(curso, false);
    exit;
}

var _mx = mouse_x;
var _my = mouse_y;
tempo++;
if (flash > 0) flash = max(0, flash - 0.05);

// bolhas subindo no líquido
for (var i = 0; i < array_length(bolhas); i++) {
    var _bb = bolhas[i];
    _bb.y -= _bb.v * ((estado == 2) ? 2.5 : 1);
    if (_bb.y < corpo_topo) {
        _bb.y = base_y - 14 * esc;
        _bb.dx = random_range(-0.8, 0.8) * corpo_hw;
    }
}

// ================= ESTADOS =================
if (estado == 0) {
    if (arrastando == -1) {
        hover = -1;
        for (var i = 0; i < array_length(pastilhas); i++) {
            var _p = pastilhas[i];
            if (_p.st == 0 && point_in_rectangle(_mx, _my, _p.x - past_w * 0.7, _p.y - past_h * 1.3, _p.x + past_w * 0.7, _p.y + past_h * 1.3)) {
                hover = i;
                break;
            }
        }
        btn_hover = (n_tubo > 0 && point_in_rectangle(_mx, _my, btn_x1, btn_y1, btn_x2, btn_y2));

        if (mouse_check_button_pressed(mb_left)) {
            if (hover != -1) {
                arrastando = hover;
                var _pd = pastilhas[hover];
                _pd.st = 1;
                off_x = _pd.x - _mx;
                off_y = _pd.y - _my;
            }
            else if (btn_hover) {
                estado = 1;
                agulha = 0;
                agulha_dir = 1;
            }
        }
    }
    else {
        var _pg = pastilhas[arrastando];
        _pg.x = _mx + off_x;
        _pg.y = _my + off_y;
        if (mouse_check_button_released(mb_left)) {
            var _na_zona = point_in_rectangle(_pg.x, _pg.y, bx - tubo_w, tubo_topo - 24 * esc, bx + tubo_w, tubo_base + 14 * esc);
            if (_na_zona && n_tubo < 5) {
                _pg.st = 2;
                _pg.slot = n_tubo;
                n_tubo++;
            }
            else {
                _pg.st = 3;
            }
            arrastando = -1;
        }
    }
}
else if (estado == 1) {
    // a agulha vai e volta; soltar no verde dá mais potência
    agulha += agulha_v * agulha_dir;
    if (agulha >= 1) { agulha = 1; agulha_dir = -1; }
    if (agulha <= 0) { agulha = 0; agulha_dir = 1; }

    if (mouse_check_button_pressed(mb_left) || keyboard_check_pressed(vk_space)) {
        precisao = clamp(1 - abs(agulha - 0.5) / 0.35, 0, 1);
        potencia = (n_tubo / 5) * (0.4 + 0.6 * precisao);
        venceu = (potencia >= meta);
        if (precisao >= 0.9) { rotulo_prec = "PERFEITO!"; cor_prec = c_lime; }
        else if (precisao >= 0.7) { rotulo_prec = "ÓTIMO!"; cor_prec = make_color_rgb(170, 230, 80); }
        else if (precisao >= 0.4) { rotulo_prec = "BOM"; cor_prec = c_yellow; }
        else { rotulo_prec = "FRACO..."; cor_prec = c_orange; }
        estado = 2;
        erup_t = 0;
    }
}
else if (estado == 2) {
    erup_t++;
    if (erup_t >= 6) card_off += 5 * esc;        // o cartão é puxado
    if (erup_t > 26) {                           // o tubo sobe e sai da tela
        tubo_vy -= 0.35 * esc;
        tubo_off += tubo_vy;
    }

    var _rt = erup_t - erup_start;
    tremor = 0;
    if (_rt == 0) flash = 1;
    if (_rt >= 0 && _rt < erup_dur) {
        var _env = power(1 - _rt / erup_dur, 0.7) * min(1, _rt / 8);
        tremor = _env * (0.5 + potencia);
        var _alt = max(potencia, 0.06) * h_max;
        var _v0 = sqrt(2 * grav * _alt);
        var _qtd = ceil(_env * (3 + 9 * potencia));
        repeat (_qtd) {
            var _tp = choose(0, 0, 0, 1, 1, 2);
            var _raio = (_tp == 0) ? random_range(2.5, 5.5) : ((_tp == 1) ? random_range(1.4, 2.6) : random_range(0.8, 1.4));
            array_push(particulas, {
                x: bx + random_range(-4, 4) * esc,
                y: boca_y,
                vx: random_range(-1, 1) * (0.5 + potencia) * 1.1 * esc,
                vy: -_v0 * random_range(0.6, 1.0),
                r: _raio * esc,
                tipo: _tp,
                ly: random_range(bench_y + 8 * esc, front_y - 2 * esc)
            });
        }
        espuma_nivel = min(1, _rt / 30) * (0.35 + 0.65 * potencia);
    }

    if (erup_t >= erup_start + erup_dur + 70) {
        estado = 3;
        medida = potencia * M_MAX;
        res_t = 0;
    }
}
else if (estado == 3) {
    res_t++;
    if (res_t > 40 && mouse_check_button_pressed(mb_left)) {
        if (venceu) minigame_concluir(curso, true);
        else room_restart();
    }
}

if (estado != 0) {
    hover = -1;
    btn_hover = false;
}

// ================= PASTILHAS =================
for (var i = 0; i < array_length(pastilhas); i++) {
    var _pm = pastilhas[i];
    if (_pm.st == 2) {
        if (estado < 2 || erup_t < 6) {
            // encaixada no tubo, apoiada no cartão
            var _alvo_y = tubo_base - card_h - (_pm.slot + 0.5) * slot_h;
            _pm.x = lerp(_pm.x, bx, 0.35);
            _pm.y = lerp(_pm.y, _alvo_y, 0.35);
        }
        else {
            // cartão saiu: as pastilhas caem na garrafa
            _pm.vy += 0.7 * esc;
            _pm.y += _pm.vy;
            if (_pm.y > boca_y + 10 * esc) _pm.st = 4;
        }
    }
    else if (_pm.st == 3) {
        _pm.x = lerp(_pm.x, _pm.hx, 0.25);
        _pm.y = lerp(_pm.y, _pm.hy, 0.25);
        if (point_distance(_pm.x, _pm.y, _pm.hx, _pm.hy) < 0.5) {
            _pm.x = _pm.hx;
            _pm.y = _pm.hy;
            _pm.st = 0;
        }
    }
}

// ================= PARTÍCULAS DO GÊISER =================
for (var i = array_length(particulas) - 1; i >= 0; i--) {
    var _pt = particulas[i];
    _pt.vy += grav;
    _pt.x += _pt.vx;
    _pt.y += _pt.vy;

    if (_pt.tipo != 2) {
        var _alt_m = (boca_y - _pt.y) / h_max * M_MAX;
        medida = max(medida, min(potencia * M_MAX, _alt_m));
    }

    var _tirar = false;
    if (_pt.vy > 0 && _pt.y > boca_y + 6 * esc && _pt.y < base_y - 10 * esc && abs(_pt.x - bx) < corpo_hw * 0.85) {
        _tirar = true;                           // caiu na garrafa e escorre
    }
    else if (_pt.vy > 0 && _pt.y >= _pt.ly) {
        _tirar = true;                           // pousou na bancada
        if (array_length(manchas) > 180) array_delete(manchas, 0, 1);
        array_push(manchas, { x: _pt.x, y: _pt.ly, r: _pt.r * random_range(0.9, 1.6), tipo: _pt.tipo });
        if (abs(_pt.x - bx) < 70 * esc) poca = min(poca + 0.12 * esc, 34 * esc);
    }
    if (_tirar) array_delete(particulas, i, 1);
}

// espuma escorrendo pela garrafa
for (var i = 0; i < array_length(gotejos); i++) {
    var _gt = gotejos[i];
    _gt.len = min(_gt.maxlen * espuma_nivel, _gt.len + 0.006 * _gt.vel);
}

// ================= CURSOR =================
if (arrastando != -1) window_set_cursor(cr_drag);
else if (hover != -1 || btn_hover || estado == 1 || estado == 3) window_set_cursor(cr_handpoint);
else window_set_cursor(cr_default);