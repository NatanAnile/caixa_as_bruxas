

#region  Variaveis
//pogramação Del Dimenção com ç


// Pega os estados do player, quanto mais inflado, pior pra nação! fica a ai a crítica!


enum DIR {
    BAIXO,
    CIMA,
    DIREITA,
    ESQUERDA
}



//-----------------------


//global.dim = DIMENSAO.ORIGINAL;

portal_travado = false;

// Pode trocar de dimensão?
pode_mudar_dim = true;

// Controle da transição
dim_trocando = false;
dim_alpha = 0
dim_vel = 0.08
dim_fase = 0 // 0 = normal | 1 = fade out | 2 = fade in | bem nos trinks


// Glitch de transição uau katchau glitchs de speedrun! só que não!
glitch_intensidade = 0;
glitch_max = 8;



//teremos velocidade horizontal e vertical, já que se trata de um topdown
velh         = 0
velv         = 0
maxvelh      = 1.5
maxvelv      = 1.5



//variavel com a lista de colisoes
//pegando a minha layer
var _layer_dim_1 = layer_tilemap_get_id("tile_dim_1")
var _layer_dim_2 = layer_tilemap_get_id("tile_dim_2")

//var _layer = layer_tilemap_get_id("tl_level_roxo") ADICIONAR DEPOIS
colisoes = [_layer_dim_1, _layer_dim_2, obj_parede, obj_caixa_normal, obj_caixa_pesada, obj_caixa_pedra, obj_portao]
colisoes_caixa = [_layer_dim_1, _layer_dim_2, obj_parede, obj_caixa_normal, obj_caixa_pesada, obj_caixa_pedra, obj_cristal,obj_portal_Next_Stage]





//variaveis de powerupps
tem_mega_luvas = false
tem_cristal = false

//variaveis dos estados
//estado = noone;

dir_persistente = DIR.BAIXO

// grid
//grid = 8
//spd = 1
//gx = x div grid;
//gy = y div grid;


// movimento
movendo = false
move_x = 0
move_y = 0
dist_restante = 0


#endregion


#region  inputs

//pega os inputs antes de qualquer coisa
pega_input = function ()

{
	cima = keyboard_check(vk_up) or keyboard_check(ord("W"))
    baixo = keyboard_check(vk_down) or keyboard_check(ord("S"))
    direita = keyboard_check(vk_right) or keyboard_check(ord("D"))
    esquerda =  keyboard_check(vk_left) or keyboard_check(ord("A"))
	reseta = keyboard_check_pressed(ord("R")) 
	// solta_empurra = keyboard_check_released(ord("C"))
    troca_dimensao = keyboard_check_pressed(ord("Z")) or keyboard_check_pressed(ord("H"))
	

    
}


// troca_dimensao = instance_place(x + 1,y,obj_portal)

//estou no chao?
checa_colisao = function()
{
    
    chao = place_meeting(x, y + 1, colisoes)


   
}
//metodo pra pegar inputs

   
 aplica_movimento = function ()
   
   {
   
		//	velh = (direita - esquerda) * maxvelh
		//	velv = (baixo - cima) * maxvelv

    var h = direita - esquerda;
    var v = baixo - cima;

    // proíbe diagonal: vertical tem prioridade
    if (v != 0) {
        h = 0;
    }

    velh = h * maxvelh;
    velv = v * maxvelv;
	

   }
    


#endregion



//------------------------------------------------------------------------------------------------------------------\\



movimento = function () {
	
	checa_colisao()
	aplica_movimento()
	

	move_and_collide(velh,velv,colisoes)	
	

	if (velh == 0 && velv == 0) {
    sprite_index = Player_idle;
}
	
	switch (dir_persistente) {
    case DIR.CIMA:
        sprite_index = player_cima;
        image_xscale = 1;
    break;

    case DIR.BAIXO:
        sprite_index = player_baixo;
        image_xscale = 1;
    break;

    case DIR.ESQUERDA:
        sprite_index = Player_idle;
        image_xscale = -1;
    break;

    case DIR.DIREITA:
        sprite_index = Player_idle;
        image_xscale = 1;
    break;
}
	
	

	//pegando as velocidades pra trocar de strpite
		if (velv < 0) {
		    sprite_index = player_cima;
		    image_xscale = 1
		}
		else if (velv > 0) {
		    sprite_index = player_baixo;
		    image_xscale = 1
		}
		else if (velh < 0) {
		    sprite_index = Player_idle;
		    image_xscale = -1
		}
		else if (velh > 0) {
		    sprite_index = Player_idle;
		    image_xscale = 1
		}

		


}


