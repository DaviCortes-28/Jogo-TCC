// sair sem completar
if (keyboard_check_pressed(vk_escape)) {
    minigame_concluir(curso, false);
    exit;
}

if (!concluido) {
    var _alcance = raio * 1.8;

    // pegar um fio
    if (mouse_check_button_pressed(mb_left)) {
        for (var i = 0; i < n; i++) {
            if (!ligado[i] && point_distance(mouse_x, mouse_y, esq_x, esq_y[i]) <= _alcance) {
                arrastando = i;
            }
        }
    }

    // soltar o fio
    if (mouse_check_button_released(mb_left) && arrastando != -1) {
        for (var k = 0; k < n; k++) {
            if (point_distance(mouse_x, mouse_y, dir_x, dir_y[k]) <= _alcance && ordem_dir[k] == arrastando) {
                ligado[arrastando] = true;
            }
        }
        arrastando = -1;   // se errou a cor, o fio volta
    }

    // todos ligados?
    var _todos = true;
    for (var i = 0; i < n; i++) if (!ligado[i]) _todos = false;
    if (_todos) {
        concluido = true;
        timer_fim = 90;   // 1,5 s mostrando "Conectado!"
    }
} else {
    timer_fim -= 1;
    if (timer_fim <= 0) minigame_concluir(curso, true);
}