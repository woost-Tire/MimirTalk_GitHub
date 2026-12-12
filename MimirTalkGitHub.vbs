' MimirTalk GitHub edition - hidden launcher
Set fso = CreateObject("Scripting.FileSystemObject")
Set sh = CreateObject("WScript.Shell")
root = fso.GetParentFolderName(WScript.ScriptFullName)
ps1 = root & "\MimirTalkGitHub.ps1"
If Not fso.FileExists(ps1) Then
  MsgBox "MimirTalkGitHub.ps1 is missing.", 16, "MimirTalk"
  WScript.Quit 1
End If
sh.Run "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & ps1 & """", 0, False
