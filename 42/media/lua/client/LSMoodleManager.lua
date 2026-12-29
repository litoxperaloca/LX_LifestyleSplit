-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSMoodleManager.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSMoodleManager.lua", {
    {
        id = "invalidar_cache_propia",
        group = "iconos",
        count = 2,
        find = [=[
moodleFrameCache.stamp = -1
]=],
        repl = [=[
LXLS.moodleCache(player).stamp = -1
]=],
    },
    {
        id = "cache_por_jugador",
        group = "iconos",
        count = 1,
        find = [=[
		local q = moodleFrameCache
]=],
        repl = [=[
		local q = LXLS.moodleCache(player)
]=],
    },
    {
        id = "cache_por_tiempo",
        group = "iconos",
        count = 1,
        find = [=[
		if q.stamp ~= stamp or q.player ~= player then
]=],
        repl = [=[
		if q.y == nil or q.stamp < 0 or stamp < q.stamp or stamp - q.stamp >= 200 then
]=],
    },
    {
        id = "lugar_sin_datos",
        group = "iconos",
        count = 1,
        find = [=[
return (getCore():getScreenWidth() - WIDTH) - 19, getPlayerScreenTop(0)+120 end]=],
        repl = [=[
return LXLS.moodleX(player, WIDTH, 19), LXLS.moodleY(player) end]=],
    },
    {
        id = "columna_x",
        group = "iconos",
        count = 1,
        find = [=[
			q.x = (getCore():getScreenWidth() - WIDTH*q.scale) - 10
]=],
        repl = [=[
			q.x = LXLS.moodleX(player, WIDTH*q.scale, 10)
]=],
    },
    {
        id = "columna_y",
        group = "iconos",
        count = 1,
        find = [=[
			local baseY = getPlayerScreenTop(0)+120
]=],
        repl = [=[
			local baseY = LXLS.moodleY(player)
]=],
    },
    {
        id = "belleza_de_su_jugador",
        count = 1,
        find = [=[
LSBeautyScore:new(self, getPlayer(), true)]=],
        repl = [=[
LSBeautyScore:new(self, player, true)]=],
    },
    {
        id = "icono_registrado",
        group = "iconos",
        count = 1,
        find = [=[
    local moodleTypeUI = LSMoodleManager.newType(player, moodleName)

    moodleTypeUI:addToUIManager()
]=],
        repl = [=[
    local moodleTypeUI = LSMoodleManager.newType(player, moodleName)

    LXLS.addMoodle(player, moodleName, moodleTypeUI)
]=],
    },
    {
        id = "muerte_no_borra_los_del_otro",
        group = "iconos",
        count = 1,
        find = [=[
    local onPlayerDeath = function(player, moodleName)
        moodleTypeUI:removeFromUIManager()
		MoodleManagerEnabled = false
]=],
        repl = [=[
    local onPlayerDeath = function()
]=],
    },
    {
        id = "un_solo_aviso_de_muerte",
        group = "iconos",
        count = 1,
        find = [=[
    Events.OnPlayerDeath.Add(onPlayerDeath)
end
]=],
        repl = [=[
end
]=],
    },
    {
        id = "muerte_por_jugador",
        group = "iconos",
        count = 1,
        find = [=[
function onPlayerDeathLSMoodle()
	MoodleManagerPlayerSpawn = false
]=],
        repl = [=[
function onPlayerDeathLSMoodle(dead)
	MoodleManagerPlayerSpawn = false
	LXLS.dropMoodles(dead)
	if not LXLS.anyAlive(dead) then MoodleManagerEnabled = false; end
]=],
    },
    {
        id = "iconos_del_que_se_crea",
        count = 1,
        find = [=[
LSMoodleManager.onGameStartLSGeneralMoodles = function()

	local moodleProperties = require("Properties/MoodleProperties")
	local player = getPlayer()
]=],
        repl = [=[
LSMoodleManager.onGameStartLSGeneralMoodles = function(index, created)

	local moodleProperties = require("Properties/MoodleProperties")
	local player = created or getPlayer()
]=],
    },
    {
        id = "detalle_con_mando",
        group = "detalle",
        count = 1,
        find = [=[
        if LSMoodleManager:isMouseOver() or isMouseOverFirstOrLast(]=],
        repl = [=[
        local lxlsHint = LXLS.moodleHint(player, moodleName)
        if lxlsHint or LSMoodleManager:isMouseOver() or isMouseOverFirstOrLast(]=],
    },
    {
        id = "belleza_solo_con_mouse",
        group = "detalle",
        count = 1,
        find = [=[
and not LSMoodleManager.BUIInstance then]=],
        repl = [=[
and not LSMoodleManager.BUIInstance and not lxlsHint then]=],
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
