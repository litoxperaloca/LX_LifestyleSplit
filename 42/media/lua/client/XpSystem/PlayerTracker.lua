-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/XpSystem/PlayerTracker.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/XpSystem/PlayerTracker.lua", {
    {
        id = "gustos_del_que_se_crea",
        group = "crear",
        count = 1,
        find = [=[
else checkMusicTraits(nil); end]=],
        repl = [=[
else checkMusicTraits(created); end]=],
    },
    {
        id = "crear_solo_al_nuevo",
        group = "crear",
        count = 1,
        find = [=[
local function LScheckPlayerTracker()
]=],
        repl = [=[
local function LScheckPlayerTracker(index, created)
]=],
    },
    {
        id = "no_reiniciar_al_otro",
        group = "crear",
        count = 1,
        find = [=[
	for i = 0, getNumActivePlayers() - 1 do
		local player = getSpecificPlayer(i)
]=],
        repl = [=[
	local from, to = 0, getNumActivePlayers() - 1
	if created then from, to = LXLS.num(created), LXLS.num(created) end
	for i = from, to do
		local player = created or getSpecificPlayer(i)
]=],
    },
    {
        id = "historial_por_hora",
        count = 1,
        find = [=[
Events.EveryHours.Add(updatePlayerTrackerByHour)]=],
        repl = [=[
Events.EveryHours.Add(LXLS.perPlayer(updatePlayerTrackerByHour))]=],
    },
    {
        id = "contador_por_minuto",
        count = 1,
        find = [=[
Events.EveryOneMinute.Add(updatePlayerTrackerByMinute)]=],
        repl = [=[
Events.EveryOneMinute.Add(LXLS.perPlayer(updatePlayerTrackerByMinute))]=],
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
