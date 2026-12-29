-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/LSUtil.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/LSUtil.lua", {
    {
        id = "de_donde_viene_la_musica",
        count = 1,
        find = [=[
	local players = getOnlinePlayers()
	if not players or type(name) ~= "string" then return nil; end
	for i = 0, players:size() - 1 do
		local player = players:get(i)
		if player and player:getUsername() == name then return player; end
]=],
        repl = [=[
	local players = LXLS.online()
	if not players or type(name) ~= "string" then return nil; end
	for i = 0, players:size() - 1 do
		local player = players:get(i)
		if player and player:lxlsName() == name then return player; end
]=],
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
