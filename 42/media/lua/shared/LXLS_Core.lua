--[[
    LX_LifestyleSplit - nucleo (global LXLS)

    1) Cargador de parches: cada archivo de este mod que vive en la MISMA ruta que uno de
       Lifestyle: Hobbies lee el ORIGINAL instalado, aplica reemplazos literales verificados
       y ejecuta el resultado en memoria. Nada del autor se redistribuye ni se pisa en disco.
       Si Lifestyle cambia y un parche no encaja, ese parche se omite, se avisa en
       console.txt y el resto sigue andando.
    2) "Turno" de un jugador: Lifestyle pregunta getPlayer() en todos lados. En pantalla
       dividida esa funcion devuelve al jugador 1 en los eventos por minuto y al ULTIMO en
       OnTick y al dibujar. Aca se ejecuta el mismo codigo una vez por jugador, con
       getPlayer() apuntando a quien corresponde mientras dura.

    Con un solo jugador en la maquina todo toma el camino original.
]]

LXLS = LXLS or {}
LXLS.TARGET_MOD = "LifestyleHobbies"
LXLS.TARGET_VERSION = "0.4.2.0"
LXLS.VERSION = "1.0.0"
LXLS.report = LXLS.report or {}

local function log(text)
    print("[LXLS] " .. tostring(text))
end
LXLS.log = log

-- =====================================================================
-- Cargador de parches de texto
-- =====================================================================

