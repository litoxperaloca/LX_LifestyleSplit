-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSArtMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSArtMenu.lua", {
    {
        id = "jugador_de_la_obra",
        group = "obra",
        count = 3,
        find = [=[
local specificPlayer = getSpecificPlayer(0)]=],
        repl = [=[
local specificPlayer = self.character or getSpecificPlayer(0)]=],
    },
    {
        id = "dueno_de_la_obra",
        group = "obra",
        count = 1,
        find = [=[
	local playerObj = Player and getSpecificPlayer(Player) or nil
    o.character = getSpecificPlayer(0)
]=],
        repl = [=[
    o.character = LXLS.asPlayer(Player)
]=],
    },
})
