Xournal++ Toggle Eraser v0.2.0

Copy main.lua, plugin.ini, var_dump.lua into your existing plugin folder and restart Xournal++.
Ctrl+Alt+P: Pen -> Eraser; Eraser -> Pen; any other tool -> Pen.

Debug logging: change DEBUG = false to DEBUG = true in main.lua.
The logger now actually uses var_dump.lua. It is deliberately disabled by default.

IMPORTANT: This Lua accelerator is invoked on shortcut activation, not on key release.
A true hold-to-erase/release-to-restore keyboard action cannot be implemented with
app.registerUi alone. Use Xournal++ Preferences > Mouse / Stylus to assign a
secondary button to the temporary Eraser tool.

Compatibility: needs app.getActionState("select-tool") and app.C.Tool_pen / Tool_eraser.
If your installed build lacks those APIs, it logs an error and does not silently
fall back to incorrect cached state. This package has not been run inside Xournal++.
