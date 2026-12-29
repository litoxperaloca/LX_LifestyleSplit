-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/TimedActions/LSWaitForInteraction.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/TimedActions/LSWaitForInteraction.lua", {
    {
        id = "id_propio",
        count = "*",
        find = [=[
:getOnlineID()]=],
        repl = [=[
:lxlsID()]=],
    },
    {
        id = "tecla_de_quien_actua",
        count = "*",
        find = [=[
isKeyDown(]=],
        repl = [=[
LXLS.keyDown(self.character, ]=],
    },
})
