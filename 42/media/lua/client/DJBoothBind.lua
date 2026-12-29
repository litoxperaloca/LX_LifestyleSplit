-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/DJBoothBind.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/DJBoothBind.lua", {
    {
        id = "consola_del_dj",
        count = 1,
        find = [=[
	local player = getPlayer()
	local playerNum = player and player:getPlayerNum()
]=],
        repl = [=[
	local player = LXLS.djPlayer()
	local playerNum = player and player:getPlayerNum()
]=],
    },
    {
        id = "teclas_del_dj",
        count = 1,
        find = [=[
Events.OnKeyStartPressed.Add(LS_DJBooth.keyPress)]=],
        repl = [=[
Events.OnKeyStartPressed.Add(LXLS.djKey)]=],
    },
})
