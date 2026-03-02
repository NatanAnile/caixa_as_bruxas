volume = (agulha.x - x_barra) / barra_largura
volume = clamp(volume, 0, 1)

audio_master_gain(volume)