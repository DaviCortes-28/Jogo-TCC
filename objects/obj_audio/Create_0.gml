persistent = true;   // sobrevive à troca de room

// Só pode existir um. Se já houver outro, esse se destrói
if (instance_number(obj_audio) > 1) {
    instance_destroy();
    exit;
}

musica_atual = noone;   // qual música está tocando (asset)
musica_id = -1;         // instância do som em execução

volume_menu = 0.6;
volume_jogo = 0.10;