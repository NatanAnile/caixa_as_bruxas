var s = slider

if mouse_check_button_pressed(mb_left)
{
    if position_meeting(mouse_x, mouse_y, id)
        arrastando = true
}

if mouse_check_button_released(mb_left)
{
    arrastando = false
}

if arrastando
{
    x = clamp(mouse_x, s.x_barra, s.x_barra + s.barra_largura)
}