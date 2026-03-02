var total = 0;
var ativos = 0;

with (obj_sensor) {
    total++;
    if (ativo) ativos++;
}



// todos os sensores ativos?
if (total > 0 && ativos == total) {

    if (!aberto) {
        aberto = true;
		
		audio_play_sound(iten_colect,1,0)
	
        sprite_index = spr_gate_open;
        mask_index = -1; // sem colisão
    } 

} else {

    if (aberto) {
        aberto = false;
        sprite_index = spr_gate_closed;
        mask_index = spr_gate_closed; // ou a máscara correta
    }
}