#Requires AutoHotkey v2.0

toggle := false
fivemTitle := "FiveM"

; F3 toggles the loop on/off
F3:: {
    global toggle
    toggle := !toggle
    ToolTip(toggle ? "Auto E: ON" : "Auto E: OFF")
    SetTimer(() => ToolTip(), -1000)  ; tooltip disappears after 1 second
}

; Function repeats every 5 seconds
SetTimer(sendE, 5000)

sendE() {
    global toggle, fivemTitle
    if !toggle
        return

    ; Check if the FiveM window is active
    activeTitle := WinGetTitle("A")
    if !InStr(activeTitle, fivemTitle)
        return

    sendKey(0x45, 0x12)  ; 0x45 = virtual key "E", 0x12 = scan code "E"
}

; Function to simulate a real key press using scan code
sendKey(vk, sc) {
    ; Press
    DllCall("keybd_event", "UInt", vk, "UInt", sc, "UInt", 0, "UPtr", 0)
    Sleep 50
    ; Release
    DllCall("keybd_event", "UInt", vk, "UInt", sc, "UInt", 2, "UPtr", 0) ; KEYEVENTF_KEYUP = 2
}
