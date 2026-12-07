' Starts start-bridge.cmd with no console window.
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh  = CreateObject("WScript.Shell")
root = fso.GetParentFolderName(WScript.ScriptFullName)
sh.Run """" & root & "\start-bridge.cmd""", 0, False
