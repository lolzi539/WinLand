#NoEnv
#SingleInstance Force
SendMode Input

; tiny delay to let Komorebi register window
LaunchDelay := 15

; SUPER + Enter → Terminal
#Enter::
Sleep %LaunchDelay%
Run wt.exe
Return

; SUPER + Q → Close active window
#q::WinClose, A

; SUPER + H/J/K/L → Focus navigation
#h::Send !{Left}
#j::Send !{Down}
#k::Send !{Up}
#l::Send !{Right}

; SUPER + Shift + H/J/K/L → Move active window
#+h::WinMove, A, , 0, 0
#+j::WinMove, A, , 0, 0
#+k::WinMove, A, , 0, 0
#+l::WinMove, A, , 0, 0

; SUPER + F → Maximize / fullscreen
#f::WinMaximize, A

; SUPER + SPACE → Float / restore
#Space::WinRestore, A