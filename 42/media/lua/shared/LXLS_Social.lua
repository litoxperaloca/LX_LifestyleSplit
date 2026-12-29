--[[
    LX_LifestyleSplit - lo social entre los jugadores de esta maquina: baile en pareja y grupal,
    ensenar, duos y escuchar al que toca.

    Lifestyle ya lo tiene resuelto para un servidor: un jugador le manda un aviso al servidor y este se
    lo pasa al otro, y a cada uno se lo reconoce por su id y su nombre de red. En pantalla dividida todos
    comparten el mismo id y ese segundo tramo no existe. Aca:
      - cada jugador local tiene un id y un nombre propios (player:lxlsID() y player:lxlsName());
      - LXLS.serverSend entrega en el cuadro siguiente lo que el servidor le mandaria al otro.
    El protocolo, las reglas y las animaciones son los de Lifestyle.

    En un servidor, o con un solo jugador, todo devuelve lo mismo que el juego.
]]

local BASE = 9000 -- lejos de los ids de red, que son un short chico

local function here()
    return not isClient() and not isServer() and LXLS.split()
end

-- Hay otro jugador con quien interactuar: en un servidor o en esta pantalla.
function LXLS.social()
    return isClient() or here()
end

function LXLS.id(player)
    if here() and LXLS.isLocal(player) then return BASE + LXLS.num(player) end
    return player:getOnlineID()
end

function LXLS.name(player)
    if here() and LXLS.isLocal(player) then return "LXLS" .. LXLS.num(player) end
    return player:getUsername()
end

function LXLS.byId(id)
    if type(id) == "number" and id >= BASE and id <= BASE + 3 and here() then return getSpecificPlayer(id - BASE) end
    return getPlayerByOnlineID(id)
end

function LXLS.online()
    if not here() then return getOnlinePlayers() end
    local list = {}
    for n = 0, 3 do list[#list + 1] = LXLS.alive(n) end
    return { size = function() return #list end, get = function(_, i) return list[i + 1] end }
end

-- El otro esta ocupado? Quien invita no: esta esperando la respuesta. En un servidor eso no se ve desde la
-- maquina del invitado, asi que Lifestyle no lo contempla.
function LXLS.busy(player)
    if here() and LXLS.isLocal(player) then
        local queue = ISTimedActionQueue.getTimedActionQueue(player)
        local action = queue and queue.queue and queue.queue[1]
        if action and (action.Type == "LSWaitForInteraction" or action.Type == "LSSKAction") then return false end
    end
    return player:hasTimedActions()
end

-- Metodos nuevos, con nombre propio: no cambian ninguno del juego.
local methods = __classmetatables and IsoPlayer and __classmetatables[IsoPlayer.class]
if methods and methods.__index then
    methods.__index.lxlsID = LXLS.id
    methods.__index.lxlsName = LXLS.name
end

-- =====================================================================
-- Lo que el servidor le pasaria al otro jugador
-- =====================================================================

local RELAY = {}
for _, command in ipairs({ "Social_InfoSent", "Social_InfoRequested", "WasAskedToInteract", "ChangeInteractionState",
    "DanceCouple", "DanceGroup", "IsListeningToMusic", "IsListeningToDJ", "IsStartingDuet" }) do RELAY[command] = true end

local mail = {}

-- En lugar de sendServerCommand en los comandos de servidor de Lifestyle, que en un jugador corren aca mismo.
function LXLS.serverSend(...)
    local target, module, command, args = ...
    if here() and module == "LS" and RELAY[command] then
        if target then mail[#mail + 1] = { target = target, command = command, args = args } end
        return
    end
    return sendServerCommand(...)
end

local function deliver()
    local batch = mail
    mail = {}
    for _, letter in ipairs(batch) do
        if LXLS.receive and LXLS.alive(LXLS.num(letter.target)) == letter.target then
            LXLS.as(letter.target, LXLS.receive, "LS", letter.command, letter.args)
        end
    end
end

-- =====================================================================
-- Teclas: son de quien usa el teclado
-- =====================================================================

-- Con mando, B corta cualquier accion y mover el stick termina el baile: lo hace el juego.
function LXLS.keyDown(character, key)
    if LXLS.split() and character:getJoypadBind() ~= -1 then return false end
    return isKeyDown(key)
end

function LXLS.runHeld(character, held)
    if LXLS.split() and character:getJoypadBind() ~= -1 then return false end
    return held("Run") or held("Sprint")
end

-- =====================================================================
-- Duos
-- =====================================================================

-- Cada uno elige su parte y espera. En un servidor alguien da la entrada con X; aca, cuando los dos
-- estan listos y cerca, arrancan juntos solos. Quien espera sin companero arranca con X de su mando.
LXLS.DUET_WAIT_MS = 1500
LXLS.DUET_RANGE = 8
local duetSince, duetCheck = nil, 0

local function waiting(n)
    local player = LXLS.alive(n)
    return player and player:getModData().WaitingDuet and player or nil
end

local function near(a, b)
    return math.abs(a:getX() - b:getX()) <= LXLS.DUET_RANGE and math.abs(a:getY() - b:getY()) <= LXLS.DUET_RANGE
        and a:getZ() == b:getZ() and a:isOutside() == b:isOutside()
end

local function tickDuet()
    local now = LXLS.now()
    if now >= duetCheck and now - duetCheck < 100 then return end
    duetCheck = now
    local ready = {}
    for n = 0, 3 do
        local player = waiting(n)
        if player and player:getJoypadBind() ~= -1 and isJoypadPressed(player:getJoypadBind(), Joypad.XButton) then
            player:getModData().WaitingDuet = false
        elseif player then
            for m = 0, 3 do
                local other = m ~= n and waiting(m) or nil
                if other and near(player, other) then ready[#ready + 1] = player; break end
            end
        end
    end
    if #ready < 2 then duetSince = nil; return end
    duetSince = duetSince or now
    if now - duetSince < LXLS.DUET_WAIT_MS then return end
    duetSince = nil
    for _, player in ipairs(ready) do player:getModData().WaitingDuet = false end
end

-- =====================================================================
-- DJ: Lifestyle tiene una sola consola para todos
-- =====================================================================

local djs, ended = {}, {}

function LXLS.djStart(character)
    djs[LXLS.num(character)] = character
end

function LXLS.djStop(character)
    local n = LXLS.num(character)
    djs[n], ended[n] = nil, true
end

function LXLS.isDJ(character)
    return not LXLS.split() or djs[LXLS.num(character)] == character
end

-- Una vez por cada DJ que termina, para avisarle a quien lo escuchaba.
function LXLS.djEnded(character, flag)
    if not LXLS.split() then return flag end
    local n = LXLS.num(character)
    local was = ended[n]
    ended[n] = nil
    return was == true
end

function LXLS.djPlayer()
    if LXLS.split() then
        for n = 0, 3 do if djs[n] and LXLS.alive(n) == djs[n] then return djs[n] end end
    end
    return LXLS.player()
end

-- El teclado toca la consola solo si el DJ es quien lo usa. Con mando se toca desde la ventana.
function LXLS.djKey(key)
    local player = LXLS.djPlayer()
    if LXLS.split() and player and player:getJoypadBind() ~= -1 then return end
    LS_DJBooth.keyPress(key)
end

-- =====================================================================

function LXLS.tickSocial()
    if #mail > 0 then deliver() end
    if here() then tickDuet() end
end
