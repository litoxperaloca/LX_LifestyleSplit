-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSMirrorMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSMirrorMenu.lua", {
    {
        id = "jugador_del_espejo",
        count = 4,
        find = [=[
local specificPlayer = getSpecificPlayer(0)]=],
        repl = [=[
local specificPlayer = self.character or getSpecificPlayer(0)]=],
    },
    {
        id = "listas_por_ventana",
        count = 1,
        find = [=[
local MMcircleSubList = {}
]=],
        repl = [=[
local MMcircleSubList = {}
-- LXLS: estas listas eran compartidas por los espejos abiertos de los dos jugadores.
LXLS.mirrorLists = {
	get = function() return {MMbottomMenuButtonList, bottomMenuSqrList, bottomMenuModelList, MMmenuList, MMcircleList, MMcircleSubList}; end,
	set = function(t)
		MMbottomMenuButtonList, bottomMenuSqrList, bottomMenuModelList = t[1], t[2], t[3]
		MMmenuList, MMcircleList, MMcircleSubList = t[4], t[5], t[6]
	end,
}
]=],
    },
})
