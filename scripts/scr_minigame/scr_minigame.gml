function minigame_concluir(_curso, _venceu) {
    if (!variable_global_exists("minigames")) global.minigames = {};
    if (_venceu) global.minigames[$ _curso] = true;

    if (variable_global_exists("volta_room") && global.volta_room != noone) {
        room_goto(global.volta_room);
    } else {
        room_goto(Room_Menu);
    }
}