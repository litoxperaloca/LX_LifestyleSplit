--[[
    LX_LifestyleSplit - ventanas de Lifestyle con mando y dentro de la mitad de su dueno.

    No se tocan los archivos de esas ventanas: se envuelven sus metodos cuando el juego ya
    termino de cargar los mods. A cada una se le agrega:
      - lugar: centrada en la mitad del jugador que la abrio; si no entra a lo ancho, se
        achica con el escalado que ya trae Lifestyle (LSUIScale);
      - mando: toma el foco al abrirse y lo suelta al cerrarse. La cruceta mueve, A aprieta
        o entra a una lista, B vuelve o cierra, X e Y son los atajos que se dibujan.

    Con un solo jugador el lugar no cambia; sin mando, tampoco la navegacion.
]]

local W = {}
LXLS.Windows = W

-- b / x / y: campo de la ventana con el boton para esa tecla.
-- skip: controles que no son para el mando (fondos, imagenes, listas de solo lectura).
-- place: "center" (por defecto), "parent" (encima de la ventana que la abrio),
--        "right" (avisos en la esquina), "bottom" o "own" (se ubica sola).
local SPECS = {
    LSPlaylistMenu = { ownPad = true },
    PlaylistImportConfirm = { b = "ok" },
    WardrobeConfirm = { b = "ok" },
    LSMirrorMenu = { b = "XButton", y = "confirmChangesButton", x = "resetAllButton", mirror = true },
    LSArtMenu = { b = "CloseButton", y = "confirmChangesButton" },
    LSAmbitionsMenu = { b = "CloseButton", y = "categorySelectButton", x = "IconBtn",
        skip = { "DescriptionImageBkg", "DescriptionImage", "Descriptiongoal1Image", "Descriptiongoal2Image",
            "Descriptiongoal3Image", "Descriptiongoal4Image", "Descriptiongoal5Image", "Descriptiongoal6Image" } },
    LSAmbitionsConfMenu = { b = "CloseButton", place = "parent" },
    LSProductionMenu = { b = "CloseButton", y = "researchBtn", x = "sGBtn", skip = { "bkgBtn", "statsSL", "resSL" } },
    LSProductionInvPanel = { b = "CloseButton", place = "parent" },
    LSResearchMenu = { b = "CloseButton", y = "researchBtn", x = "sIBtn", skip = { "bkgBtn" } },
    LSResearchInvPanel = { b = "CloseButton", place = "parent" },
    LSInvForgetPanel = { b = "CloseButton" },
    LSWarn = { b = "ok", shade = "UIDark" },
    DJSoundboardOverlay = { b = "ok", place = "bottom", images = true },
    LSS3Management = { ownPad = true, place = "own", zones = true },
    LSNote = { noPad = true, place = "right" },
    LSAmbtNote = { noPad = true, place = "right" },
}

-- =====================================================================
-- De quien es la ventana
-- =====================================================================

local function parentWindow(window)
    local parent = window.ambtUI or rawget(window, "parent")
    if type(parent) == "table" and parent.isReallyVisible then return parent end
    return nil
end

local function ownerOf(window)
    local who = window.character or window.playerNum or window.player
    if who == nil then
        local parent = parentWindow(window)
        who = parent and (parent.character or parent.playerNum or parent.player)
    end
    if type(who) == "number" then return who end
    if type(who) == "boolean" or who == nil then return 0 end
    return LXLS.num(who)
end
W.ownerOf = ownerOf

-- =====================================================================
-- Tamano y lugar
-- =====================================================================

local MARGIN = 16
local view = nil -- { w, h } de la mitad mientras se arma una ventana que hay que ajustar

local function wrapScale()
    local oldActive, oldFactor = LSUIScale.active, LSUIScale.factor
    LSUIScale.active = function() return view ~= nil or oldActive() end
    LSUIScale.factor = function(w, h)
        if view == nil then return oldFactor(w, h) end
        return math.min(oldFactor(w, h), (view.w - MARGIN) / w, (view.h - MARGIN) / h)
    end
end

