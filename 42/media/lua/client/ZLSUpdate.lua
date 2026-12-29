-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ZLSUpdate.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ZLSUpdate.lua", {
    {
        id = "animo_por_jugador",
        count = 1,
        find = [=[
local function LSUpdateEveryMin()
]=],
        repl = [=[
updatePlayerMood = LXLS.perPlayer(updatePlayerMood)
updatePlayerData = LXLS.perPlayer(updatePlayerData)

local function LSUpdateEveryMin()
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
