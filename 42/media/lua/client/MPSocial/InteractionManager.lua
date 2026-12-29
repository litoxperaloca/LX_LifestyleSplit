-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/MPSocial/InteractionManager.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/MPSocial/InteractionManager.lua", {
    {
        id = "el_que_invita_esta_esperando",
        count = 1,
        find = [=[
	if (thisPlayer:hasTrait(CharacterTrait.DEAF) or otherPlayer:hasTimedActions() or]=],
        repl = [=[
	if (thisPlayer:hasTrait(CharacterTrait.DEAF) or LXLS.busy(otherPlayer) or]=],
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
})
