-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/Helper/ContextHelper.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/Helper/ContextHelper.lua", {
    {
        id = "hablar_con_el_otro_jugador",
        count = 1,
        find = [=[
function CanSeeTargetPlayer(worldobjects, player, context)

	if not isClient() then return; end
]=],
        repl = [=[
function CanSeeTargetPlayer(worldobjects, player, context)

	if not LXLS.social() then return; end
]=],
    },
    {
        id = "nombre_propio",
        count = "*",
        find = [=[
:getUsername()]=],
        repl = [=[
:lxlsName()]=],
    },
})
