y += vel * direcao

if y >= y_inicial + limite
    direcao = -1

if y <= y_inicial - limite
    direcao = 1