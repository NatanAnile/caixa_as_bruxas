draw_self()

//Abaixo as TRAKINAGENS pra tela ficar cheia dos balangandans quando trocar de dimenção com ç

// Pegamos os dados da câmera pq vamos usar
var cx = camera_get_view_x(view_camera[0])
var cy = camera_get_view_y(view_camera[0])
var cw = camera_get_view_width(view_camera[0])
var ch = camera_get_view_height(view_camera[0])

// a dimensão paralela sempre fica com tom azulada, pois o planeta é azul + 5 = catchau
if (global.dim == DIMENSAO.PARALELA) {
    draw_set_alpha(0.15)
    draw_set_color(make_color_rgb(80, 120, 255))
    draw_rectangle(cx, cy, cx + cw, cy + ch, false)
}

// Faz o urro digo transição
if (dim_trocando) {

    // Tremida geral
    var shake_x = irandom_range(-glitch_intensidade, glitch_intensidade)
    var shake_y = irandom_range(-glitch_intensidade, glitch_intensidade)

    draw_set_alpha(0.1);
    draw_set_color(make_color_rgb(80, 120, 255))

    draw_rectangle(cx + shake_x, cy + shake_y, cx + cw + shake_x, cy + ch + shake_y, false)

    // Faixas de glitch que vai vai vai vai vai tchanana tchananaaaaan
for (var i = 0; i < 8; i++)
{
    var faixa_x = irandom_range(cx, cx + cw);
    var faixa_y = irandom_range(cy, cy + ch);

    var faixa_w = irandom_range(20, cw * 0.6);
    var faixa_h = irandom_range(3, 14);

    var offset_x = irandom_range(-glitch_intensidade * 6, glitch_intensidade * 6);
    var offset_y = irandom_range(-2, 2);

    // Cor glitchada 
    var cor = make_color_rgb(
        irandom_range(120, 255),
        irandom_range(60, 200),
        irandom_range(120, 255)
    );

    draw_set_color(cor);
    draw_set_alpha(random_range(0.25, 0.35));

    draw_rectangle(
        faixa_x + offset_x,
        faixa_y + offset_y,
        faixa_x + faixa_w + offset_x,
        faixa_y + faixa_h + offset_y,
        false
    );
}
}
// reseta pq né
draw_set_alpha(1)
draw_set_color(c_white)

