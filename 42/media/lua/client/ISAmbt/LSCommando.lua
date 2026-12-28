-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSCommando.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSCommando.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTCDEvent = {
	false,--pu
	false,--zd, ws
}
]=],
        repl = [=[
local LSAMBTCDEvent = LXLS.perPlayerTable({
	false,--pu
	false,--zd, ws
})
]=],
    },
    {
        id = "agregar_OnWeaponHitCharacter",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnWeaponHitCharacter.Add(]=],
        repl = [=[
LXLS.on("OnWeaponHitCharacter", ]=],
    },
    {
        id = "agregar_OnZombieDead",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnZombieDead.Add(]=],
        repl = [=[
LXLS.on("OnZombieDead", ]=],
    },
    {
        id = "agregar_OnPlayerUpdate",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnPlayerUpdate.Add(]=],
        repl = [=[
LXLS.on("OnPlayerUpdate", ]=],
    },
    {
        id = "sacar_OnWeaponHitCharacter",
        group = "eventos",
        count = 3,
        find = [=[
Events.OnWeaponHitCharacter.Remove(]=],
        repl = [=[
LXLS.off("LSCommando", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 4,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSCommando", "OnZombieDead", ]=],
    },
    {
        id = "sacar_OnPlayerUpdate",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnPlayerUpdate.Remove(]=],
        repl = [=[
LXLS.off("LSCommando", "OnPlayerUpdate", ]=],
    },
    {
        id = "marcar_golpe",
        group = "eventos",
        count = 1,
        find = [=[
LSCDlastZomb = tostring(target)]=],
        repl = [=[
LXLS.mark("LSCommando", attacker, target)]=],
    },
    {
        id = "muerte_del_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	if zombie and LSCDlastZomb and (LSCDlastZomb == tostring(zombie)) then
		updateZombKills()
		LSCDlastZomb = nil
	end
]=],
        repl = [=[
	local killer = LXLS.killer("LSCommando", zombie)
	if killer then LXLS.as(killer, updateZombKills); end
]=],
    },
    {
        id = "contar_al_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	local player = getSpecificPlayer(0)
]=],
        repl = [=[
	local player = LXLS.me()
]=],
    },
    {
        id = "golpe_de_su_dueno",
        group = "eventos",
        count = 1,
        find = [=[
local function updateZombKills()
]=],
        repl = [=[
LSCDonHit = LXLS.owned(LSCDonHit)

local function updateZombKills()
]=],
    },
    {
        id = "apuntar_solo_quien_la_usa",
        group = "eventos",
        count = 1,
        find = [=[
function LSCDOnPlayerUpdate(player)
]=],
        repl = [=[
function LSCDOnPlayerUpdate(player)
	if LXLS.split() and not LXLS.using(player, "LSCommando") then return; end
]=],
    },
    {
        id = "apuntar_de_su_dueno",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtComplete(player, ambt)
]=],
        repl = [=[
LSCDOnPlayerUpdate = LXLS.owned(LSCDOnPlayerUpdate)

local function LSAmbtComplete(player, ambt)
]=],
    },
})
