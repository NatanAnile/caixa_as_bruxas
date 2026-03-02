enum CAIXA{
NORMAL,
PESADA,
PEDRA

}

tipo = CAIXA.NORMAL
grid = 8;

gx = x div grid;
gy = y div grid;

// propriedades base

empurravel = false;


//variavel com a lista de colisoes
//pegando a minha layer
var _layer_dim_1 = layer_tilemap_get_id("tile_dim_1")
var _layer_dim_2 = layer_tilemap_get_id("tile_dim_2")

//var _layer = layer_tilemap_get_id("tl_level_roxo") ADICIONAR DEPOIS
colisoes = [_layer_dim_1, _layer_dim_2, obj_player, obj_cristal, obj_portal_Next_Stage]

sprite_original = sprite_index;
imovel = false;


velh = 0
velv = 0
global.paredei = false


checa_parede = function() 
{
// Colisão Horizontal entre caixas
if (place_meeting(x + velh, y, colisoes)) {
    while (!place_meeting(x + sign(velh), y, colisoes)) {
        x += sign(velh);
    }
    velh = 0;
}
//x += velh;

// Colisão Vertical entre caixas
if (place_meeting(x, y + velv, colisoes)) {
    while (!place_meeting(x, y + sign(velv), colisoes)) {
        y += sign(velv);
    }
    velv = 0;
}
//y += velv;
}



