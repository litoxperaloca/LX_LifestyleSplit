-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Helper/InteractiveObjs.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Helper/InteractiveObjs.lua", {
    {
        id = "objeto_del_mas_cercano",
        count = 1,
        find = [=[
		if objectIsValid(v) and playerIsClose(player, v) and LSUtil.isObjOnSqr(v) then
]=],
        repl = [=[
		local player = LXLS.nearest(player, v)
		if objectIsValid(v) and playerIsClose(player, v) and LSUtil.isObjOnSqr(v) then
]=],
    },
})
