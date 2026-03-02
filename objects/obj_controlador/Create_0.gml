if (!variable_global_exists("dim")) {
    global.dim = DIMENSAO.ORIGINAL
}


if (instance_number(obj_controlador) > 1) {
    instance_destroy()
    exit
}

persistent = true
global.contador_reset = 0