-- Arma la ventana; si no entra en la mitad del jugador, lo hace con el escalado prendido.
local function build(window, n, spec, initialise, ...)
    local _, _, vw, vh = LXLS.viewport(n)
    -- Los campos y no getWidth(): ese crea el objeto Java antes de tiempo.
    local w, h = window.width or 0, window.height or 0
    local tight = LXLS.split() and spec.place ~= "own" and spec.place ~= "right"
        and (w + MARGIN > vw or h + MARGIN > vh or LSUIScale.active())
    local before = view
    if tight then view = { w = vw, h = vh } end
    local player = getSpecificPlayer(n)
    local ok, err, trace = true, nil, nil
    if player and getPlayer() ~= player then
        local done = false
        LXLS.as(player, function(self, ...)
            initialise(self, ...)
            done = true
        end, window, ...)
        ok, err = done, LXLS.lastError
    else
        ok, err, trace = pcall(initialise, window, ...)
    end
    view = before
    -- Una ventana a medio armar no se tiene que abrir: se queda con el mando.
    if not ok then
        if trace then LXLS.log("ERROR armando una ventana: " .. tostring(err) .. "\n" .. tostring(trace)) end
        error(err)
    end
end

local function place(window, n, spec)
    if not LXLS.split() or spec.place == "own" then return end
    local left, top, vw, vh = LXLS.viewport(n)
    local w, h = window:getWidth(), window:getHeight()
    local x, y
    if spec.place == "parent" and parentWindow(window) then
        local parent = parentWindow(window)
        x, y = parent:getX(), parent:getY()
    elseif spec.place == "right" then
        x = left + vw - (getCore():getScreenWidth() - window:getX())
        y = top + window:getY() * vh / getCore():getScreenHeight()
    elseif spec.place == "bottom" then
        x, y = left + (vw - w) / 2, top + vh - h - MARGIN / 2
    else
        x, y = left + (vw - w) / 2, top + (vh - h) / 2
    end
    window:setX(math.floor(math.max(left, math.min(left + math.max(0, vw - w), x))))
    window:setY(math.floor(math.max(top, math.min(top + math.max(0, vh - h), y))))
    local shade = spec.shade and window[spec.shade]
    if shade then -- fondo oscuro: solo la mitad de ese jugador
        shade:setX(left - window:getX())
        shade:setY(top - window:getY())
        shade:setWidth(vw)
        shade:setHeight(vh)
    end
end

-- =====================================================================
-- Foco
-- =====================================================================

local function hasPad(n)
    return JoypadState ~= nil and JoypadState.players[n + 1] ~= nil
end

local function takeFocus(window, n)
    if hasPad(n) then setJoypadFocus(n, window) end
end

local function dropFocus(window, n)
    if not hasPad(n) or not isJoypadFocusOnElementOrDescendant(n, window) then return end
    local parent = parentWindow(window)
    setJoypadFocus(n, parent and parent ~= window and parent:isReallyVisible() and parent or nil)
end

local function leaveList(list, joypadData)
    local panel = list.joypadParent
    list.joypadFocused = false
    joypadData.focus = panel
    updateJoypadFocus(joypadData)
    -- updateJoypadFocus avisa primero al que gana el foco y despues al que lo pierde.
    if joypadData.focus == panel and panel:getJoypadFocus() == list then list.joypadFocused = true end
end

-- A entra a la lista y despues hace lo mismo que el doble clic; B vuelve a la ventana.
local function bindList(panel, list)
    list.joypadParent = panel
    list.stealJoypadFocusFromParent = false
    list.setJoypadFocused = function(self, focused) self.joypadFocused = focused == true end
    list.onJoypadDownInParent = function(self, button, joypadData)
        if button ~= Joypad.AButton or joypadData == nil then return false end
        if #self.items == 0 then return true end
        joypadData.focus = self
        updateJoypadFocus(joypadData)
        if (tonumber(self.selected) or 0) < 1 then self.selected = 1 end
        self:invokeOnMouseDownFunction()
        return true
    end
    list.onJoypadDown = function(self, button, joypadData)
        if button == Joypad.AButton and self.onmousedblclick and #self.items > 0 then
            self:invokeOnMouseDoubleClick()
        elseif button == Joypad.AButton or button == Joypad.BButton then
            leaveList(self, joypadData)
        else
            panel:onJoypadDown(button, joypadData)
        end
    end
    for _, name in ipairs({ "onJoypadDirLeft", "onJoypadDirRight" }) do
        list[name] = function(self, joypadData)
            leaveList(self, joypadData)
            panel[name](panel, joypadData)
        end
    end
