// fundo e painel
draw_set_color(make_color_rgb(18, 18, 30));
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_color(make_color_rgb(60, 62, 75));
draw_rectangle(room_width * 0.1, room_height * 0.08, room_width * 0.9, room_height * 0.92, false);

// fios já ligados
for (var i = 0; i < n; i++) {
    if (ligado[i]) {
        draw_line_width_color(esq_x, esq_y[i], dir_x, dir_y[destino[i]], espessura, cores[i], cores[i]);
    }
}

// fio sendo arrastado
if (arrastando != -1) {
    draw_line_width_color(esq_x, esq_y[arrastando], mouse_x, mouse_y, espessura, cores[arrastando], cores[arrastando]);
}

// conectores
for (var i = 0; i < n; i++) {
    draw_set_color(cores[i]);
    draw_circle(esq_x, esq_y[i], raio, false);
    draw_set_color(c_black);
    draw_circle(esq_x, esq_y[i], raio, true);

    draw_set_color(cores[ordem_dir[i]]);
    draw_circle(dir_x, dir_y[i], raio, false);
    draw_set_color(c_black);
    draw_circle(dir_x, dir_y[i], raio, true);
}

draw_set_color(c_white);