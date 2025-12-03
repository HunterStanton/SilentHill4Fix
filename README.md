# Silent Hill 4 Fix

A simple ASI mod that applies patches to fix issue(s) with the GOG version of Silent Hill 4: The Room.

## What it does

At the moment, this mod just fixes the playback of audio. It simply undoes a few of the fixes GOG themselves made to SH4 that were causing problems.

In the future, it might fix more issues if they arise.

## Building

This project uses premake5 for building.

1. Generate Visual Studio project files:
   
   ```
   premake5 vs2022
   ```

2. Open the generated solution in `build/SilentHill4Fix.sln`

3. Build the project (Release configuration recommended)

4. The compiled ASI file will be in `bin/Release/SilentHill4Fix.asi`

## Installation

Copy `SilentHill4Fix.asi` to your Silent Hill 4 `scripts` folder. You'll need something like the [Ultimate ASI Loader](https://github.com/ThirteenAG/Ultimate-ASI-Loader) installed. If you already use my randomizer plugin, these can safely co-exist.
