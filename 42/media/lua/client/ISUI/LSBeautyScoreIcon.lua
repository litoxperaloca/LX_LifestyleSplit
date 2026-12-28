-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSBeautyScoreIcon.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSBeautyScoreIcon.lua", {
    {
        id = "icono_de_belleza_del_que_muere",
        count = 1,
        find = [=[
local function BeautyScoreOnDeath()
	if not LSBeautyScoreIconInit then return; end
]=],
        repl = [=[
local function BeautyScoreOnDeath(dead)
	if not LSBeautyScoreIconInit then return; end
	if dead and LSBeautyScoreIconInit.character ~= dead then return; end
]=],
    },
})
