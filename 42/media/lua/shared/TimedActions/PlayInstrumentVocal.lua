-- LX_LifestyleSplit: lee el ORIGINAL de Lifestyle: Hobbies instalado
-- (media/lua/shared/TimedActions/PlayInstrumentVocal.lua),
-- le aplica estos parches en memoria y lo ejecuta. Si el original cambia y un parche no
-- encaja, se omite y se avisa en pantalla y en console.txt.
-- Generado por gen_lifestyle_split.py: no editar a mano.
require "LXLS_Core"

return LXLS.Load("media/lua/shared/TimedActions/PlayInstrumentVocal.lua", {
    {
        id = "anotar_al_cantante",
        group = "dj",
        count = 1,
        find = [=[
LS_DJBooth.isPlayingMic = true; end]=],
        repl = [=[
LS_DJBooth.isPlayingMic = true; LXLS.djStart(self.character); end]=],
    },
    {
        id = "borrar_al_cantante",
        group = "dj",
        count = 2,
        find = [=[
	LS_DJBooth.stop = true
]=],
        repl = [=[
	LS_DJBooth.stop = true
	LXLS.djStop(self.character)
]=],
    },
    {
        id = "tecla_de_quien_actua",
        count = "*",
        find = [=[
isKeyDown(]=],
        repl = [=[
LXLS.keyDown(self.character, ]=],
    },
})
