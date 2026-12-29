-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSRadialOption.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSRadialOption.lua", {
    {
        id = "menu_del_que_lo_abre",
        count = 1,
        find = [=[
		LSAmbtMng.AmbitionsMenu()
]=],
        repl = [=[
		LXLS.as(self.character or getPlayer(), LSAmbtMng.AmbitionsMenu)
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
