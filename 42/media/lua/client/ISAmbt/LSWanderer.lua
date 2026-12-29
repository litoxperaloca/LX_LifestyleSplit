-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSWanderer.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSWanderer.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTWEvent = {
	false,
	1,
	false,
}
]=],
        repl = [=[
local LSAMBTWEvent = LXLS.perPlayerTable({
	false,
	1,
	false,
}, {2})
]=],
    },
    {
        id = "agregar_OnTick",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLS.on("OnTick", ]=],
    },
    {
        id = "sacar_OnTick",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnTick.Remove(]=],
        repl = [=[
LXLS.off("LSWanderer", "OnTick", ]=],
    },
    {
        id = "pasos_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local function LSWOnMove() -- OnPlayerMove Event not firing in b42 mp
	if wandTimerPerform() then
	local player = getPlayer()
]=],
        repl = [=[
local function lxlsSteps()
	do
	local player = getPlayer()
]=],
    },
    {
        id = "pasos_vacios",
        group = "eventos",
        count = 1,
        find = [=[
	local ambt = player:getModData().Ambitions['LSWanderer']
]=],
        repl = [=[
	local ambt = player:getModData().Ambitions and player:getModData().Ambitions['LSWanderer']
]=],
    },
    {
        id = "pasos_solo_si_esta_activa",
        group = "eventos",
        count = 1,
        find = [=[
	if not ambt or not ambt['goal1progress'] then return; end
]=],
        repl = [=[
	if not ambt or not ambt['goal1progress'] or (LXLS.split() and not ambt.isActive) then return; end
]=],
    },
    {
        id = "un_reloj_de_pasos",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtActiveIncomplete(player, ambt)
]=],
        repl = [=[
local function LSWOnMove()
	if wandTimerPerform() then LXLS.each(lxlsSteps); end
end

local function LSAmbtActiveIncomplete(player, ambt)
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
