-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/TimedActions/LSCheckYourselfAP.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/TimedActions/LSCheckYourselfAP.lua", {
    {
        id = "espejo_del_que_lo_usa",
        count = 2,
        find = [=[
local thisplayer = getPlayer():getPlayerNum()]=],
        repl = [=[
local thisplayer = self.character:getPlayerNum()]=],
    },
})