end

local function wire(window, setter, field)
    local button = field and window[field]
    if button then window[setter](window, button) end
end

local function prepare(window, n, spec)
    if spec.ownPad or spec.noPad or not hasPad(n) then return end
    for _, name in ipairs(spec.skip or {}) do
        if window[name] then window[name].autoAddJoypadButton = false end
    end
    if spec.images then -- consola de DJ: casi todos sus controles son imagenes con onMouseUp
        for _, child in pairs(window:getChildren() or {}) do
            if not child.isButton and rawget(child, "onMouseUp") then
                child.autoAddJoypadButton = true
                child.onJoypadDownInParent = function(self, button)
                    if button ~= Joypad.AButton then return false end
                    self:onMouseUp(0, 0)
                    return true
                end
            end
        end
    end
    window.lxlsPad = true
    window:clearJoypadButtonsList()
    window:addJoypadButtonRows(ISPanelJoypad.autoGenerateJoypadButtonRowsFromUIElement(window))
    for _, child in ipairs(window.allJoypadButtons) do
        if child.items and child.invokeOnMouseDownFunction then bindList(window, child) end
    end
    wire(window, "setISButtonForB", spec.b)
    wire(window, "setISButtonForX", spec.x)
    wire(window, "setISButtonForY", spec.y)
end

-- Los botones son imagenes sin fondo: el juego no dibuja cual esta elegido.
local function drawFocus(window)
    if not window.lxlsPad or window.joyfocus == nil then return end
    local child = window:getJoypadFocus()
    if child == nil then return end
    local x, y = child:getX(), child:getY()
    window:drawRectBorderStatic(x - 1, y - 1, child:getWidth() + 2, child:getHeight() + 2, 0.9, 0.2, 1, 1)
    window:drawRectBorderStatic(x - 2, y - 2, child:getWidth() + 4, child:getHeight() + 4, 0.6, 0.2, 1, 1)
end

-- Metodos de mando para las ventanas que derivan de ISPanel, que no los trae.
local PAD_METHODS = { "insertNewLineOfButtons", "insertNewListOfButtons", "addJoypadButtonRows",
    "clearJoypadButtonsList", "setISButtonForA", "setISButtonForB", "setISButtonForX", "setISButtonForY",
    "getVisibleChildren", "getMinVisibleRow", "getMaxVisibleRow", "getPrevVisibleRow", "getNextVisibleRow",
    "getClosestChildOnRow", "getClosestChild", "findNextNavigableChildX", "findNextNavigableChildY",
    "findClosestNavigableChildAlongBounds", "getJoypadFocus", "setJoypadFocus", "setJoypadFocusTopLeft", "restoreJoypadFocus",
    "clearJoypadFocus", "isFocusOnControl", "getChildJoypadIndex", "getChildJoypadIndexY",
    "getVisibleElements" }

