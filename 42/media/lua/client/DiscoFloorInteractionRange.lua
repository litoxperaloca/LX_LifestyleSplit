-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/DiscoFloorInteractionRange.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/DiscoFloorInteractionRange.lua", {
    {
        id = "pista_del_mas_cercano",
        count = 1,
        find = [=[
	for i,v in ipairs(discolist) do
]=],
        repl = [=[
	local lxlsPlayer = playerObj
	for i,v in ipairs(LXLS.onMap(discolist)) do
		local playerObj = LXLS.nearest(lxlsPlayer, v)
]=],
    },
})
