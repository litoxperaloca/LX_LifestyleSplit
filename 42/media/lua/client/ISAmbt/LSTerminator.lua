-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/LSTerminator.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/LSTerminator.lua", {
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
        id = "agregar_EveryOneMinute",
        group = "eventos",
        count = 1,
        find = [=[
Events.EveryOneMinute.Add(]=],
        repl = [=[
LXLS.on("EveryOneMinute", ]=],
    },
    {
        id = "sacar_EveryOneMinute",
        group = "eventos",
        count = 1,
        find = [=[
Events.EveryOneMinute.Remove(]=],
        repl = [=[
LXLS.off("LSTerminator", "EveryOneMinute", ]=],
    },
    {
        id = "minuto_por_jugador",
        group = "eventos",
        count = 1,
        find = [=[
local function LSAmbtActiveIncomplete(player, ambt)
]=],
        repl = [=[
LSTerminatorEventFunc = LXLS.perPlayer(LSTerminatorEventFunc)

local function LSAmbtActiveIncomplete(player, ambt)
]=],
    },
})
