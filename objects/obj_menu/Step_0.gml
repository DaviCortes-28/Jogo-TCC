var _confirma = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(ord("E"));

if (tela == "menu") {
    var _cima  = keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"));
    var _baixo = keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"));
    var _n = array_length(opcoes);

    // o mod faz a seleção dar a volta (sobe do primeiro e vai pro último)
    selecionado = (selecionado + _baixo - _cima + _n) mod _n;

    if (_confirma) {
        if (selecionado == 0) room_goto(Room1);   // Novo Jogo
        else if (selecionado == 1) tela = "creditos";
    }
}
else if (tela == "creditos") {
    if (_confirma || keyboard_check_pressed(vk_escape)) tela = "menu";
}