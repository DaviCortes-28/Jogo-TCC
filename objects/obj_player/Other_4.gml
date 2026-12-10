// voltando de um minigame: reaparece onde estava
if (variable_global_exists("volta_x") && global.volta_x != -1) {
    x = global.volta_x;
    y = global.volta_y;
    global.volta_x = -1;
    global.volta_y = -1;
}