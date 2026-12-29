-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/PlaylistImportConfirm.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/PlaylistImportConfirm.lua", {
    {
        id = "jugador_de_la_confirmacion",
        count = 3,
        find = [=[
local specificPlayer = getSpecificPlayer(0)]=],
        repl = [=[
local specificPlayer = self.character or getSpecificPlayer(0)]=],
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
