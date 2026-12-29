-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ReceiveLSCommandData.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ReceiveLSCommandData.lua", {
    {
        id = "jugador_por_id",
        count = "*",
        find = [=[
getPlayerByOnlineID(]=],
        repl = [=[
LXLS.byId(]=],
    },
    {
        id = "recibir_del_otro_jugador",
        count = 1,
        find = [=[
Events.OnServerCommand.Add(OnLSServerCommand)
]=],
        repl = [=[
Events.OnServerCommand.Add(OnLSServerCommand)
LXLS.receive = OnLSServerCommand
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
