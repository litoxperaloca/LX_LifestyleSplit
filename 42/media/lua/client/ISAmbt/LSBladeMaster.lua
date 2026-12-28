-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSBladeMaster.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSBladeMaster.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSBMEvent = {
	false,
	false,
	0,
	false
}
]=],
        repl = [=[
local LSBMEvent = LXLS.perPlayerTable({
	false,
	false,
	0,
	false
}, {3, 4})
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
LXLS.off("LSBladeMaster", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnTick",
        group = "eventos",
        count = 1,
        find = [=[
Events.OnTick.Remove(]=],
        repl = [=[
LXLS.off("LSBladeMaster", "OnTick", ]=],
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
function LSBMTick()
	if canPerform() then LSBMEOMEventFunc(); end
]=],
        repl = [=[
local function lxlsTurn()
	if LSBMEvent[2] then LSBMEOMEventFunc(); end
end

function LSBMTick()
	if canPerform() then LXLS.each(lxlsTurn); end
]=],
    },
    {
        id = "golpe_de_su_dueno",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtActiveComplete(player)
]=],
        repl = [=[
LSBMonHit = LXLS.owned(LSBMonHit)

local function LSAmbtActiveComplete(player)
]=],
    },
})
