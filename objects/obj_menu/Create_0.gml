//global.transicao = false


menu = ["JOGAR SEM TUTORIAL", "JOGAR COM TUTORIAL", "CRÉDITOS","VOLUME", "SAIR"]

atual = 0

margem = 50


//audio_stop_all()
if !audio_is_playing(musica_menu) 
	{
		audio_stop_all()
		audio_play_sound(musica_menu,0,0)
	}

controla_menu = function() 

{
	//definindo a fonte


if  keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("I"))
{atual--
	//TOCANDO SOM DO MEU
    
	audio_play_sound(notification,0,0)
	margem = 0
}
if keyboard_check_pressed(vk_down)  or keyboard_check_pressed(ord("K")) {
	atual++
	audio_play_sound(notification,0,0)
	margem = 0
}

margem = lerp (margem, 20, .1)

atual = clamp (atual, 0, array_length(menu)-1)

ativa_menu = function()
{
//fazendo o menu funfar
	switch (atual)
	{
		//jogar
	case 0:
        audio_stop_all()
        room_goto(Fase_1)
		instance_destroy(self)
    
	break;
	
	//Vai pro tutorial que não ensina nada (mentira ensina sim)
	case 1:
        audio_stop_all()
        room_goto(tuto_1)
		instance_destroy(self)
    
	break;
	
	//VAI PROS CRÉDITOS
	case 2:
       
       room_goto(creditos)
	   
	   
	break;
	
		//ajuste de audio
	case 3:
       
       room_goto(AUDIO)
	   
	   
	break;

	//sair
	case 4:
	//fecha o jogo
	game_end()
	
	
	
	break;
	}	
	
}

if keyboard_check_pressed(vk_enter)
{
	ativa_menu()
    audio_play_sound(notification,0,0)
	
	
	
	
}	


}
	
desenha_menu = function ()

{

var meio_tela_altura = display_get_height() /2 
var meio_tela_largura = display_get_width() /8
draw_set_font(fnt_hud)
//pegando a altura da fonte
var _alt = string_height("I")

//alinhando a porra tofa

draw_set_valign(1)
//usar laço de repetição pra desenhar as 3 opções

for ( var i = 0; i < array_length(menu); i++)
{
	//definindo a cor padrao
	var cor_texto = c_white
	var _marg = 0
    

	//avisar que a cor atual é vermelho
	if (i == atual)
	{
	 cor_texto = c_yellow
	 _marg = margem
	}
	draw_set_color(cor_texto)
	draw_text(meio_tela_largura + _marg, meio_tela_altura - 135 + i * _alt -1, menu[i])
	draw_set_color(-1)

}

draw_set_valign(0)
draw_set_font(-1)


}	
	
	
	
