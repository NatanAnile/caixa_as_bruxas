persistent = true

// 1. Singleton (Garante instância única)
if (instance_number(obj_controlador_musica) > 1) {
    instance_destroy()
    exit
}

// 2. Variáveis de controle
musica_atual = 0
canal = -1
volume_normal = 1
volume_paralela = 0.5

// 3. Arrays (Assets e Strings)
musicas = [Hidden_Sanctuary, Merchants_And_Innkeepers, Road_Beneath_The_Golden_Sky, Seeker_s_Path]
nomes_musicas = ["Hidden Sanctuary", "Merchants & Innkeepers", "Road Beneath The Golden Sky", "Seeker's Path"]
artistas = ["Panda Beats", "Panda Beats", "Panda Beats", "Panda Beats"]

// 4. Função para tocar
tocar_musica = function() {
    // Se a música já está tocando, não reinicia!
    if (audio_is_playing(canal)) return; 

    canal = audio_play_sound(musicas[musica_atual], 1, true)
    audio_sound_gain(canal, volume_normal, 0)
}

// 5. Inicia o som
tocar_musica()