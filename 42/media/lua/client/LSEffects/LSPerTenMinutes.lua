-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSEffects/LSPerTenMinutes.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSEffects/LSPerTenMinutes.lua", {
    {
        id = "diez_minutos_por_jugador",
        count = 1,
        find = [=[
Events.EveryTenMinutes.Add(LSEveryTenMinutes);]=],
        repl = [=[
Events.EveryTenMinutes.Add(LXLS.perPlayer(LSEveryTenMinutes, { later = true }));]=],
    },
})
