komorebic stop --whkd
komorebic start --whkd --bar --config $env:USERPROFILE\komorebi.json
Start-Sleep -Seconds 3
komorebic workspace-name 1 0 media
komorebic workspace-layout 1 0 scrolling
komorebic workspace-rule exe steam.exe 1 0
komorebic workspace-rule exe vlc.exe 1 0
komorebic workspace-rule exe mpv.exe 1 0
