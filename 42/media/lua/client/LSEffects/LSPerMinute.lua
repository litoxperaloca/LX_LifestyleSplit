-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/LSEffects/LSPerMinute.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/LSEffects/LSPerMinute.lua", {
    {
        id = "minuto_por_jugador",
        count = 1,
        find = [=[
Events.EveryOneMinute.Add(LSEveryMinute);]=],
        repl = [=[
-- LXLS: el animo acumulado es de cada jugador; el segundo corre un cuadro despues.
LXLS.scopeField(LSMoodHandler, "PerMin", function() return {} end)
LXLS.scopeField(LSMoodHandler, "PerTenMin", function() return {} end)
LXLS.scopeField(LSMoodHandler, "PerHour", function() return {} end)
Events.EveryOneMinute.Add(LXLS.perPlayer(LSEveryMinute, { later = true }));]=],
    },
    {
        id = "minuto_sin_inventario",
        count = 1,
        find = [=[
    for i,v in ipairs(getPlayerInventory(playerNum).inventoryPane.inventoryPage.backpacks) do
]=],
        repl = [=[
	if not getPlayerInventory(playerNum) or not getPlayerLoot(playerNum) then return; end -- LXLS: personaje recien creado
    for i,v in ipairs(getPlayerInventory(playerNum).inventoryPane.inventoryPage.backpacks) do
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
