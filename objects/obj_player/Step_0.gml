
pega_input()
movimento()
empurra_caixa_normal()
empurra_caixa_pesada()




// Intensidade do glitch de TRANSIÇÃO MEU PA... tá parei
glitch_intensidade = dim_alpha * glitch_max

if (!dim_trocando) {
    glitch_intensidade = 0
}


// faz a troca de dimensao porque por estado tava dando ruim!

if (!dim_trocando) {

    if (place_meeting(x, y, obj_portal)) {

        if (!portal_travado) {
            portal_travado = true;
            iniciar_troca_dimensao();
        }

    } else {
        // saiu do portal, libera
        portal_travado = false;
    }
}


					if (dim_trocando) {

					    switch (dim_fase) {

					       // FADE OUT
case 1:
    dim_alpha += dim_vel;
    if (dim_alpha >= 1) {
        dim_alpha = 1;

        // trava lógica externa
        dim_trocando = true;

        // troca a dimensão UMA vez
        var nova_dim;
        if (global.dim == DIMENSAO.ORIGINAL)
            nova_dim = DIMENSAO.PARALELA;
        else
            nova_dim = DIMENSAO.ORIGINAL;

        global.dim = nova_dim;

        // objetos só reagem
        troca_estado_portais();
        troca_estado_caixas();

        dim_fase = 2;
    }
break;

 // FADE IN
	   case 2:
			 dim_alpha -= dim_vel
				if (dim_alpha <= 0) {
					 dim_alpha = 0
					 dim_trocando = false
					 dim_fase = 0
				 }
					        break;
			 }
		}


//mostrando e escondendo os layer de acordo com a dimensao
if (global.dim == DIMENSAO.ORIGINAL)
{
    layer_set_visible("tile_dim_1", true)
	layer_set_visible("chao_dim1", true)
	layer_set_visible("bg_dim_1", true)
    layer_set_visible("tile_dim_2", false)
	layer_set_visible("chao_dim2", false)
	layer_set_visible("bg_dim_2", true)
}
else if (global.dim == DIMENSAO.PARALELA)
{
    layer_set_visible("tile_dim_1", false)
	layer_set_visible("chao_dim1", false)
	layer_set_visible("bg_dim_1", false)
    layer_set_visible("tile_dim_2", true)
	layer_set_visible("chao_dim2", true)
	layer_set_visible("bg_dim_2", true)
}



//reseta A ROM ATUAL
	if reseta 
	{
		global.dim = DIMENSAO.ORIGINAL
		global.contador_reset++
		room_restart()
	}



// tentando atualizar o sprite só quando estiver em movimento

if (velh != 0 || velv != 0) {

    if (abs(velv) >= abs(velh)) {
        dir_persistente = (velv < 0) ? DIR.CIMA : DIR.BAIXO;
    }
    else {
        dir_persistente = (velh < 0) ? DIR.ESQUERDA : DIR.DIREITA;
    }
}