local function readModFile(modId, rel)
    local ok, reader = pcall(getModFileReader, modId, rel, false)
    if not ok or not reader then return nil end
    local lines = {}
    local line = reader:readLine()
    while line ~= nil do
        lines[#lines + 1] = line
        line = reader:readLine()
    end
    reader:close()
    return table.concat(lines, "\n") .. "\n"
end

local function escapePattern(s)
    return (string.gsub(s, "[%^%$%(%)%%%.%[%]%*%+%-%?]", function(c) return "%" .. c end))
end

-- Reemplazo literal (sin patrones). Devuelve texto nuevo y cantidad de reemplazos.
local function plainReplace(src, find, repl)
    local pat = escapePattern(find)
    local parts, pos, count = {}, 1, 0
    while true do
        local s, e = string.find(src, pat, pos)
        if not s then break end
        parts[#parts + 1] = string.sub(src, pos, s - 1)
        parts[#parts + 1] = repl
        pos = e + 1
        count = count + 1
    end
    parts[#parts + 1] = string.sub(src, pos)
    return table.concat(parts), count
end

-- Aplica la lista. Los parches con el mismo `group` dependen entre si: entran todos o
-- ninguno, para no dejar un archivo a medio convertir si el original cambia.
local function applyPatches(src, patches)
    local text, applied, skipped = src, {}, {}
    local done = {}
    for index, p in ipairs(patches) do
        if not done[index] then
            local batch = { index }
            if p.group then
                for other = index + 1, #patches do
                    if patches[other].group == p.group then batch[#batch + 1] = other end
                end
            end
            local trial, problem = text, nil
            for _, i in ipairs(batch) do
                local q = patches[i]
                local changed, n = plainReplace(trial, q.find, q.repl)
                if n ~= (q.count or 1) then
                    problem = q.id .. " (encontrado " .. n .. ", esperado " .. (q.count or 1) .. ")"
                    break
                end
                trial = changed
            end
            for _, i in ipairs(batch) do
                done[i] = true
                if problem == nil then applied[#applied + 1] = patches[i].id end
            end
            if problem == nil then
                text = trial
            else
                skipped[#skipped + 1] = (p.group and ("grupo " .. p.group .. ": ") or "") .. problem
            end
        end
    end
    return text, applied, skipped
end

LXLS._plainReplace = plainReplace -- expuestos para las pruebas
LXLS._applyPatches = applyPatches

-- rel: ruta dentro de Lifestyle ("media/lua/client/LSMoodleManager.lua").
-- Devuelve lo mismo que devolveria el original: algunos archivos se cargan con require().
function LXLS.Load(rel, patches)
    local src = readModFile(LXLS.TARGET_MOD, rel)
    if not src then
        log("ERROR: no pude leer " .. rel .. " de " .. LXLS.TARGET_MOD
            .. ". Lifestyle activo? (archivo NO cargado)")
        return nil
    end
    local patched, applied, skipped = applyPatches(src, patches)
    local chunk, err = loadstring(patched, "@Lifestyle/" .. rel)
    if not chunk then
        log("ERROR compilando " .. rel .. " parcheado: " .. tostring(err)
            .. " -> uso el ORIGINAL sin parches")
        applied = {}
        chunk, err = loadstring(src, "@Lifestyle/" .. rel)
        if not chunk then
            log("ERROR compilando el original " .. rel .. ": " .. tostring(err))
            return nil
        end
    end
    LXLS.report[rel] = { applied = applied, skipped = skipped, total = #patches }
    if #skipped > 0 then
        log(rel .. ": " .. #applied .. "/" .. #patches .. " parches OK, OMITIDOS: "
            .. table.concat(skipped, "; "))
    else
        log(rel .. ": " .. #applied .. "/" .. #patches .. " parches OK")
    end
    if LXLS.DRY_RUN then return nil end -- solo lo usan las pruebas offline
    return chunk()
end

-- =====================================================================
-- Jugadores y viewports
-- =====================================================================

local MAX_LOCAL = 3 -- indices 0 a 3

function LXLS.now()
    return getTimestampMs and tonumber(getTimestampMs()) or 0
end

function LXLS.split()
    return (tonumber(getNumActivePlayers and getNumActivePlayers()) or 0) > 1
end

-- Acepta numero, IsoPlayer o nil (= jugador 1).
function LXLS.num(playerOrNumber)
    if type(playerOrNumber) == "number" then return playerOrNumber end
    if playerOrNumber == nil then return 0 end
    return math.max(0, tonumber(playerOrNumber:getPlayerNum()) or 0)
end

-- Jugador local vivo con ese indice, o nil.
local function alive(n)
    local player = getSpecificPlayer(n)
    if player ~= nil and not player:isDead() then return player end
    return nil
end
LXLS.alive = alive

function LXLS.isLocal(who)
    if who == nil then return false end
    for n = 0, MAX_LOCAL do
        if getSpecificPlayer(n) == who then return true end
    end
    return false
end

-- Cuantos jugadores locales vivos hay (minimo 1, sirve de divisor).
function LXLS.count()
    if not LXLS.split() then return 1 end
    local total = 0
    for n = 0, MAX_LOCAL do if alive(n) then total = total + 1 end end
    return math.max(1, total)
end

function LXLS.anyAlive(except)
    for n = 0, MAX_LOCAL do
        local player = alive(n)
        if player and player ~= except then return true end
    end
    return false
end

function LXLS.asPlayer(playerOrNumber)
    if type(playerOrNumber) == "number" then return getSpecificPlayer(playerOrNumber) end
    return playerOrNumber or getSpecificPlayer(0)
end

function LXLS.viewport(n)
    n = LXLS.num(n)
    local left, top, width, height = getPlayerScreenLeft(n), getPlayerScreenTop(n),
        getPlayerScreenWidth(n), getPlayerScreenHeight(n)
    if not width or width <= 0 or not height or height <= 0 then
        return 0, 0, getCore():getScreenWidth(), getCore():getScreenHeight()
    end
    return left, top, width, height
end

-- =====================================================================
-- Turno de un jugador
-- =====================================================================

local scopePlayer, scopeNum = nil, nil
local secondary = false -- true mientras corre el segundo jugador (o los siguientes) de una vuelta

local function scopedGetPlayer() return scopePlayer end

-- Campos de tablas globales que Lifestyle comparte y tienen que ser de cada jugador
-- (por ejemplo LSMoodHandler.PerMin, donde se acumula el animo de cada minuto). Fuera de
-- un turno siempre estan cargados los del jugador 1.
local fields, holder = {}, 0
local forgetters = {}

function LXLS.scopeField(tbl, key, init)
    for _, f in ipairs(fields) do
        if f.tbl == tbl and f.key == key then return end
    end
    fields[#fields + 1] = { tbl = tbl, key = key, init = init, store = {}, has = {} }
end

local function fieldInit(f)
    if f.init then return f.init() end
    return nil
end

local function switchFields(n)
    if n == holder then return end
    for i = 1, #fields do
        local f = fields[i]
        f.store[holder], f.has[holder] = f.tbl[f.key], true
        if not f.has[n] then f.store[n], f.has[n] = fieldInit(f), true end
        f.tbl[f.key] = f.store[n]
    end
    holder = n
end

local failures = {}
local function report(message, trace)
    local key = tostring(message)
    failures[key] = (failures[key] or 0) + 1
    if failures[key] <= 3 then
        log("ERROR en el turno del jugador " .. tostring((scopeNum or 0) + 1) .. ": " .. key
            .. (trace and ("\n" .. tostring(trace)) or ""))
    end
    LXLS.lastError = key
end

-- Ejecuta fn(...) con getPlayer() = player. Si falla lo anota en console.txt y sigue: un
-- error de un jugador no puede dejar al otro sin su turno ni getPlayer() cambiado.
function LXLS.as(player, fn, ...)
    if player == nil then return fn(...) end
    local prevPlayer, prevNum, prevGet = scopePlayer, scopeNum, getPlayer
    scopePlayer, scopeNum = player, LXLS.num(player)
    getPlayer = scopedGetPlayer
    switchFields(scopeNum)
    local ok, a, b, c = pcall(fn, ...)
    if not ok then report(a, b) end
    scopePlayer, scopeNum = prevPlayer, prevNum
    getPlayer = prevGet
    switchFields(prevNum or 0)
    if ok then return a, b, c end
    return nil
end

-- Jugador del turno; fuera de un turno, el 1 (lo que el original escribia a mano).
function LXLS.me()
    return scopePlayer or getSpecificPlayer(0)
end

-- true para el primer jugador de la vuelta: sirve para lo que va una sola vez.
function LXLS.first()
    return not secondary
end

-- fn(...) una vez por cada jugador local vivo, ya mismo.
function LXLS.each(fn, ...)
    if not LXLS.split() then return fn(...) end
    local before, started = secondary, false
    for n = 0, MAX_LOCAL do
        local player = alive(n)
        if player then
            secondary = started
            started = true
            LXLS.as(player, fn, ...)
        end
    end
    secondary = before
end

local function copyOf(source)
    local copy = {}
    for key, value in pairs(source) do copy[key] = value end
    return copy
end

local pending = {}
local function runPending()
    local job = table.remove(pending, 1)
    if job and alive(job.num) == job.player then
        local before = secondary
        secondary = true
        job.run(job.player)
        secondary = before
    end
end

-- Envuelve un manejador de evento periodico para que corra una vez por jugador.
--   save(s) / load(s): contadores "local" del archivo que son de cada jugador. Sin esto
--                      dos turnos por hora cuentan como dos horas.
--   init(s, n):        ajuste del estado inicial de un jugador nuevo.
--   later:             los demas jugadores corren en los cuadros siguientes, uno por
--                      cuadro: reparte el trabajo pesado en vez de duplicar el tiron.
function LXLS.perPlayer(fn, opts)
    opts = opts or {}
    local save, load, states, loaded, initial = opts.save, opts.load, {}, 0, nil
    if save then
        initial = {}
        save(initial)
    end
    local function fresh(n)
        local state = copyOf(initial)
        if opts.init then opts.init(state, n) end
        return state
    end
    local function use(n)
        if not save or loaded == n then return end
        states[loaded] = states[loaded] or {}
        save(states[loaded])
        states[n] = states[n] or fresh(n)
        load(states[n])
        loaded = n
    end
    if save then
        forgetters[#forgetters + 1] = function(n)
            states[n] = nil
            if loaded == n then load(fresh(n)) end
        end
    end
    local function run(player, ...)
        use(LXLS.num(player))
        LXLS.as(player, fn, ...)
    end
    return function(...)
        if not LXLS.split() then
            use(0)
            return fn(...)
        end
        if opts.later then
            for i = 1, #pending do
                if pending[i].run == run then
                    while #pending > 0 do runPending() end
                    break
                end
            end
        end
        local before, started = secondary, false
        for n = 0, MAX_LOCAL do
            local player = alive(n)
            if player then
                if started and opts.later then
                    pending[#pending + 1] = { run = run, player = player, num = n }
                else
                    secondary = started
                    run(player, ...)
                end
                started = true
            end
        end
        secondary = before
    end
end

-- Para eventos cuyo primer dato es el jugador que lo provoco (golpes, niveles, OnPlayerUpdate).
function LXLS.owned(fn)
    return function(owner, ...)
        if scopePlayer ~= owner and LXLS.split() and LXLS.isLocal(owner) then
            return LXLS.as(owner, fn, owner, ...)
        end
        return fn(owner, ...)
    end
end

-- Para OnCreatePlayer(indice, jugador): el original ignoraba a quien se creaba.
function LXLS.onCreate(fn)
    return function(index, player)
        if player ~= nil and getPlayer() ~= player then
            return LXLS.as(player, fn, index, player)
        end
        return fn(index, player)
    end
end

-- Tabla de banderas de un archivo: cada jugador tiene las suyas, salvo las claves `shared`.
function LXLS.perPlayerTable(values, shared)
    local common, cells, isShared = {}, {}, {}
    for _, key in ipairs(shared or {}) do
        isShared[key] = true
        common[key] = values[key]
    end
    local function cell()
        local n = scopeNum or 0
        local own = cells[n]
        if own == nil then
            own = copyOf(values)
            cells[n] = own
        end
        return own
    end
    forgetters[#forgetters + 1] = function(n) cells[n] = nil end
    return setmetatable({}, {
        __index = function(_, key)
            if isShared[key] then return common[key] end
            return cell()[key]
        end,
        __newindex = function(_, key, value)
            if isShared[key] then common[key] = value else cell()[key] = value end
        end,
    })
end

-- Personaje nuevo: no hereda contadores ni animo acumulado del anterior.
function LXLS.forget(n)
    for _, forget in ipairs(forgetters) do forget(n) end
    for _, f in ipairs(fields) do
        if holder == n then f.tbl[f.key] = fieldInit(f) else f.store[n], f.has[n] = nil, false end
    end
end

-- Turnos alternados: cada llamada devuelve al siguiente jugador vivo.
local turns = {}
function LXLS.turn(kind)
    if not LXLS.split() then return getSpecificPlayer(0) end
    local last = turns[kind] or MAX_LOCAL
    for step = 1, MAX_LOCAL + 1 do
        local n = (last + step) % (MAX_LOCAL + 1)
        local player = alive(n)
        if player then
            turns[kind] = n
            return player
        end
    end
    return getSpecificPlayer(0)
end

-- =====================================================================
-- Ambiciones: manejadores de eventos compartidos
-- =====================================================================

local function ambition(player, name)
    local list = player and player:getModData().Ambitions
    local ambt = list and list[name]
    if ambt and not ambt.disable then return ambt end
    return nil
end

function LXLS.using(player, name)
    local ambt = ambition(player, name)
    return ambt ~= nil and (ambt.isActive == true or ambt.completed == true)
end

-- Algun jugador local la tiene activa.
function LXLS.wants(name)
    for n = 0, MAX_LOCAL do
        local ambt = ambition(alive(n), name)
        if ambt and ambt.isActive then return true end
    end
    return false
end

-- Agrega un manejador sin duplicarlo: ahora la bandera "ya lo agregue" es de cada jugador.
-- No sirve sacarlo y volver a ponerlo: si pasa dentro del mismo evento, el juego se saltea
-- el manejador siguiente de la lista.
local installed = {}
function LXLS.on(eventName, fn)
    installed[eventName] = installed[eventName] or {}
    if installed[eventName][fn] then return end
    installed[eventName][fn] = true
    Events[eventName].Add(fn)
end

-- Saca el manejador solo si ningun OTRO jugador local usa esa ambicion.
function LXLS.off(name, eventName, fn)
    if LXLS.split() then
        for n = 0, MAX_LOCAL do
            if n ~= scopeNum and LXLS.using(alive(n), name) then return end
        end
    end
    if installed[eventName] then installed[eventName][fn] = nil end
    Events[eventName].Remove(fn)
end

-- Ultimo zombi golpeado por cada jugador, para saber de quien es la muerte. Antes habia un
-- solo casillero: si los dos peleaban a la vez las muertes se perdian o iban al jugador 1.
local marks = {}
function LXLS.mark(kind, attacker, target)
    if not LXLS.isLocal(attacker) then return end
    marks[kind] = marks[kind] or {}
    local id, num = tostring(target), LXLS.num(attacker)
    for _, byPlayer in pairs(marks) do -- la muerte es del ultimo que le pego
        for n = 0, MAX_LOCAL do
            if n ~= num and byPlayer[n] == id then byPlayer[n] = nil end
        end
    end
    marks[kind][num] = id
end

function LXLS.killer(kind, zombie)
    local byPlayer = marks[kind]
    if byPlayer == nil or zombie == nil then return nil end
    local id = nil
    for n = 0, MAX_LOCAL do
        if byPlayer[n] ~= nil then
            id = id or tostring(zombie)
            if byPlayer[n] == id then
                byPlayer[n] = nil
                return getSpecificPlayer(n)
            end
        end
    end
    return nil
end

-- Danza macabra guia zombis alrededor de UN musico: el que la completo y esta tocando.
function LXLS.danseur()
    local candidate = nil
    for n = 0, MAX_LOCAL do
        local player = alive(n)
        local ambt = ambition(player, "LSDanseMacabre")
        if ambt and ambt.completed then
            if player:getModData().PlayingInstrument then return player end
            candidate = candidate or player
        end
    end
    return candidate or getSpecificPlayer(0)
end

-- =====================================================================
-- Rocola, bola disco y otros objetos: valen para cualquier jugador cercano
-- =====================================================================

function LXLS.nearestXY(player, x, y)
    if not LXLS.split() then return player end
    local best, bestDist = player, nil
    for n = 0, MAX_LOCAL do
        local other = alive(n)
        if other then
            local dx, dy = other:getX() - x, other:getY() - y
            local dist = dx * dx + dy * dy
            if bestDist == nil or dist < bestDist then best, bestDist = other, dist end
        end
    end
    return best
end

-- Lifestyle guarda los objetos en listas y no los saca cuando su zona se descarga: un objeto sin casilla no tiene
-- posicion, y pedirsela da error.
local function onMap(object)
    return object ~= nil and (object.getSquare == nil or object:getSquare() ~= nil)
end

-- La misma lista sin los objetos que ya no estan en el mapa (casi siempre estan todos: no se copia).
function LXLS.onMap(list)
    for _, object in ipairs(list) do
        if not onMap(object) then
            local kept = {}
            for _, other in ipairs(list) do
                if onMap(other) then kept[#kept + 1] = other end
            end
            return kept
        end
    end
    return list
end

function LXLS.nearest(player, object)
    if not LXLS.split() or not onMap(object) or object.getX == nil then return player end
    return LXLS.nearestXY(player, object:getX(), object:getY())
end

local function within(player, x, y, range)
    return math.abs(player:getX() - x) <= range and math.abs(player:getY() - y) <= range
end

-- Junta las rocolas que suenan; con un jugador devuelve true, como el original.
function LXLS.jukeNear(found, object)
    if not LXLS.split() then return true end
    if type(found) ~= "table" then found = {} end
    found[#found + 1] = { x = object:getX(), y = object:getY() }
    return found
end

-- set(modData, valor) para cada jugador segun SU distancia a las rocolas encontradas.
function LXLS.setListening(player, found, set)
    if not LXLS.split() then
        set(player:getModData(), found)
        return
    end
    for n = 0, MAX_LOCAL do
        local other = alive(n)
        if other then
            local near = nil
            if type(found) == "table" then
                for _, spot in ipairs(found) do
                    if within(other, spot.x, spot.y, 30) then near = true end
                end
            end
            set(other:getModData(), near)
        end
    end
end

function LXLS.markNear(player, object, range, key)
    if not LXLS.split() then
        player:getModData()[key] = true
        return
    end
    for n = 0, MAX_LOCAL do
        local other = alive(n)
        if other and within(other, object:getX(), object:getY(), range) then
            other:getModData()[key] = true
        end
    end
end

function LXLS.anySitting()
    if not LXLS.split() then return false end
    for n = 0, MAX_LOCAL do
        local player = alive(n)
        if player and player:isSittingOnFurniture() then return true end
    end
    return false
end

-- Hay una sola salida de audio: la musica del juego vuelve cuando nadie mas escucha.
function LXLS.otherListening(player)
    if not LXLS.split() then return false end
    for n = 0, MAX_LOCAL do
        local other = alive(n)
        if other and other ~= player then
            local data = other:getModData()
            if data.IsListeningToJukebox or data.IsListeningToDJ or data.PlayingInstrument then return true end
        end
    end
    return false
end

-- =====================================================================
-- Eventos propios
-- =====================================================================

if not (isServer and isServer()) then
    Events.OnTick.Add(function()
        if #pending > 0 then runPending() end
        if LXLS.tickMoodles then LXLS.tickMoodles() end
    end)
    -- Este archivo carga antes que los de Lifestyle, asi que corre primero en OnCreatePlayer.
    Events.OnCreatePlayer.Add(function(index, player)
        LXLS.forget(LXLS.num(player or index))
    end)
end

return LXLS
