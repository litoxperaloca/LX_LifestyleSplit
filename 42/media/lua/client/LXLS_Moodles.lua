--[[
    LX_LifestyleSplit - iconos de humor: un juego por jugador, en su mitad de la pantalla.

    El original crea unos 47 elementos de interfaz por personaje y los deja a todos en
    pantalla, dibujandose en cada cuadro aunque no se vean. Al entrar el jugador 2 creaba
    otros 47 para el jugador 1, encima de los primeros, y si moria uno se borraban los dos.

    Aca cada icono sigue siendo el de Lifestyle, pero solo esta en la interfaz mientras
    tiene algo para mostrar. Cuatro veces por segundo se revisa cual entra y cual sale.
]]

local REFRESH_MS = 250
local SHOW_FROM = 0.15 -- el nivel 1 de Lifestyle empieza en este valor

local columns = {} -- [num] = { player =, icons = { [nombre] = ui }, shown = { [nombre] = true } }
local caches = {}  -- [num] = datos de posicion de esa columna
local lastRefresh = 0

LXLS._columns = columns -- expuesto para las pruebas

local function removeAll(n)
    local column = columns[n]
    if not column then return end
    for name in pairs(column.shown) do column.icons[name]:removeFromUIManager() end
    columns[n] = nil
    caches[n] = nil
end

function LXLS.addMoodle(player, name, ui)
    if ui == nil then return end
    local n = LXLS.num(player)
    local column = columns[n]
    if column and column.player ~= player then
        removeAll(n)
        column = nil
    end
    if column == nil then
        column = { player = player, icons = {}, shown = {} }
        columns[n] = column
    end
    if column.shown[name] then column.icons[name]:removeFromUIManager() end
    column.icons[name], column.shown[name] = ui, nil
    lastRefresh = 0
end

function LXLS.dropMoodles(player)
    for n, column in pairs(columns) do
        if column.player == player then
            removeAll(n)
            return
        end
    end
end

local function refresh(column)
    local data = column.player:getModData().LSMoodles
    if data == nil then return end
    for name, ui in pairs(column.icons) do
        local moodle = data[name]
        local want = moodle ~= nil and ((moodle.Value or 0) >= SHOW_FROM or (moodle.Level or 0) ~= 0)
        if want and not column.shown[name] then
            ui.removed = nil
            ui:addToUIManager()
            ui:backMost() -- entra tarde a la lista: sin esto taparia las ventanas abiertas
            column.shown[name] = true
        elseif not want and column.shown[name] then
            ui:removeFromUIManager()
            column.shown[name] = nil
        end
    end
end

function LXLS.tickMoodles()
    local now = LXLS.now()
    if now >= lastRefresh and now - lastRefresh < REFRESH_MS then return end
    lastRefresh = now
    -- Con la interfaz oculta (tecla V) un icono nuevo quedaria visible.
    if ISUIHandler and ISUIHandler.allUIVisible == false then return end
    for _, column in pairs(columns) do refresh(column) end
end

-- Un calculo de posiciones por jugador; el original compartia uno solo y lo rehacia
-- varias veces por cuadro.
function LXLS.moodleCache(player)
    local n = LXLS.num(player)
    local cache = caches[n]
    if cache == nil or cache.player ~= player then
        cache = { stamp = -1, player = player }
        caches[n] = cache
    end
    return cache
end

function LXLS.moodleX(player, width, margin)
    local left, _, viewWidth = LXLS.viewport(LXLS.num(player))
    return left + viewWidth - width - (margin or 10)
end

-- Arriba de todo va la columna del juego base: se arranca a su misma altura.
function LXLS.moodleY(player)
    local n = LXLS.num(player)
    local column = LXLS.split() and UIManager.getMoodleUI and UIManager.getMoodleUI(n) or nil
    local y = column and tonumber(column:getY())
    if y then return y end
    local _, top = LXLS.viewport(n)
    return top + 120
end

-- Con mouse el nombre y la descripcion salen al pasar por encima. Con mando se muestran unos segundos
-- cuando el icono aparece o cambia, y todos mientras se tiene abierta la rueda del boton Back.
local HINT_MS = 6000
local hints = {} -- [num] = { player =, level = { [nombre] = nivel }, untilMs = { [nombre] = ms } }

function LXLS.moodleHint(player, name)
    local bind = player:getJoypadBind()
    if bind == -1 then return false end
    local n = LXLS.num(player)
    local h = hints[n]
    if h == nil or h.player ~= player then
        h = { player = player, level = {}, untilMs = {} }
        hints[n] = h
    end
    local moodle = player:getModData().LSMoodles[name]
    local level, now = moodle and moodle.Level or 0, LXLS.now()
    if h.level[name] ~= level then
        h.level[name] = level
        h.untilMs[name] = now + HINT_MS
    end
    if now < (h.untilMs[name] or 0) then return true end
    local wheel = getPlayerBackButtonWheel and getPlayerBackButtonWheel(n)
    return wheel ~= nil and wheel:isReallyVisible() == true
end
