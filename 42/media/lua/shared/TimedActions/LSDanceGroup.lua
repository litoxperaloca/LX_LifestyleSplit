-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/TimedActions/LSDanceGroup.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/TimedActions/LSDanceGroup.lua", {
    {
        id = "correr_de_quien_baila",
        count = 1,
        find = [=[
isKeyHeld("Run") or isKeyHeld("Sprint")]=],
        repl = [=[
LXLS.runHeld(self.character, isKeyHeld)]=],
    },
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
        id = "jugadores_presentes",
        count = "*",
        find = [=[
getOnlinePlayers()]=],
        repl = [=[
LXLS.online()]=],
    },
})
