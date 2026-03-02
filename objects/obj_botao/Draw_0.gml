
draw_self()

//define posição
draw_set_halign(1)
draw_set_valign(1)
//usando a fonte
draw_set_font(fonte_musga)

//define cor
draw_set_color(cor_texto)
//define texto
//draw_text(x,y,texto)

//textto animado

draw_text_transformed(x,y, texto, esctexto_x, esctexto_y,0)




//fechando os draw_set
draw_set_halign(-1)
draw_set_valign(-1)
draw_set_font(-1)
draw_set_color(cor_texto)