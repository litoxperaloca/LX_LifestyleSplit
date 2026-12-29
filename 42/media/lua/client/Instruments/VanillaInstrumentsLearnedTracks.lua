-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Instruments/VanillaInstrumentsLearnedTracks.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Instruments/VanillaInstrumentsLearnedTracks.lua", {
    {
        id = "canciones_del_que_se_crea",
        count = 1,
        find = [=[
Events.OnGameStart.Add(VanillaInstrumentsLearnedTracksAtStart)]=],
        repl = [=[
Events.OnGameStart.Add(VanillaInstrumentsLearnedTracksAtStart)
Events.OnCreatePlayer.Add(LXLS.onCreate(VanillaInstrumentsLearnedTracksAtStart))]=],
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
