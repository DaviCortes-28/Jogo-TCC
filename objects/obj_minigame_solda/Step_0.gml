// sair sem concluir
if (keyboard_check_pressed(vk_escape)) {
    minigame_concluir(curso, false);
    exit;
}

var _fps = game_get_speed(gamespeed_fps);

// escurece o ambiente quando o arco está aceso (como na máscara de solda)
escuro = lerp(escuro, (estado == 1 && arco) ? 0.55 : 0, 0.15);

// o metal esfria aos poucos; aproveita o laço pra contar a cobertura
var _ok = 0;
for (var i = i_ini; i <= i_fim; i++) {
    heat[i] = max(0, heat[i] - 0.010);
    if (weld_ok[i]) _ok++;
}
cobertura_viva = _ok / (i_fim - i_ini + 1);

switch (estado) {

    case 0: {   // contagem regressiva
        arco = false;
        dentro = point_distance(mouse_x, mouse_y, cx, cy) <= raio;
        intro_t--;
        if (intro_t <= 0) estado = 1;
        break;
    }

    case 1: {   // soldando
        var _ant = floor(prog);
        prog = min(prog + vel_prog, i_fim);
        var _atu = floor(prog);
        cx = px[_atu];
        cy = py[_atu];

        arco = mouse_check_button(mb_left);
        dentro = point_distance(mouse_x, mouse_y, cx, cy) <= raio;
        bom = arco && dentro;

        // solda de verdade: só dentro do círculo
        if (bom) {
            for (var i = _ant; i <= _atu; i++) {
                weld_ok[i] = true;
                heat[i] = 1;
            }
        }

        // faíscas (e fumaça quando a solda está boa)
        if (arco) {
            repeat (bom ? 6 : 2) {
                var _ang = random_range(20, 160);
                var _vel = random_range(1.5, 5) * esc;
                array_push(faiscas, {
                    x: mouse_x, y: mouse_y,
                    vx: lengthdir_x(_vel, _ang), vy: lengthdir_y(_vel, _ang),
                    vida: irandom_range(14, 36), vida0: 36,
                    cor: bom ? choose(c_white, c_yellow, c_orange, make_color_rgb(255, 190, 70)) : make_color_rgb(150, 160, 190)
                });
            }
            if (bom && irandom(2) == 0) {
                array_push(fumaca, { x: mouse_x + random_range(-4, 4) * esc, y: mouse_y, r: random_range(2, 4) * esc, vida: 50, vida0: 50 });
            }
        }

        // chegou ao fim da emenda
        if (prog >= i_fim) {
            estado = 2;
            arco = false;
            bom = false;
            var _c = 0;
            for (var i = i_ini; i <= i_fim; i++) if (weld_ok[i]) _c++;
            cobertura = _c / (i_fim - i_ini + 1);
            venceu = (cobertura >= meta);
        }
        break;
    }

    case 2: {   // resultado
        res_t++;
        if (venceu) {
            if (res_t >= 2.5 * _fps) minigame_concluir(curso, true);
        }
        else if (res_t > 40 && mouse_check_button_pressed(mb_left)) {
            room_restart();
        }
        break;
    }
}

// atualiza as faíscas
for (var i = array_length(faiscas) - 1; i >= 0; i--) {
    var _f = faiscas[i];
    _f.x += _f.vx;
    _f.y += _f.vy;
    _f.vy += 0.18 * esc;   // gravidade
    _f.vx *= 0.98;
    _f.vida--;
    if (_f.vida <= 0) array_delete(faiscas, i, 1);
}

// atualiza a fumaça
for (var i = array_length(fumaca) - 1; i >= 0; i--) {
    var _s = fumaca[i];
    _s.y -= 0.35 * esc;
    _s.r += 0.07 * esc;
    _s.vida--;
    if (_s.vida <= 0) array_delete(fumaca, i, 1);
}