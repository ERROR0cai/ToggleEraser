Xournal++ 画笔/橡皮擦切换插件 v0.2.0

安装方法：
将 main.lua、plugin.ini、var_dump.lua 复制到现有插件文件夹，然后重启 Xournal++。

快捷键：Ctrl + Alt + P
- 当前工具为画笔：切换到橡皮擦。
- 当前工具为橡皮擦：切换到画笔。
- 当前工具为其他工具：切换到画笔。

调试日志：
将 main.lua 中的 DEBUG = false 改为 DEBUG = true，即可启用调试输出。
调试日志现已实际调用 var_dump.lua；默认关闭。

注意：
此 Lua 快捷键在触发时调用回调函数，不会在松开按键时再次触发。
仅使用 app.registerUi 无法实现“按住键盘快捷键临时擦除，松开后恢复原工具”。
如需临时橡皮擦功能，可以在 Xournal++ 的“首选项 → 鼠标 / 数位笔”中，
将数位笔的辅助按钮设置为临时橡皮擦。

兼容性：
需要 Xournal++ 提供 app.getActionState("select-tool") 和
app.C.Tool_pen / app.C.Tool_eraser 接口。
如果当前安装版本缺少这些 API，插件会输出错误日志，
不会回退到可能与真实工具状态不一致的缓存方案。
此插件包尚未在 Xournal++ 中进行实际运行测试。
