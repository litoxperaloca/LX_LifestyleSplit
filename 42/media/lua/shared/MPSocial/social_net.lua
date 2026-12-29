-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/MPSocial/social_net.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/MPSocial/social_net.lua", {
    {
        id = "pedir_datos_del_otro",
        count = 1,
        find = [=[
	if isClient() then sendClientCommand(]=],
        repl = [=[
	if LXLS.social() then sendClientCommand(]=],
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
