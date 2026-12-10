// 0 = CPU | 1 = Cooler | 2 = Memória RAM | 3 = SSD M.2

function peca_tam(_tipo) {
    switch (_tipo) {
        case 0: return [44, 44];
        case 1: return [62, 62];
        case 2: return [18, 64];
        case 3: return [64, 18];
    }
    return [40, 40];
}

function peca_nome(_tipo) {
    switch (_tipo) {
        case 0: return "Processador (CPU)";
        case 1: return "Cooler";
        case 2: return "Memória RAM";
        case 3: return "SSD M.2";
    }
    return "";
}

function peca_erro(_tipo) {
    switch (_tipo) {
        case 1: return "O cooler resfria a CPU, mas não encaixa aqui.";
        case 2: return "A memória RAM vai nos slots compridos.";
        case 3: return "O SSD M.2 tem um slot próprio na placa.";
    }
    return "Essa peça não encaixa aqui.";
}

function dissipador_desenhar(_x1, _y1, _x2, _y2, _vert, _s) {
    draw_rectangle_color(_x1, _y1, _x2, _y2, make_color_rgb(70, 74, 90), make_color_rgb(54, 58, 72), make_color_rgb(32, 35, 46), make_color_rgb(46, 50, 64), false);
    draw_set_color(make_color_rgb(20, 22, 30));
    var _n = 9;
    for (var k = 1; k < _n; k++) {
        if (_vert) {
            var _yy = lerp(_y1, _y2, k / _n);
            draw_line_width(_x1 + 2 * _s, _yy, _x2 - 2 * _s, _yy, max(1, _s * 0.8));
        } else {
            var _xx = lerp(_x1, _x2, k / _n);
            draw_line_width(_xx, _y1 + 2 * _s, _xx, _y2 - 2 * _s, max(1, _s * 0.8));
        }
    }
    draw_set_color(make_color_rgb(110, 116, 136));
    draw_rectangle(_x1, _y1, _x2, _y2, true);
}

