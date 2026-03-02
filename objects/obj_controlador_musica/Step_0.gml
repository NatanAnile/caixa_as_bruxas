
// troca manual
if keyboard_check_pressed(ord("L")) {
    audio_stop_sound(canal)
    musica_atual = (musica_atual + 1) mod array_length(musicas)
    canal = audio_play_sound(musicas[musica_atual], 1, true)
}

if keyboard_check_pressed(ord("K")) {
    audio_stop_sound(canal)
    musica_atual = (musica_atual - 1) mod array_length(musicas)
    canal = audio_play_sound(musicas[musica_atual], 1, true)
}

var _vol = (global.dim == DIMENSAO.PARALELA) ? volume_paralela : volume_normal
var _pitch = (global.dim == DIMENSAO.PARALELA) ? 0.85 : 1.0

audio_sound_gain(canal, _vol, 200);
audio_sound_pitch(canal, _pitch)

/*
// controle por dimensão
if global.dim == DIMENSAO.PARALELA
{
    audio_sound_gain(canal, volume_paralela, 0.2)
    audio_sound_pitch(canal, 0.85)
}
else
{
    audio_sound_gain(canal, volume_normal, 0.2)
    audio_sound_pitch(canal, 1)
}







/*

// NUNCA retoca música automaticamente
// só troca manualmente

// próxima música
if keyboard_check_pressed(ord("L"))
{
    audio_stop_sound(canal)

    musica_atual = (musica_atual + 1) mod array_length(musicas)
    canal = audio_play_sound(musicas[musica_atual], 1, true)

    audio_sound_gain(canal, volume_normal, 0)
}

// música anterior
if keyboard_check_pressed(ord("K"))
{
    audio_stop_sound(canal)

    musica_atual--
    if musica_atual < 0
        musica_atual = array_length(musicas) - 1

    canal = audio_play_sound(musicas[musica_atual], 1, true)

    audio_sound_gain(canal, volume_normal, 0)
}

// controle por dimensão (SEMPRE PELO CANAL)
if global.dim == DIMENSAO.PARALELA
{
    audio_sound_gain(canal, volume_paralela, 0.2)
    audio_sound_pitch(canal, 0.85)
}
else
{
    audio_sound_gain(canal, volume_normal, 0.2)
    audio_sound_pitch(canal, 1)
}