local function wrapPad(class)
    if class.insertNewListOfButtons == nil then
        for _, name in ipairs(PAD_METHODS) do class[name] = ISPanelJoypad[name] end
    end
    class.onGainJoypadFocus = function(self, joypadData)
        ISUIElement.onGainJoypadFocus(self, joypadData)
        if #self.joypadButtonsY == 0 then return end
        if self:getJoypadFocus() then
            self:restoreJoypadFocus(joypadData)
        else
            self:setJoypadFocusTopLeft(joypadData)
        end
    end
    class.onLoseJoypadFocus = function(self, joypadData)
        self:clearJoypadFocus(joypadData)
        ISUIElement.onLoseJoypadFocus(self, joypadData)
    end
    class.onJoypadDown = function(self, button, joypadData)
        joypadData = joypadData or self.joyfocus
        local child = self:getJoypadFocus()
        if (button == Joypad.AButton and child) or (button == Joypad.BButton and self.ISButtonB)
            or (button == Joypad.XButton and self.ISButtonX) or (button == Joypad.YButton and self.ISButtonY) then
            ISPanelJoypad.onJoypadDown(self, button, joypadData)
        end
    end
    -- Lo que una ventana no usa, el juego se lo pasa a `parent`. En estas `parent` es la
    -- ventana que la abrio, o una tabla que ni siquiera es interfaz: daba error.
    for _, name in ipairs({ "onJoypadDirUp", "onJoypadDirDown", "onJoypadDirLeft", "onJoypadDirRight" }) do
        class[name] = function(self, joypadData)
            local parent = rawget(self, "parent")
            self.parent = nil
            ISPanelJoypad[name](self, joypadData)
            self.parent = parent
        end
    end
    for _, name in ipairs({ "onJoypadButtonReleased", "onJoypadBeforeDeactivate", "onJoypadNavigateStart",
        "onJoypadDeactivate", "onJoypadBeforeReactivate", "onJoypadReactivate" }) do
        if class[name] == ISUIElement[name] then class[name] = function() end end
    end
    -- La version del juego desplaza el panel para mostrar el control elegido: estas
    -- ventanas no tienen scroll y se les corria el fondo.
    class.ensureVisible = function() end
    local render = class.render
    class.render = function(self)
        render(self)
        drawFocus(self)
    end
end

-- =====================================================================
-- Espejo: las listas de botones eran del archivo, no de la ventana
-- =====================================================================

local function wrapMirror(class)
    local lists = LXLS.mirrorLists
    if lists == nil then return end
    for name, method in pairs(class) do
        if type(method) == "function" and string.find(name, "^on") and not string.find(name, "^onJoypad")
            and not string.find(name, "JoypadFocus$") then
            class[name] = function(self, ...)
                if self.lxlsLists then lists.set(self.lxlsLists) end
                return method(self, ...)
            end
        end
    end
end

-- =====================================================================
-- Robot: la ventana dibuja sus propias zonas, sin controles del juego
-- =====================================================================

local function zoneCentre(zone) return zone.x + zone.w / 2, zone.y + zone.h / 2 end

local function usable(zone) return zone.enabled and zone.fn ~= nil end

local function zoneById(window, id)
    for _, zone in ipairs(window.zones) do
        if zone.id == id and usable(zone) then return zone end
    end
    return nil
end

local function pickZone(window, score)
    local best, bestScore = nil, nil
    for _, zone in ipairs(window.zones) do
        if usable(zone) then
            local value = score(zoneCentre(zone))
            if value and (bestScore == nil or value < bestScore) then best, bestScore = zone, value end
        end
    end
    return best
end

local function moveZone(window, dx, dy)
    local from = window.lxlsPick
    if from == nil then return end
    local fx, fy = zoneCentre(from)
    local zone = pickZone(window, function(x, y)
        local along = (x - fx) * dx + (y - fy) * dy
        local across = math.abs((x - fx) * dy) + math.abs((y - fy) * dx)
        if along <= 2 then return nil end
        return along + across * 2.5
    end)
    if zone then window.lxlsPick = zone end
end

