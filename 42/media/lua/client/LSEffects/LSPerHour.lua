-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSEffects/LSPerHour.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSEffects/LSPerHour.lua", {
    {
        id = "hora_por_jugador",
        count = 1,
        find = [=[
Events.EveryHours.Add(LSEveryHour);]=],
        repl = [=[
-- LXLS: ls_hourCount es de cada jugador; compartido, uno contaba siempre 1 y el otro 2.
Events.EveryHours.Add(LXLS.perPlayer(LSEveryHour, {
	save = function(s) s.hours = ls_hourCount end,
	load = function(s) ls_hourCount = s.hours end,
}));]=],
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
