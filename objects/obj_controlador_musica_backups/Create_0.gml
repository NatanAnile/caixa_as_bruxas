persistent = true 

// garante instância única, se já exisitr, apaga e faz de conta que nunca existiu
if (instance_number(obj_controlador_musica) > 1) {
    instance_destroy()
    exit
}



// playlist boladona mas nem tanto identada de uma forma diferenciada
musicas = [
    Hidden_Sanctuary,
    Merchants_And_Innkeepers,
    Road_Beneath_The_Golden_Sky,
	Seeker_s_Path
] 

//autoexplicativo
nomes_musicas = [
    "Hidden_Sanctuary",
    "Merchants_And_Innkeepers",
    "Road_Beneath_The_Golden_Sky",
	"Seeker_s_Path"
] 
//autoexplicativo²
artistas = [
    "Panda Beats",
    "Panda Beats",
    "Panda Beats",
	"Panda Beats"
] 

//troços
musica_atual = 0 
canal = -1 
posicao_musica = 0


// volume base
volume_normal = 1 
volume_paralela = 0.5 

// toca a primeira
canal = audio_play_sound(musicas[musica_atual], 1, true) 
audio_sound_gain(canal, volume_normal, 0) 


//função pra toca toca na musga
tocar_musica = function()
{
    if canal != -1 && audio_is_playing(canal)
        exit

    canal = audio_play_sound(musicas[musica_atual], 1, true)

    if posicao_musica > 0
        audio_sound_set_track_position(musicas[musica_atual], posicao_musica)

    audio_sound_gain(musicas[musica_atual], volume_normal, 0)
}