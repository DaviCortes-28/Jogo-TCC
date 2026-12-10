var _x_antes = x;
var _y_antes = y;

// Movimento horizontal, com checagem de colisão
if (!place_meeting(x + velh, y, obj_wall)) {
    x += velh;
}

// Movimento vertical, com checagem de colisão
if (!place_meeting(x, y + velv, obj_wall)) {
    y += velv;
}

// Passos: só tocam se o player realmente saiu do lugar
if (x != _x_antes || y != _y_antes) {
    passo_timer -= 1;
    if (passo_timer <= 0) {
        var _snd = audio_play_sound(choose(snd_passo1, snd_passo2, snd_passo3), 1, false);
        audio_sound_pitch(_snd, random_range(0.9, 1.1));   // varia o tom
        audio_sound_gain(_snd, 0.1, 0);
        passo_timer = 18;   // frames entre um passo e outro
    }
} else {
    passo_timer = 0;   // parou: o próximo passo toca na hora
}