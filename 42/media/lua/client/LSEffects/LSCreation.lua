-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSEffects/LSCreation.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSEffects/LSCreation.lua", {
    {
        id = "fiesta_por_jugador",
        count = 1,
        find = [=[
Events.EveryTenMinutes.Add(LSEveryTenMinutes);]=],
        repl = [=[
Events.EveryTenMinutes.Add(LXLS.perPlayer(LSEveryTenMinutes, {
	save = function(s) s.resume = oldVanillaMusicResume end,
	load = function(s) oldVanillaMusicResume = s.resume end,
}));]=],
    },
    {
        id = "musica_cuando_nadie_escucha",
        count = 1,
        find = [=[
and not LS_DJBooth.isPlaying and not playerData.IsListeningToJukebox then]=],
        repl = [=[
and not LS_DJBooth.isPlaying and not playerData.IsListeningToJukebox and not LXLS.otherListening(player) then]=],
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
