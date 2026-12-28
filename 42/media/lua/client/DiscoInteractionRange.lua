-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/DiscoInteractionRange.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/DiscoInteractionRange.lua", {
    {
        id = "bola_del_mas_cercano",
        group = "bola",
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
    {
        id = "bola_para_los_que_estan",
        group = "bola",
        count = 1,
        find = [=[
if not playerObj:getModData().ActiveDiscoBallNearby then playerObj:getModData().ActiveDiscoBallNearby = true; end]=],
        repl = [=[
LXLS.markNear(playerObj, v, 30, "ActiveDiscoBallNearby");]=],
    },
})
