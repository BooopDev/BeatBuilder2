# Beat Builder 2 Progress Report

The goal for Beat Builder 2 (BB2) was to take the existing concept and remake it from the ground up with performance and maintainability in mind. We wanted to easily be able to add new songs and allow multiple players to play together at the same time.

BB1 struggled to maintain stable server performance with 3-4 players playing simultaneously. BB2 however can support up to 16 players with little performance degradation. It also supports a few new features.

## Current Available Features

- 16 Player Sessions
- Create/Join Lobby System
- Custom Song Selection UI
- Ready Up System
- Base Beat Builder Gameplay
- Heavily Simplified Song System
- 30 TPS Stable
- Every Song is Playable at Any Time with Anyone
- FOV adjustments

## Lobby System

With BB1, we had a very simplistic lobby system where players could huddle together on a platform and would be teleported to the appropriate song when the timer finished. This wasn't the best solution as each song could only support a single group of players, meaning new players had to wait for the song to finish before they could play it themselves. The new system allows for players to select any song they want, create a lobby and allow other players to join them.

Additionally players have the option to create private lobbies, so they can play alone if they want to.

## Song Selection UI

Although only a rough outline, the song selection UI is fully functional, letting players scroll through a list of all available songs, choose a difficulty and create lobbies, all within the same menu. The UI is entirely custom made with verse and can support any number of songs.

## Beat Builder Gameplay

BB1 used perception triggers set up in a very unique layout to detect when a wall, ramp, roof or floor tile was placed depending on which device was obscured from seeing the player. This did work but it was quite slow and was one of the leading causes of latency on the server.

In BB2 I swapped to using Prop Movers. These devices are used to move props but have the added of being able to detect when they collide with another prop. Using this functionality I created a specific layout of prop movers that can detect the various shapes of the buildable tiles. This gives us almost instant feedback with only a single tick of delay, 0.033 seconds.

Additionally almost all the code has been refactored and simplified, reducing the codebase from over 2300+ SLOC to roughly 830~ SLOC (Song Data exluded)

## Extras

There's also a little easter egg hunt in the main hub world for players to go and find :)

## Update Video

The Video quickly shows off the hub, and the collectibles before moving straight to the song selection menu. Here you can select whatever song you want at whatever difficulty and open a lobby. Once the lobby is opened I switch to the second account to show off the joining mechanic using a repurposed version of the song select UI as a proof of concept. Once both players are in the lobby we start the game. Then it's just a minute of me playing :) flawless completion btw...

Then some more behind the scenes from both in-engine and in-editor, firstly showing off the hub then the lobby rooms below the map. Before heading into the editor to show off the "build zone" which is the building platform that is invisible in game but holds all the functionality needed to detect and destroy buildable tiles before heading back to the hub again.