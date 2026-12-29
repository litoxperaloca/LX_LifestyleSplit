-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Instruments/NewInstrumentsLearnedTracks.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Instruments/NewInstrumentsLearnedTracks.lua", {
    {
        id = "canciones_del_que_se_crea",
        count = 1,
        find = [=[
Events.OnGameStart.Add(NewInstrumentsLearnedTracksAtStart)]=],
        repl = [=[
Events.OnGameStart.Add(NewInstrumentsLearnedTracksAtStart)
Events.OnCreatePlayer.Add(LXLS.onCreate(NewInstrumentsLearnedTracksAtStart))]=],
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
