-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSPlaylistMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSPlaylistMenu.lua", {
    {
        id = "jugador_de_la_lista",
        count = 4,
        find = [=[
local specificPlayer = getSpecificPlayer(0)]=],
        repl = [=[
local specificPlayer = self.character or getSpecificPlayer(0)]=],
    },
    {
        id = "cruceta_no_roba_el_mando_1",
        count = 1,
        find = [=[
	setJoypadFocus(0, self)
]=],
        repl = [=[
	setJoypadFocus(LXLS.num(self.character), self)
]=],
    },
})
