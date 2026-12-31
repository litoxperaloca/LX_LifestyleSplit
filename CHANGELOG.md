# Changelog

## v1.1.2

### Fixed

- Creating a new character after dying: Lifestyle's once-a-minute check could run a couple of frames before the game builds that player's inventory windows, raising `attempted index: inventoryPane of non-table: null` and skipping the rest of that minute. It now leaves the item tooltips for the next minute and goes on.

## v1.1.1

### Fixed

- Waiting for a duet with a gamepad: pressing X to start alone called a function the game does not have, so it raised an error instead of starting.

## v1.1.0

### Added

- Couple dancing, group dancing, teaching and duets between the two local players, with Lifestyle's own animations and rules. In a duet, both start together when both are ready; X starts alone.
- The player who plays an instrument or DJs is heard by the other one.
- Mood icons with a gamepad: name and description for a few seconds when one changes, and for all of them while the Back button wheel is open.
- A notice on screen when an update of Lifestyle changed something this mod patches.

### Fixed

- Keys pressed by one player stopped the other one's instrument, dance or DJ booth.
- With player 2 at the DJ booth, the sounds came from the other player and player 1 did not hear it as DJ music.

### Changed

- The game's `getPlayer()` is no longer replaced while Lifestyle runs: only Lifestyle's own files ask for the current player in another way. Other mods are not affected.
- Windows that did not know about gamepads now borrow from the game's own class instead of a copied list of functions.
- Commando and The Professional: whoever does not use the ambition is ruled out before any work, on every frame and hit.

## v1.0.1

- Fixed: a disco ball, dance floor or jukebox whose area had been unloaded gave an error every time Lifestyle went through its list. Objects that are no longer on the map are now skipped.

## v1.0.0

First version, against Lifestyle: Hobbies 0.4.2.0.

- Jukebox playlist: Closing player 2's playlist left that controller stuck, and moving the D-pad stole player 1's. Each player now edits their own lists and the controller is released on close.
- Mood icons: Drawn inside each player's half, one set each. If one player dies the other keeps theirs. Only the icons with something to show stay on screen: about 6 instead of 94 with two players.
- Needs for both: Bladder, hygiene, comfort, beauty, mood and cooldowns advanced for one player only. They now run once per player, with their own counters, and the heavy part of player 2 runs one frame later.
- Ambitions: Player 2's list was empty and kills, steps and bonuses went to player 1. Now each kill counts for whoever hit last, and one player's hits no longer switch off the other's ambition.
- Jukebox, disco ball and dance floor: They react to whoever is near, not only to player 1, and each player listens according to their own distance.
- Windows with a controller: Mirror, artwork, ambitions, invention bench, robot, DJ booth, wardrobe and notices open in their owner's half, shrink if they do not fit, and take the controller. D-pad moves, A presses or enters a list, B goes back or closes, X and Y are the shortcuts drawn on the buttons. In the robot window LB and RB change tab.