function peca_desenhar(_tipo, _x, _y, _s, _a) {
    var _tam = peca_tam(_tipo);
    var _w = _tam[0] * _s;
    var _h = _tam[1] * _s;
    var _x1 = _x - _w / 2;
    var _y1 = _y - _h / 2;
    var _x2 = _x + _w / 2;
    var _y2 = _y + _h / 2;
    var _lw = max(1, _s * 0.8);
    var _ouro = make_color_rgb(235, 195, 70);
    draw_set_alpha(_a);

    switch (_tipo) {

        case 0: {   // CPU
            var _i = 7 * _s;
            draw_set_color(make_color_rgb(40, 118, 78));
            draw_roundrect_ext(_x1, _y1, _x2, _y2, 3 * _s, 3 * _s, false);
            draw_set_color(make_color_rgb(18, 60, 40));
            draw_roundrect_ext(_x1, _y1, _x2, _y2, 3 * _s, 3 * _s, true);

            // capacitores SMD
            draw_set_color(make_color_rgb(205, 175, 95));
            for (var k = 0; k < 4; k++) {
                var _cx = _x1 + 11 * _s + k * 7 * _s;
                draw_rectangle(_cx, _y2 - 5 * _s, _cx + 3 * _s, _y2 - 2 * _s, false);
            }

            // tampa metálica
            var _ix1 = _x1 + _i;
            var _iy1 = _y1 + _i;
            var _ix2 = _x2 - _i;
            var _iy2 = _y2 - _i;
            draw_rectangle_color(_ix1, _iy1, _ix2, _iy2, make_color_rgb(238, 241, 247), make_color_rgb(205, 209, 219), make_color_rgb(150, 156, 170), make_color_rgb(205, 209, 219), false);
            draw_set_color(make_color_rgb(110, 116, 132));
            draw_rectangle(_ix1, _iy1, _ix2, _iy2, true);

            // gravação na tampa
            var _iw = _ix2 - _ix1;
            var _ih = _iy2 - _iy1;
            draw_set_color(make_color_rgb(120, 126, 142));
            draw_circle(_ix1 + _iw * 0.5, _iy1 + _ih * 0.30, _ih * 0.13, true);
            for (var k = 0; k < 3; k++) {
                var _ly = _iy1 + _ih * (0.58 + k * 0.14);
                draw_line_width(_ix1 + _iw * 0.18, _ly, _ix1 + _iw * ((k == 2) ? 0.55 : 0.82), _ly, _lw);
            }

            // marcador de canto
            draw_set_color(_ouro);
            draw_triangle(_x1 + 1.5 * _s, _y1 + 1.5 * _s, _x1 + 7 * _s, _y1 + 1.5 * _s, _x1 + 1.5 * _s, _y1 + 7 * _s, false);
            break;
        }

        case 1: {   // Cooler
            draw_rectangle_color(_x1, _y1, _x2, _y2, make_color_rgb(214, 218, 226), make_color_rgb(172, 178, 190), make_color_rgb(122, 128, 142), make_color_rgb(172, 178, 190), false);
            draw_set_color(make_color_rgb(96, 102, 118));
            for (var k = 1; k < 10; k++) {
                var _fxx = _x1 + k * (_w / 10);
                draw_line(_fxx, _y1, _fxx, _y2);
            }
            draw_set_color(make_color_rgb(60, 64, 78));
            draw_rectangle(_x1, _y1, _x2, _y2, true);

            // ventoinha
            var _r = _w * 0.42;
            draw_circle_color(_x, _y, _r, make_color_rgb(40, 42, 54), make_color_rgb(22, 24, 32), false);
            var _rgb = make_color_hsv((current_time * 0.06) mod 255, 200, 255);
            draw_circle_color(_x, _y, _r, _rgb, _rgb, true);
            draw_circle_color(_x, _y, _r - _lw, _rgb, _rgb, true);

            var _ang = current_time * 0.25;
            draw_set_color(make_color_rgb(120, 132, 168));
            for (var k = 0; k < 7; k++) {
                var _a1 = _ang + k * (360 / 7);
                draw_triangle(_x, _y,
                    _x + lengthdir_x(_r * 0.9, _a1), _y + lengthdir_y(_r * 0.9, _a1),
                    _x + lengthdir_x(_r * 0.9, _a1 + 34), _y + lengthdir_y(_r * 0.9, _a1 + 34), false);
            }
            draw_circle_color(_x, _y, _r * 0.24, make_color_rgb(76, 80, 100), make_color_rgb(34, 36, 46), false);

            // parafusos
            draw_set_color(make_color_rgb(70, 74, 88));
            var _pf = 5 * _s;
            draw_circle(_x1 + _pf, _y1 + _pf, _s * 1.8, false);
            draw_circle(_x2 - _pf, _y1 + _pf, _s * 1.8, false);
            draw_circle(_x1 + _pf, _y2 - _pf, _s * 1.8, false);
            draw_circle(_x2 - _pf, _y2 - _pf, _s * 1.8, false);
            break;
        }

        case 2: {   // Memória RAM (em pé)
            var _ouro_h = 6 * _s;
            draw_set_color(make_color_rgb(20, 24, 32));
            draw_rectangle(_x1, _y1, _x2, _y2, false);
            draw_rectangle_color(_x1, _y1, _x2, _y2 - _ouro_h - _s, make_color_rgb(92, 98, 116), make_color_rgb(62, 66, 82), make_color_rgb(40, 43, 56), make_color_rgb(62, 66, 82), false);

            // faixa de destaque
            draw_set_color(make_color_rgb(230, 70, 80));
            draw_rectangle(_x1, _y1 + _h * 0.10, _x2, _y1 + _h * 0.10 + 2 * _s, false);

            // aletas
            draw_set_color(make_color_rgb(28, 30, 40));
            for (var k = 0; k < 5; k++) {
                var _ly = _y1 + _h * (0.22 + k * 0.1);
                draw_line_width(_x1 + 2 * _s, _ly, _x2 - 2 * _s, _ly, _lw);
            }

            // etiqueta
            draw_set_color(make_color_rgb(235, 235, 240));
            draw_rectangle(_x1 + 3 * _s, _y1 + _h * 0.66, _x2 - 3 * _s, _y1 + _h * 0.74, false);

            // contatos dourados
            draw_set_color(_ouro);
            for (var k = 0; k < 5; k++) {
                var _gx = _x1 + 1.5 * _s + k * (_w - 3 * _s) / 5;
                draw_rectangle(_gx, _y2 - _ouro_h, _gx + 2 * _s, _y2, false);
            }

            // entalhe
            draw_set_color(make_color_rgb(20, 24, 32));
            draw_triangle(_x - 1.5 * _s, _y2, _x + 1.5 * _s, _y2, _x, _y2 - 3 * _s, false);
            draw_set_color(make_color_rgb(10, 12, 16));
            draw_rectangle(_x1, _y1, _x2, _y2, true);
            break;
        }

        case 3: {   // SSD M.2 (deitado)
            draw_rectangle_color(_x1, _y1, _x2, _y2, make_color_rgb(34, 52, 108), make_color_rgb(34, 52, 108), make_color_rgb(18, 28, 66), make_color_rgb(18, 28, 66), false);

            // chips
            for (var k = 0; k < 2; k++) {
                var _cx1 = _x1 + _w * (0.20 + k * 0.28);
                var _cx2 = _cx1 + _w * 0.22;
                draw_set_color(make_color_rgb(18, 20, 28));
                draw_rectangle(_cx1, _y1 + 3 * _s, _cx2, _y2 - 3 * _s, false);
                draw_set_color(make_color_rgb(90, 96, 120));
                draw_rectangle(_cx1, _y1 + 3 * _s, _cx2, _y2 - 3 * _s, true);
            }

            // etiqueta
            draw_set_color(make_color_rgb(235, 235, 240));
            draw_rectangle(_x1 + _w * 0.74, _y1 + 4 * _s, _x1 + _w * 0.90, _y2 - 4 * _s, false);

            // contatos dourados
            draw_set_color(_ouro);
            for (var k = 0; k < 6; k++) {
                var _gy = _y1 + 1.5 * _s + k * (_h - 3 * _s) / 6;
                draw_rectangle(_x1, _gy, _x1 + 5 * _s, _gy + 1.6 * _s, false);
            }

            // entalhe e furo do parafuso
            draw_set_color(make_color_rgb(18, 28, 66));
            draw_triangle(_x1, _y - 1.5 * _s, _x1, _y + 1.5 * _s, _x1 + 3 * _s, _y, false);
            draw_set_color(make_color_rgb(8, 10, 20));
            draw_circle(_x2, _y, 3 * _s, false);
            draw_rectangle(_x1, _y1, _x2, _y2, true);
            break;
        }
    }
    draw_set_alpha(1);
}