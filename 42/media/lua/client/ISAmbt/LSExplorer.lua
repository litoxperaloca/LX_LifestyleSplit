-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSExplorer.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSExplorer.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTEXEvent = {
	false,
	false,
	false,
	2,
	false, --debug
}
]=],
        repl = [=[
local LSAMBTEXEvent = LXLS.perPlayerTable({
	false,
	false,
	false,
	2,
	false, --debug
}, {1, 5})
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
LXLS.off("LSExplorer", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSExplorer", "OnZombieDead", ]=],
    },
    {
        id = "mapa_mientras_alguno_la_use",
        count = 1,
        find = [=[
		elseif LSAMBTEXEvent[1] then doRevealMap(player, ambt); return; end
]=],
        repl = [=[
		elseif LSAMBTEXEvent[1] and not LXLS.wants("LSExplorer") then doRevealMap(player, ambt); return; end
]=],
    },
    {
        id = "golpe_y_muerte_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtComplete(player, ambt)
]=],
        repl = [=[
LSEXonHit = LXLS.owned(LSEXonHit)
LSEXOnZDead = LXLS.perPlayer(LSEXOnZDead)

local function LSAmbtComplete(player, ambt)
]=],
    },
})
