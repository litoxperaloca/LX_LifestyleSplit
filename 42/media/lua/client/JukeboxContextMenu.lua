-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/JukeboxContextMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/JukeboxContextMenu.lua", {
    {
        id = "lista_del_que_abre",
        count = 2,
        find = [=[
local thisplayer = getPlayer():getPlayerNum()]=],
        repl = [=[
local thisplayer = player:getPlayerNum()]=],
    },
})
