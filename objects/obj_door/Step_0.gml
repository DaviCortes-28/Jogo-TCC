if (place_meeting(x, y, obj_player) && target_room != noone) {
    global.spawn_door = target_door;
    room_goto(target_room);
}