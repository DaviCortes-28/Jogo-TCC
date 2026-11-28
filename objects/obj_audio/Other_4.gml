var _nova = (room == Room_Menu) ? mus_menu : mus_jogo;
var _vol  = (room == Room_Menu) ? volume_menu : volume_jogo;

// Só troca se for uma música diferente da que já está tocando
if (_nova != musica_atual) {
    if (musica_id != -1) audio_stop_sound(musica_id);

    musica_id = audio_play_sound(_nova, 1, true);   // true = loop
    audio_sound_gain(musica_id, 0, 0);              // começa mudo
    audio_sound_gain(musica_id, _vol, 1500);        // fade in de 1,5 s

    musica_atual = _nova;
}