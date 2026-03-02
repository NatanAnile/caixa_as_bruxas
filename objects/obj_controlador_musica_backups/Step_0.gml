/*
if canal == -1 || !audio_is_playing(canal)
{
    tocar_musica()
}

//troca de musica apertando butons

if keyboard_check_pressed(ord("L"))
{
    audio_stop_sound(musicas[musica_atual])

    musica_atual = (musica_atual + 1) mod array_length(musicas)
    posicao_musica = 0
    canal = -1
}

if keyboard_check_pressed(ord("K"))
{
    audio_stop_sound(musicas[musica_atual])

    musica_atual--
    if musica_atual < 0
        musica_atual = array_length(musicas) - 1

    posicao_musica = 0
    canal = -1
}

*/
// garante que a música nunca fique muda
if canal == -1 || !audio_is_playing(canal)
{
    canal = audio_play_sound(musicas[musica_atual], 1, true)

    // reaplica estado da dimensão
    if global.dim == DIMENSAO.PARALELA
    {
        audio_sound_gain(canal, volume_paralela, 0)
        audio_sound_pitch(canal, 0.8)
    }
    else
    {
        audio_sound_gain(canal, volume_normal, 0)
        audio_sound_pitch(canal, 1)
    }
}





//troca la musiquita
if keyboard_check_pressed(ord("L"))
{
    if canal != -1
        audio_stop_sound(canal)

    musica_atual = (musica_atual + 1) mod array_length(musicas)
    canal = audio_play_sound(musicas[musica_atual], 1, true)
}

if keyboard_check_pressed(ord("K"))
{
    if canal != -1
        audio_stop_sound(canal)

    musica_atual--
    if musica_atual < 0
        musica_atual = array_length(musicas) - 1

    canal = audio_play_sound(musicas[musica_atual], 1, true)
}





//altera a "forma da musica" entre as dimensoes
if global.dim == DIMENSAO.PARALELA
{
	
    audio_sound_gain(musicas[musica_atual], volume_paralela, 0.2)
	audio_sound_pitch(musicas[musica_atual], 0.8)	
}
else
{
	audio_sound_pitch(musicas[musica_atual], 1)	
    audio_sound_gain(musicas[musica_atual], volume_normal, 0.2)
}