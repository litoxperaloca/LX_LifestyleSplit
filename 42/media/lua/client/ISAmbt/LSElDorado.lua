-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSElDorado.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSElDorado.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTEDEvent = {
	false,
	false,
	0,
	0,
	0,
	false,
	2,
	0, -- cached wealth
}
]=],
        repl = [=[
local LSAMBTEDEvent = LXLS.perPlayerTable({
	false,
	false,
	0,
	0,
	0,
	false,
	2,
	0, -- cached wealth
}, {7})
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
        id = "sacar_OnWeaponHitCharacter",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnWeaponHitCharacter.Remove(]=],
        repl = [=[
LXLS.off("LSElDorado", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSElDorado", "OnZombieDead", ]=],
    },
    {
        id = "marcar_golpe",
        group = "eventos",
        count = 1,
        find = [=[
LSEDlastZomb = tostring(target)]=],
        repl = [=[
LXLS.mark("LSElDorado", attacker, target)]=],
    },
    {
        id = "muerte_del_que_pego",
        group = "eventos",
        count = 1,
        find = [=[
	if zombie and LSEDlastZomb and (LSEDlastZomb == tostring(zombie)) then
		local chance = LSAMBTEDEvent[6]
]=],
        repl = [=[
	local killer = LXLS.killer("LSElDorado", zombie)
	if killer then
		local chance = LXLS.as(killer, function() return LSAMBTEDEvent[6]; end)
]=],
    },
    {
        id = "golpe_de_su_dueno",
        group = "eventos",
        count = 1,
        find = [=[
local function getTargetVal(ambt)
]=],
        repl = [=[
LSEDonHit = LXLS.owned(LSEDonHit)

local function getTargetVal(ambt)
]=],
    },
})
