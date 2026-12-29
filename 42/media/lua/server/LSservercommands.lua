-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/server/LSservercommands.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/server/LSservercommands.lua", {
    {
        id = "id_propio",
        count = "*",
        find = [=[
:getOnlineID()]=],
        repl = [=[
:lxlsID()]=],
    },
    {
        id = "jugador_por_id",
        count = "*",
        find = [=[
getPlayerByOnlineID(]=],
        repl = [=[
LXLS.byId(]=],
    },
    {
        id = "pasar_al_otro_jugador",
        count = "*",
        find = [=[
sendServerCommand(]=],
        repl = [=[
LXLS.serverSend(]=],
    },
})
