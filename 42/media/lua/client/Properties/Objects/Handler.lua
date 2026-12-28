-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Properties/Objects/Handler.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Properties/Objects/Handler.lua", {
    {
        id = "barrido_repartido",
        group = "barrido",
        count = 1,
        find = [=[
	if LSInteractiveObjs.count >= LSInteractiveObjs.total then
]=],
        repl = [=[
	if LSInteractiveObjs.count >= LSInteractiveObjs.total / LXLS.count() then
]=],
    },
    {
        id = "barrido_alternado",
        group = "barrido",
        count = 1,
        find = [=[
        LSInteractiveObjs.count = 0
		local thisPlayer = getSpecificPlayer(0)
]=],
        repl = [=[
        LSInteractiveObjs.count = 0
		local thisPlayer = LXLS.turn("scan")
]=],
    },
})
