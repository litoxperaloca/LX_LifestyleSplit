-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSEffects/LSPerTick.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSEffects/LSPerTick.lua", {
    {
        id = "objetos_una_vez_por_vuelta",
        group = "cuadro",
        count = 1,
        find = [=[
		if dbTimerPerform() then
]=],
        repl = [=[
		if LXLS.first() and dbTimerPerform() then
]=],
    },
    {
        id = "piano_de_cualquiera",
        group = "cuadro",
        count = 1,
        find = [=[
if LSUtil.pianoPos and not thisPlayer:isSittingOnFurniture() then]=],
        repl = [=[
if LSUtil.pianoPos and not thisPlayer:isSittingOnFurniture() and not LXLS.anySitting() then]=],
    },
    {
        id = "inventario_alternado",
        group = "cuadro",
        count = 1,
        find = [=[
					invScriptsWait = 30
]=],
        repl = [=[
					invScriptsWait = 30 * LXLS.count()
]=],
    },
    {
        id = "cuadro_por_jugador",
        group = "cuadro",
        count = 1,
        find = [=[
Events.OnTick.Add(LSAtEveryTick);]=],
        repl = [=[
Events.OnTick.Add(LXLS.perPlayer(LSAtEveryTick, {
	save = function(s)
		s.roll, s.total, s.wood, s.metal = LSCanDoDirtRoll, LSCanDoDirtRollTotal, LSCarpentryXP, LSMetalworkingXP
		s.cloth, s.food, s.delay, s.ending = LSTailoringXP, LSCookingXP, LSCanDoDirtRollDelayEndCount, LSCanDoDirtRollDelayEnd
		s.inv = invScriptsWait
	end,
	load = function(s)
		LSCanDoDirtRoll, LSCanDoDirtRollTotal, LSCarpentryXP, LSMetalworkingXP = s.roll, s.total, s.wood, s.metal
		LSTailoringXP, LSCookingXP, LSCanDoDirtRollDelayEndCount, LSCanDoDirtRollDelayEnd = s.cloth, s.food, s.delay, s.ending
		invScriptsWait = s.inv
	end,
	init = function(s, n) s.inv = n * 30 end,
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
