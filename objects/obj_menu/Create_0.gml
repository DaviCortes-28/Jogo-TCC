window_set_fullscreen(true);

global.spawn_door = -1;     // porta de onde o player vem
global.curso_atual = "";    // curso do minigame em andamento
global.volta_room = noone;  // sala pra onde voltar depois do minigame
global.minigames = {};      // resultados (usado no minigame, depois)
global.volta_x = -1;
global.volta_y = -1;

opcoes = ["Novo Jogo", "Créditos"];
selecionado = 0;
tela = "menu";   

creditos = [
    "Desenvolvido por: Davi Pedro, Alice Cardoso, Davi Augusto e Estevão",
    "Orientador: Guilherme Godoy",
    "IFF - Curso Técnico em Informática",
    "",
    "Tileset: LimeZu (itch.io)",
    "Música: Bleyko e Aphex twin - Orban Eq Trx 4"
];
