-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/XpSystem/ISUI/LSPerkUpdate.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/XpSystem/ISUI/LSPerkUpdate.lua", {
    {
        id = "nivel_de_cualquiera",
        group = "nivel",
        count = 1,
        find = [=[
	local character = getSpecificPlayer(0)
]=],
        repl = [=[
	local character = LXLS.isLocal(owner) and owner or getSpecificPlayer(0)
]=],
    },
    {
        id = "aviso_de_nivel_por_jugador",
        group = "nivel",
        count = 1,
        find = [=[
Events.LevelPerk.Add(ls_PerkUpdate.onLvlUp)]=],
        repl = [=[
LXLS.scopeField(ls_PerkUpdate, "str_cache")
LXLS.scopeField(ls_PerkUpdate, "perk_cache", function()
	local fresh = {}
	for name, v in pairs(ls_PerkUpdate.perk_cache) do fresh[name] = {false,false,v[3],v[4]}; end
	return fresh
end)
Events.LevelPerk.Add(LXLS.owned(ls_PerkUpdate.onLvlUp))]=],
    },
})
