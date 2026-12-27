# CrosshairY

Puts a crosshair on top of your game. Pick one, pick a colour, play.

![The CrosshairY window](docs/screenshot.png)

This is a friendlier version of [inaktivernutzer/CrosshairY](https://github.com/inaktivernutzer/CrosshairY). It keeps all 22 crosshairs and adds a clearer interface and a proper installer.

## Using it

1. There's no ready-made download yet, so [build the installer](#build-it-yourself) and run `CrosshairY-Setup-1.1.0.exe`. It doesn't need administrator rights, and you don't need to install .NET.
2. Open CrosshairY and click a crosshair. It appears on your screen straight away.
3. Close the window and start your game. The crosshair stays on.

- **Show or hide it in a game:** press F8. You can change the key in Shortcuts.
- **Change it later or quit:** use the CrosshairY icon near the clock. Double-click it to open the window, right-click it to quit.

Your crosshair is saved automatically.

## What else it can do

- Use your own picture, or draw a crosshair pixel by pixel
- Change the colour, size, visibility, gap, outline and position
- Save profiles and share them with friends as a code
- Switch profile automatically when you open a game
- Put a crosshair on its own key
- Turn your mouse pointer into the crosshair
- Choose which screen it appears on

## If something isn't right

- **I can't see it in my game.** Set the game's display mode to Borderless or Windowed. It can't draw over exclusive fullscreen.
- **Windows says it doesn't recognise the installer.** The installer isn't code-signed, so SmartScreen may warn you. Only run a copy you trust or built yourself.
- **Is it allowed?** CrosshairY only draws on your screen and doesn't touch the game, but some games and tournaments ban overlays. Check the rules first.

## What changed from 1.0.8

- New layout with larger text, plain wording, a live preview and a big on/off button
- Your crosshair comes back next time without saving a profile
- F8 shows and hides the crosshair. H no longer hides it from screen capture by default
- Closing the window keeps the crosshair on. Quit from the icon near the clock
- Opening CrosshairY twice shows the window instead of starting a second copy
- No welcome and goodbye animations
- No surveys. Nothing is sent anywhere, apart from the optional update check on GitHub
- Updates open the download page instead of silently replacing the program

Profiles, pictures and settings from 1.0.8 still work.

## Build it yourself

You need Windows 10 or 11, the [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0) and [Inno Setup 6](https://jrsoftware.org/isinfo.php).

```powershell
dotnet run        # run it
.\build.ps1       # make dist\CrosshairY-Setup-1.1.0.exe
```

Set the `CROSSHAIRY_DATA` environment variable to a folder to try things out without touching your real settings.

## Licence

MIT, see [LICENSE](LICENSE). CrosshairY was originally made by inaktivernutzer.
