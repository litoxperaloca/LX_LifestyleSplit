-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSIsListeningEffects.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSIsListeningEffects.lua", {
    {
        id = "el_dj_no_se_escucha",
        count = 1,
        find = [=[
or LS_DJBooth.isPlaying then return false; end]=],
        repl = [=[
or (LS_DJBooth.isPlaying and LXLS.isDJ(listener)) then return false; end]=],
    },
})
