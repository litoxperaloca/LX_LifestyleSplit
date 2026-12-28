-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSGoodEating.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSGoodEating.lua", {
    {
        id = "banderas_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local LSAMBTGEEvent = {
	false,
	false,
}
]=],
        repl = [=[
local LSAMBTGEEvent = LXLS.perPlayerTable({
	false,
	false,
})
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
LXLS.off("LSGoodEating", "OnWeaponHitCharacter", ]=],
    },
    {
        id = "sacar_OnZombieDead",
        group = "eventos",
        count = 2,
        find = [=[
Events.OnZombieDead.Remove(]=],
        repl = [=[
LXLS.off("LSGoodEating", "OnZombieDead", ]=],
    },
    {
        id = "hambre_propia",
        count = 1,
        find = [=[
getPlayer():getMoodleLevel(MoodleType.HUNGRY)]=],
        repl = [=[
player:getMoodleLevel(MoodleType.HUNGRY)]=],
    },
    {
        id = "golpe_y_muerte_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtComplete(player, ambt)
]=],
        repl = [=[
LSGEonHit = LXLS.owned(LSGEonHit)
LSGEOnZDead = LXLS.perPlayer(LSGEOnZDead)

local function LSAmbtComplete(player, ambt)
]=],
    },
})
