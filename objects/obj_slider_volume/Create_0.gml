volume = 1

x_barra = x
y_barra = y

barra_largura = sprite_get_width(spr_barra)

// cria a agulha
agulha = instance_create_layer(x_barra + barra_largura, y_barra + 5, layer, obj_agulha)
agulha.slider = id