local function wrapZones(class)
    local mouse, render = class.mouse, class.render
    -- La ventana resalta lo que esta bajo el raton: con mando se le da el centro de la zona.
    class.mouse = function(self)
        if self.lxlsPick and self.joyfocus then return zoneCentre(self.lxlsPick) end
        return mouse(self)
    end
    class.render = function(self)
        render(self)
        if not self.joyfocus then return end
        local pick = self.lxlsPick
        local zone = pick and zoneById(self, pick.id)
        if zone == nil then -- la zona elegida ya no existe: la mas cercana a donde estaba
            local px, py = 450, 86
            if pick then px, py = zoneCentre(pick) end
            zone = pickZone(self, function(x, y) return math.abs(x - px) + math.abs(y - py) end)
        end
        self.lxlsPick = zone
        if zone then
            self:drawRectBorder(self:px(zone.x) - 1, self:px(zone.y) - 1, self:px(zone.w) + 2,
                self:px(zone.h) + 2, 0.9, 0.2, 1, 1)
        end
    end
    class.onJoypadDirLeft = function(self) moveZone(self, -1, 0) end
    class.onJoypadDirRight = function(self) moveZone(self, 1, 0) end
    class.onJoypadDirUp = function(self) moveZone(self, 0, -1) end
    class.onJoypadDirDown = function(self) moveZone(self, 0, 1) end
    class.onJoypadDown = function(self, button)
        if button == Joypad.BButton then
            self:close()
        elseif button == Joypad.AButton then
            local zone = self.lxlsPick and zoneById(self, self.lxlsPick.id)
            if zone then
                getSoundManager():playUISound("UIActivateButton")
                zone.fn(self, zone.a1, zone.a2)
            end
        elseif button == Joypad.LBumper or button == Joypad.RBumper then
            local tabs, at = self:tabList(), 1
            for i, tab in ipairs(tabs) do if tab == self.tab then at = i end end
            at = at + (button == Joypad.RBumper and 1 or -1)
            if tabs[at] then self:setTab(tabs[at]) end
        end
    end
end

function LXLS.padHover(window)
    return window.joyfocus ~= nil and window.lxlsPick ~= nil
end

-- =====================================================================
-- Instalacion
-- =====================================================================

local function adapt(name, spec)
    local class = _G[name]
    if type(class) ~= "table" or rawget(class, "lxlsAdapted") then return end
    if type(class.initialise) ~= "function" then
        LXLS.log("ventana " .. name .. ": no encontre initialise, queda como la original")
        return
    end
    class.lxlsAdapted = true
    local initialise, add, remove = class.initialise, class.addToUIManager, class.removeFromUIManager
    if spec.mirror then wrapMirror(class) end
    if spec.zones then wrapZones(class) elseif not spec.ownPad and not spec.noPad then wrapPad(class) end

    class.initialise = function(self, ...)
        local n = ownerOf(self)
        if spec.mirror and LXLS.mirrorLists then
            self.lxlsLists = { {}, {}, {}, {}, {}, {} }
            LXLS.mirrorLists.set(self.lxlsLists)
        end
        build(self, n, spec, initialise, ...)
        if spec.mirror and LXLS.mirrorLists then self.lxlsLists = LXLS.mirrorLists.get() end
        place(self, n, spec)
        prepare(self, n, spec)
    end
    class.addToUIManager = function(self)
        add(self)
        -- La que se abre encima de otra se ubica recien ahora si no conocia a su duena.
        if not spec.noPad then takeFocus(self, ownerOf(self)) end
    end
    class.removeFromUIManager = function(self)
        if not spec.noPad then dropFocus(self, ownerOf(self)) end
        remove(self)
    end
end

-- Efectos por musica: el animo tiene que ir a quien escucha.
local function adaptListening()
    if type(PlayerIsListeningToMusic) == "function" and not LXLS.listeningAdapted then
        LXLS.listeningAdapted = true
        PlayerIsListeningToMusic = LXLS.owned(PlayerIsListeningToMusic)
    end
end

-- Bono de velocidad de Trotamundos: guardaba UNA posicion anterior para los dos jugadores.
local function adaptMovement()
    local util = require("Helper/MovementUtil")
    if type(util) ~= "table" or util.lxlsAdapted or type(util.OnPlayerUpdate) ~= "function" then return end
    util.lxlsAdapted = true
    local update, positions = util.OnPlayerUpdate, {}
    util.OnPlayerUpdate = function(player)
        if player == nil or not LXLS.split() then return update(player) end
        local n = LXLS.num(player)
        util.LSMovUtilPos = positions[n]
        update(player)
        positions[n] = util.LSMovUtilPos
    end
end

function W.install()
    if W.installed or type(LSUIScale) ~= "table" then return end
    W.installed = true
    wrapScale()
    for name, spec in pairs(SPECS) do adapt(name, spec) end
    adaptListening()
    adaptMovement()
end

Events.OnGameBoot.Add(W.install)
Events.OnCreatePlayer.Add(W.install) -- por si el orden de carga dejo el arranque sin efecto
