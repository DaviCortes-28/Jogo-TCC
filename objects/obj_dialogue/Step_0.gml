if (cooldown > 0) cooldown -= 1;

if (dialogo_ativo) {
    var _tecla = keyboard_check_pressed(ord("E"));
    var _total = string_length(frases[frase_atual]);

    if (char_atual < _total) {
        // MUDOU: E completa a frase na hora
        if (_tecla) char_atual = _total;
        else char_atual += velocidade_texto;
    }
    else if (_tecla) {
        // texto completo: E avança
        frase_atual++;
        char_atual = 0;

        // fim do diálogo
        if (frase_atual >= array_length(frases)) {
            dialogo_ativo = false;
            frase_atual = 0;
            frases = [];
            char_atual = 0;
            obj_player.pode_mover = true;
            cooldown = 10;

            // NOVO: o que acontece com o NPC no fim da conversa
            if (npc_instancia != noone && instance_exists(npc_instancia)) {
                var _npc = npc_instancia;

                if (_npc.desaparece) {
                    instance_create_layer(_npc.x, _npc.y, "Instances", obj_explosao);
                    with (_npc) instance_destroy();
                }
					else if (_npc.minigame != noone) {
						 global.curso_atual = _npc.curso;
						 global.volta_room = room;
						 global.volta_x = obj_player.x;
						 global.volta_y = obj_player.y;
						 room_goto(_npc.minigame);
					}
            }
            npc_instancia = noone;
        }
    }
}