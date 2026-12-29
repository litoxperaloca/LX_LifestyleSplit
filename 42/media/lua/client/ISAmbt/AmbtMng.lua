-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISAmbt/AmbtMng.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISAmbt/AmbtMng.lua", {
    {
        id = "revisar_a_cada_uno",
        group = "ambiciones",
        count = 1,
        find = [=[
	local character = getSpecificPlayer(0)
]=],
        repl = [=[
	local character = LXLS.me()
]=],
    },
    {
        id = "apagar_a_cada_uno",
        group = "ambiciones",
        count = 1,
        find = [=[
if not playerObj then playerObj = getSpecificPlayer(0); end]=],
        repl = [=[
if not playerObj then playerObj = LXLS.me(); end]=],
    },
    {
        id = "ambiciones_por_jugador",
        group = "ambiciones",
        count = 1,
        find = [=[
local function LSAMBTWPResetData(player, dataName)
]=],
        repl = [=[
-- LXLS: el contador y la carga de la lista son de cada jugador; el 2 quedaba con la lista vacia.
LSAmbtMng.LSEOM = LXLS.perPlayer(LSAmbtMng.LSEOM, {
	save = function(s) s.min, s.checked = LSAmbtMng.min, LSAmbtMng.LSCheckCustomAmbts end,
	load = function(s) LSAmbtMng.min, LSAmbtMng.LSCheckCustomAmbts = s.min, s.checked end,
})

local function LSAMBTWPResetData(player, dataName)
]=],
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
