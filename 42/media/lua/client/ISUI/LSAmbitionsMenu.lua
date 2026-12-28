-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSAmbitionsMenu.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSAmbitionsMenu.lua", {
    {
        id = "lista_del_que_la_abre",
        count = 1,
        find = [=[
function LSAmbitionsMenu:initialise()

	local specificPlayer = getSpecificPlayer(0)
]=],
        repl = [=[
function LSAmbitionsMenu:initialise()

	local specificPlayer = self.character or getSpecificPlayer(0)
]=],
    },
})
