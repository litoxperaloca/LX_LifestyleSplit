# LX Lifestyle Split-Screen + Gamepad [B42]

`Project Zomboid B42.21+` · `v1.0.0` · `CC0`

## English

Split-screen and gamepad support for [Lifestyle: Hobbies](https://steamcommunity.com/sharedfiles/filedetails/?id=3403870858) 0.4.2.0, two players with a controller each. With a single player the rules keep the original path; what changes is that windows also take the controller and mood icons with nothing to show leave the screen.

- **Jukebox playlist** — Closing player 2's playlist left that controller stuck, and moving the D-pad stole player 1's. Each player now edits their own lists and the controller is released on close.
- **Mood icons** — Drawn inside each player's half, one set each. If one player dies the other keeps theirs. Only the icons with something to show stay on screen: about 6 instead of 94 with two players.
- **Needs for both** — Bladder, hygiene, comfort, beauty, mood and cooldowns advanced for one player only. They now run once per player, with their own counters, and the heavy part of player 2 runs one frame later.
- **Ambitions** — Player 2's list was empty and kills, steps and bonuses went to player 1. Now each kill counts for whoever hit last, and one player's hits no longer switch off the other's ambition.
- **Jukebox, disco ball and dance floor** — They react to whoever is near, not only to player 1, and each player listens according to their own distance.
- **Windows with a controller** — Mirror, artwork, ambitions, invention bench, robot, DJ booth, wardrobe and notices open in their owner's half, shrink if they do not fit, and take the controller. D-pad moves, A presses or enters a list, B goes back or closes, X and Y are the shortcuts drawn on the buttons. In the robot window LB and RB change tab.

Nothing of Lifestyle: Hobbies is redistributed: its files are read from your installed copy and patched in memory. If an update changes a snippet, that patch is skipped with a note in console.txt. Must load AFTER it.

**Known limits.** Not play-tested yet: verified offline with the game's Lua engine. Duets, couple dancing and teaching between the two local players still do not work: Lifestyle only offers them on a server. The floating beauty icon is mouse only. The explorer ambition reveals the map for both, because the game has a single map window.

## Español

Pantalla dividida y mando para [Lifestyle: Hobbies](https://steamcommunity.com/sharedfiles/filedetails/?id=3403870858) 0.4.2.0, dos jugadores con un mando cada uno. Con un solo jugador las reglas siguen el camino original; lo que cambia es que las ventanas también toman el mando y los íconos de humor sin nada que mostrar salen de la pantalla.

- **Lista de la rocola** — Al cerrar la lista del jugador 2 su mando quedaba trabado, y mover la cruceta le sacaba el mando al 1. Ahora cada uno edita sus listas y el mando se suelta al cerrar.
- **Íconos de humor** — Cada uno en su mitad y un solo juego por jugador. Si muere uno, el otro conserva los suyos. Solo quedan en pantalla los que tienen algo para mostrar: unos 6 en vez de 94 con dos jugadores.
- **Necesidades de los dos** — Vejiga, higiene, comodidad, belleza, humor y esperas avanzaban en un solo jugador. Ahora corren una vez por jugador, con contadores propios, y la parte pesada del 2 va en el cuadro siguiente.
- **Ambiciones** — La lista del jugador 2 estaba vacía, y las muertes, los pasos y las ventajas iban al 1. Ahora cada muerte cuenta para quien pegó último, y los golpes de uno ya no apagan la ambición del otro.
- **Rocola, bola disco y pista** — Reaccionan a quien esté cerca, no solo al jugador 1, y cada uno escucha según su distancia.
- **Ventanas con mando** — Espejo, obra de arte, ambiciones, banco de inventos, robot, consola de DJ, ropero y avisos se abren en la mitad de su dueño, se achican si no entran y toman el mando. La cruceta mueve, A aprieta o entra a una lista, B vuelve o cierra, X e Y son los atajos dibujados en los botones. En la ventana del robot, LB y RB cambian de pestaña.

No se redistribuye nada de Lifestyle: Hobbies: sus archivos se leen de tu copia instalada y se parchean en memoria. Si una actualización cambia un fragmento, ese parche se omite y se avisa en console.txt. Debe cargar DESPUÉS.

**Límites conocidos.** Todavía sin probar en partida: verificado fuera del juego con su motor de Lua. Los dúos, el baile en pareja y enseñar entre los dos jugadores locales siguen sin funcionar: Lifestyle solo los ofrece en un servidor. El ícono flotante de belleza es solo para el ratón. La ambición de explorador revela el mapa para los dos, porque el juego tiene una sola ventana de mapa.

## Desarrollo

- `42/media/lua/shared/LXLS_Core.lua`: cargador de parches y turno por jugador.
- `42/media/lua/client/LXLS_Moodles.lua` y `LXLS_Windows.lua`: íconos de humor y ventanas. Las ventanas se envuelven al arrancar, sin parchear sus archivos.
- El resto de `42/media/lua` coincide en ruta con Lifestyle y lo genera `_claude_work/scripts/gen_lifestyle_split.py` (`build_lifestyle_split.sh`): no se edita a mano.
- Pruebas: `_claude_work/scripts/test_lifestyle_split.sh [ancho alto [original]]`. Con `original` corren sin parches y tienen que fallar.