empurra_caixa_normal = function()
{ 
    checa_colisao(); 
    
    // Pega input 
    var move_h = direita - esquerda;
    var move_v = baixo - cima; 
    
    // BLOQUEIA DIAGONAL 
    if (move_h != 0 && move_v != 0) { 
        move_v = 0; 
    }
    
    if (move_h == 0 && move_v == 0) return;

    var push_list = ds_list_create(); 
    
    // Checa quantas caixas estão encostando no player na direção do movimento
    var qtd_caixas = instance_place_list(x + move_h, y + move_v, obj_caixa_normal, push_list, false);
    
    // CONDIÇÃO DE OURO: Só prossegue se encontrar EXATAMENTE uma caixa
    if (qtd_caixas == 1)
    { 
        var block = push_list[| 0]; // Pega a única caixa da lista
        
        with (block) 
        {
            var proximo_x = x + (move_h * 8); 
            var proximo_y = y + (move_v * 8);
            
            // Verifica se o destino da caixa está livre
            if (!place_meeting(proximo_x, proximo_y, other.colisoes_caixa))
            { 
                x = proximo_x; 
                y = proximo_y; 
                other.velh = 0; 
                other.velv = 0;
            }
        }
    }
    // Se qtd_caixas for > 1, ele cai direto aqui e destrói a lista sem fazer nada.
    
    ds_list_destroy(push_list); 
}
	
empurra_caixa_pesada = function()
{
    // Pega input
    var move_h = direita - esquerda;
    var move_v = baixo - cima;

    // BLOQUEIA DIAGONAL
    if (move_h != 0 && move_v != 0) {
        move_v = 0;
    }

    // Se não apertou nenhuma tecla de movimento, encerra
    if (move_h == 0 && move_v == 0) return;

    var push_list = ds_list_create();

    // Checa caixas pesadas à frente (1 pixel de distância)
    var qtd_caixas = instance_place_list(x + move_h, y + move_v, obj_caixa_pesada, push_list, false);

    // A REGRA DE OURO: Só empurra se tiver as luvas E encontrar EXATAMENTE uma caixa
    if (qtd_caixas == 1 && tem_mega_luvas == true) 
    {
        var block = push_list[| 0]; // Pega a única caixa pesada detectada

        with (block) 
        {
            // Próxima posição respeitando a grade (8 pixels)
            var proximo_x = x + (move_h * 8);
            var proximo_y = y + (move_v * 8);

            // Só move se o destino estiver livre de colisões
            if (!place_meeting(proximo_x, proximo_y, other.colisoes_caixa)) 
            {
                x = proximo_x;
                y = proximo_y;

                // Trava o player para a animação/movimento ficar sincronizado
                other.velh = 0;
                other.velv = 0;
            }
        }
    }
    // Se qtd_caixas for > 1 ou se não tiver as luvas, nada acontece.

    ds_list_destroy(push_list);
}


troca_dimensao = function () {

    dim_trocando = true;

    global.dim = (global.dim == DIMENSAO.ORIGINAL)
        ? DIMENSAO.PARALELA
        : DIMENSAO.ORIGINAL;

    troca_estado_portais();

    dim_trocando = false;
}




iniciar_troca_dimensao = function () {
    if (dim_trocando) return;

    dim_trocando = true;
    dim_fase = 1;
}



troca_estado_portais = function () {

    // guarda referências pro cap america entender
    var lista_portais = array_create(0);
    var lista_desativados = array_create(0);

    with (obj_portal) {
        array_push(lista_portais, id)
    }

    with (obj_portal_desativado) {
        array_push(lista_desativados, id)
    }

    // troca portais → desativados
    for (var i = 0; i < array_length(lista_portais); i++) {
        var p = lista_portais[i]
        instance_create_layer(p.x, p.y, p.layer, obj_portal_desativado)
        with (p) instance_destroy()
    }

    // troca desativados → portais
    for (var i = 0; i < array_length(lista_desativados); i++) {
        var d = lista_desativados[i]
        instance_create_layer(d.x, d.y, d.layer, obj_portal)
        with (d) instance_destroy()
    }
}


troca_estado_caixas = function () {

    // guarda referências pro cap america entender de novo
    var lista_caixa_normal = array_create(0)
    var lista_caixa_pedra = array_create(0)

    with (obj_caixa_normal) {
        array_push(lista_caixa_normal, id)
    }

    with (obj_caixa_pedra) {
        array_push(lista_caixa_pedra, id)
    }

    // caixa normal pra caixa pedra
    for (var i = 0; i < array_length(lista_caixa_normal); i++) {
        var p = lista_caixa_normal[i]
        instance_create_layer(p.x, p.y, p.layer, obj_caixa_pedra)
        with (p) instance_destroy()
    }

    // caixa pedra pra caixa normal
    for (var i = 0; i < array_length(lista_caixa_pedra); i++) {
        var d = lista_caixa_pedra[i]
        instance_create_layer(d.x, d.y, d.layer, obj_caixa_normal)
        with (d) instance_destroy()
    }
}
