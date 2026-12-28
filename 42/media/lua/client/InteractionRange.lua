-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/InteractionRange.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/InteractionRange.lua", {
    {
        id = "rocola_del_mas_cercano",
        group = "rocola",
        count = 1,
        find = [=[
	for i,v in ipairs(jukelist) do
]=],
        repl = [=[
	local lxlsPlayer = playerObj
	for i,v in ipairs(LXLS.onMap(jukelist)) do
		local playerObj = LXLS.nearest(lxlsPlayer, v)
]=],
    },
    {
        id = "rocola_que_suena",
        group = "rocola",
        count = 5,
        find = [=[
hasJukeNearby = true
]=],
        repl = [=[
hasJukeNearby = LXLS.jukeNear(hasJukeNearby, v)
]=],
    },
    {
        id = "nadie_escucha",
        group = "rocola",
        count = 1,
        find = [=[
setPlayerListeningData(playerObj:getModData(), nil); return; end]=],
        repl = [=[
LXLS.setListening(playerObj, nil, setPlayerListeningData); return; end]=],
    },
    {
        id = "cada_uno_escucha_segun_distancia",
        group = "rocola",
        count = 1,
        find = [=[
	setPlayerListeningData(playerObj:getModData(), hasJukeNearby)
]=],
        repl = [=[
	LXLS.setListening(playerObj, hasJukeNearby, setPlayerListeningData)
]=],
    },
})
