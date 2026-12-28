-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSLordDeath.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSLordDeath.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTLDEvent = {
	false, --wH, zD
	false, --t
	0, --c
	false, --gtls
	0.2, --end
}
]=],
        repl = [=[
local LSAMBTLDEvent = LXLS.perPlayerTable({
	false, --wH, zD
	false, --t
	0, --c
	false, --gtls
	0.2, --end
}, {3, 4, 5})
]=],
    },
    {
        id = "agregar_OnWeaponHitCharacter",
        group = "eventos",
        count = 1,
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
        id = "agregar_OnTick",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnTick.Add(]=],
        repl = [=[
LXLS.on("OnTick", ]=],
    },
    {
        id = "sacar_OnWeaponHitCharacter",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnWeaponHitCharacter.Remove(]=],
        repl = [=[
LXLS.off("LSLordDeath", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSLordDeath", "OnZombieDead", ]=],
    },
    {
        id = "sacar_OnTick",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnTick.Remove(]=],
        repl = [=[
LXLS.off("LSLordDeath", "OnTick", ]=],
    },
    {
        id = "jugador_del_turno",
        group = "eventos",
        count = 1,
        find = [=[
local player, ambt = getSpecificPlayer(0), false]=],
        repl = [=[
local player, ambt = LXLS.me(), false]=],
    },
    {
        id = "velocidad_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
function LSAMBTLDTick()
	if canPerform() then LSAMBTLDEventFunc(); end
]=],
        repl = [=[
local function lxlsTurn()
	if LSAMBTLDEvent[2] then LSAMBTLDEventFunc(); end
end

function LSAMBTLDTick()
	if canPerform() then LXLS.each(lxlsTurn); end
]=],
    },
    {
        id = "marcar_golpe",
        group = "eventos",
        count = 1,
        find = [=[
LSLDlastZomb = tostring(target)]=],
        repl = [=[
LXLS.mark("LSLordDeath", attacker, target)]=],
    },
    {
        id = "muerte_del_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	if zombie and LSLDlastZomb and (LSLDlastZomb == tostring(zombie)) then
		updateZombKills()
		LSLDlastZomb = nil
	end
]=],
        repl = [=[
	local killer = LXLS.killer("LSLordDeath", zombie)
	if killer then LXLS.as(killer, updateZombKills); end
]=],
    },
    {
        id = "contar_al_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	local player = getSpecificPlayer(0)
	local ambt = player:getModData().Ambitions['LSLordDeath']
]=],
        repl = [=[
	local player = LXLS.me()
	local ambt = player:getModData().Ambitions['LSLordDeath']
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
LSAMBTLDonHit = LXLS.owned(LSAMBTLDonHit)

local function updateZombKills()
]=],
    },
})
