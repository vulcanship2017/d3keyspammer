#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.
coordmode, mouse, relative
SetTitleMatchMode, 2


Gui,+AlwaysOnTop
Gui, Font , s11
Gui, Add, Text, w180 y+1, Diablo 3 Key Spam
Gui, add, Text, y+5, Keys to Spam:
Gui, Add, Edit, w140 vg1_keys,

Gui, Font , s8
var25 = 
(
-F1 to start Spamming. Press again to stop.
-Keys will be spammed in the order that they are entered. No spaces unless you want to spam spacebar.
-Cannot spam clicks or Numpad numbers.
-Press Insert to reload the script. (panic button to stop the script)
)
Gui, add, Text,+Wrap w180, %var25%

Gui, Show, w200 h200, D3_Keyspam
Gui, Show,
winwaitactive, D3_Keyspam
winmove, 1460,231
return


$Insert::
keys := ""
Reload

GuiClose:
keys := ""
Exitapp



#IFWINACTIVE Diablo III
F1:: 
gosub D3_KeySpam
return


;---------Diablo3 hotkey spam-----------
toggle := false ; Loop control variable
D3_KeySpam:
GuiControlGet, g1_keys
if (StrLen(g1_keys) = 0)
	return

toggle := !toggle
if (toggle) {
	SetTimer, group1keys, 150
	send %g1_keys%
} else {
	SetTimer, group1keys, Off
}
g1_keys =
return

group1keys:
Send %g1_keys%
return



