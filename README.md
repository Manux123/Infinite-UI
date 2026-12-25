# Infinite-UI
User interface based on HaxeFlixel from scratch

## Installation
    haxelib git infinite-ui https://github.com/Manux123/Infinite-UI

In your game's `Project.xml`:
    <haxelib name="infinite-ui" />

Assets are included only in `assets/infinite-ui/`. To use a different folder,
define it **before** the library line:
    <set name="INFINITE_UI_ASSETS" value="assets/shared/ui" />
    <haxelib name="infinite-ui" />

## Configuration (optional, before creating the UI)
    ui.Utils.font = 'assets/fonts/MyFont.otf'; 
    ui.Utils.antialiasing = false;

## Credits:
- Yuning (Art and Concepts)
- Jloor (Assistant Coder)
