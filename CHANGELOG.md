# Changelog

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
