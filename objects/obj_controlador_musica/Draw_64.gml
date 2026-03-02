var margem = 16;
var x_texto = display_get_gui_width() - margem
var y_texto = margem

draw_set_halign(fa_right)
draw_set_valign(fa_top)
draw_set_color(c_white)
draw_set_font(fonte_musga)

// nome da música
draw_text(x_texto, y_texto, nomes_musicas[musica_atual]);

// artista
draw_text(x_texto, y_texto + 50, artistas[musica_atual])

draw_set_halign(fa_left)
draw_set_valign(fa_top)


draw_set_font(-1)