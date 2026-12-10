randomize();
curso = "eletro";

cores = [c_red, c_blue, c_yellow, c_lime];
n = array_length(cores);

// layout proporcional ao tamanho da room
esq_x = room_width * 0.25;
dir_x = room_width * 0.75;
raio = room_height * 0.04;
espessura = max(2, room_height * 0.025);
esq_y = array_create(n);
dir_y = array_create(n);
for (var i = 0; i < n; i++) {
    esq_y[i] = room_height * (0.28 + i * 0.16);
    dir_y[i] = esq_y[i];
}

// embaralha a ordem do lado direito (nenhum fio fica na mesma linha)
ordem_dir = array_create(n);
for (var i = 0; i < n; i++) ordem_dir[i] = i;
var _igual = true;
while (_igual) {
    for (var i = n - 1; i > 0; i--) {
        var _j = irandom(i);
        var _t = ordem_dir[i];
        ordem_dir[i] = ordem_dir[_j];
        ordem_dir[_j] = _t;
    }
    _igual = false;
    for (var i = 0; i < n; i++) if (ordem_dir[i] == i) _igual = true;
}

// destino[i] = em qual posição da direita o fio i termina
destino = array_create(n);
for (var k = 0; k < n; k++) destino[ordem_dir[k]] = k;

// estado
ligado = array_create(n, false);
arrastando = -1;
concluido = false;
timer_fim = 0;