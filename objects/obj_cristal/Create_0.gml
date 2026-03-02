//variaveis pra movimento
y_inicial = y
vel = 0.1
limite = 2
direcao = 1


//metodo pra particula

explosao = function ()
{
    //criando  as particulas
    var _qtd = irandom_range(20,50)
    repeat(_qtd)
    {
       var _part =  instance_create_layer(x,y,"portais", obj_particula)
        _part.speed = random_range(1,3)
        _part.direction = random_range(0,359)
    } 
}