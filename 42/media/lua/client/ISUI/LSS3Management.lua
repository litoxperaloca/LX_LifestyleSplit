-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/client/ISUI/LSS3Management.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en console.txt con el prefijo [LXLS].
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/client/ISUI/LSS3Management.lua", {
    {
        id = "medida_de_su_mitad",
        group = "robot",
        count = 1,
        find = [=[
	local sw, sh = getCore():getScreenWidth(), getCore():getScreenHeight()
]=],
        repl = [=[
	local left, top, sw, sh = LXLS.viewport(self.playerNum)
	self.lxlsLeft, self.lxlsTop = left, top
]=],
    },
    {
        id = "centrada_en_su_mitad",
        group = "robot",
        count = 1,
        find = [=[
	self:setX(math.floor((self.screenW - self.width) / 2))
	self:setY(math.floor((self.screenH - self.height) / 2))
]=],
        repl = [=[
	self:setX(math.floor(self.lxlsLeft + (self.screenW - self.width) / 2))
	self:setY(math.floor(self.lxlsTop + (self.screenH - self.height) / 2))
]=],
    },
    {
        id = "reubicar_al_dividir",
        group = "robot",
        count = 1,
        find = [=[
	if getCore():getScreenWidth() ~= self.screenW or getCore():getScreenHeight() ~= self.screenH then
]=],
        repl = [=[
	local left, top, sw, sh = LXLS.viewport(self.playerNum)
	if sw ~= self.screenW or sh ~= self.screenH or left ~= self.lxlsLeft or top ~= self.lxlsTop then
]=],
    },
    {
        id = "resaltar_con_mando",
        count = 1,
        find = [=[
	self.hoverOK = self:isMouseOver() and not self.moving
]=],
        repl = [=[
	self.hoverOK = LXLS.padHover(self) or (self:isMouseOver() and not self.moving)
]=],
    },
})
