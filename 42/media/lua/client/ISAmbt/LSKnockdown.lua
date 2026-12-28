-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSKnockdown.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSKnockdown.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTKDEvent = {
	false,
	0.2, --damage
	0, -- zombiekill
}
]=],
        repl = [=[
local LSAMBTKDEvent = LXLS.perPlayerTable({
	false,
	0.2, --damage
	0, -- zombiekill
}, {2})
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
        count = 2,
        find = [=[
Events.OnZombieDead.Add(]=],
        repl = [=[
LXLS.on("OnZombieDead", ]=],
    },
    {
        id = "sacar_OnWeaponHitCharacter",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnWeaponHitCharacter.Remove(]=],
        repl = [=[
LXLS.off("LSKnockdown", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSKnockdown", "OnZombieDead", ]=],
    },
    {
        id = "marcar_golpe",
        group = "eventos",
        count = 1,
        find = [=[
LSKDlastZomb = tostring(target)]=],
        repl = [=[
LXLS.mark("LSKnockdown", attacker, target)]=],
    },
    {
        id = "muerte_del_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	if zombie and LSKDlastZomb and (LSKDlastZomb == tostring(zombie)) then
		LSAMBTKDEvent[3] = LSAMBTKDEvent[3]+1
		LSKDlastZomb = nil
	end
]=],
        repl = [=[
	local killer = LXLS.killer("LSKnockdown", zombie)
	if killer then LXLS.as(killer, function() LSAMBTKDEvent[3] = LSAMBTKDEvent[3]+1; end); end
]=],
    },
    {
        id = "golpe_de_su_dueno",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtComplete(player, ambt)
]=],
        repl = [=[
LSKDonHit = LXLS.owned(LSKDonHit)

local function LSAmbtComplete(player, ambt)
]=],
    },
})
