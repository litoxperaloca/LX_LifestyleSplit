-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/DiscoStateChange.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/DiscoStateChange.lua", {
    {
        id = "dj_es_uno_solo",
        group = "dj",
        count = 1,
        find = [=[
			if LS_DJBooth.isPlaying or LS_DJBooth.isPlayingMic then
]=],
        repl = [=[
			if (LS_DJBooth.isPlaying or LS_DJBooth.isPlayingMic) and LXLS.isDJ(playerObj) then
]=],
    },
    {
        id = "dj_que_termina",
        group = "dj",
        count = 1,
        find = [=[
			elseif LS_DJBooth.stop then
]=],
        repl = [=[
			elseif LXLS.djEnded(playerObj, LS_DJBooth.stop) then
]=],
    },
    {
        id = "entrada_del_duo",
        count = "*",
        find = [=[
isKeyDown(Keyboard.KEY_X)]=],
        repl = [=[
LXLS.keyDown(playerObj, Keyboard.KEY_X)]=],
    },
    {
        id = "id_propio",
        count = "*",
        find = [=[
:getOnlineID()]=],
        repl = [=[
:lxlsID()]=],
    },
    {
        id = "nombre_propio",
        count = "*",
        find = [=[
:getUsername()]=],
        repl = [=[
:lxlsName()]=],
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
