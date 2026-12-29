-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Inventions/FoodSynthesizer.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Inventions/FoodSynthesizer.lua", {
    {
        id = "sonido_del_mas_cercano",
        count = 1,
        find = [=[
not playerIsClose(getPlayer(), v.x, v.y)]=],
        repl = [=[
not playerIsClose(LXLS.nearestXY(getPlayer(), v.x, v.y), v.x, v.y)]=],
    },
    {
        id = "el_jugador_del_turno",
        count = "*",
        find = [=[
getPlayer()]=],
        repl = [=[
LXLS.player()]=],
    },
})
