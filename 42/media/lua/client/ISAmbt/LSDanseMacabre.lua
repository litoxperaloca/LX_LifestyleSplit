-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSDanseMacabre.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSDanseMacabre.lua", {
    {
        id = "musico_del_turno",
        count = 1,
        find = [=[
	local player = getSpecificPlayer(0)
]=],
        repl = [=[
	local player = LXLS.danseur()
]=],
    },
})
