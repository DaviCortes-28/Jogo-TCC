//iniciar variaveis no create

	//controles sem valor (pra pegar do user)
	up = noone;
	down = noone;
	left = noone;
	right = noone;
	
	//variaveis de movimento 
		//iniciando parado
		velh = 0;	//horizontal
		velv = 0;	//vertical
	
		//velocidade do jogador
		vel = 2;
		
	//iniciando direcao do sprite
	dir = "down"
	
	// Se veio de uma porta, aparece ao lado da porta de destino
if (variable_global_exists("spawn_door") && global.spawn_door != -1) {
    var _id = global.spawn_door;
    var _dist = 24;   // distância da porta (precisa ser maior que a porta)

    with (obj_door) {
        if (door_id == _id) {
            other.x = x;
            other.y = y;
            switch (saida) {
                case "up":    other.y = y - _dist; break;
                case "down":  other.y = y + _dist; break;
                case "left":  other.x = x - _dist; break;
                case "right": other.x = x + _dist; break;
            }
        }
    }
    global.spawn_door = -1;
}
	
passo_timer = 0;

pode_mover = true;

image_xscale = 0.75;
image_yscale = 0.75;