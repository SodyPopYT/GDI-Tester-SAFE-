#Requires AutoHotkey v2.0
#SingleInstance Force

; --- STARTUP ---
MsgBox("GDI Simulator v1.0`n`n- Keys 1-8: Start Payloads`n- ESC: Clean`n- F4: Exit", "GDI 1.0", 48)

Global IsStopped := 0

MioGui := Gui("-MinimizeBox", "GDI Simulator 1.0")
MioGui.OnEvent("Close", (*) => ExitApp()) 
MioGui.BackColor := "000000"
MioGui.SetFont("s9 w700 cRed")
MioGui.Add("Text", "Center w220", "SELECT A PAYLOAD")

MioGui.SetFont("s8 w400 cBlack") 
MioGui.Add("Button", "w220", "1. Rainbow Inversion").OnEvent("Click", (*) => Start(1))
MioGui.Add("Button", "w220", "2. Tunnel Vision").OnEvent("Click", (*) => Start(2))
MioGui.Add("Button", "w220", "3. Desktop Melter v.1").OnEvent("Click", (*) => Start(3))
MioGui.Add("Button", "w220", "4. Tin.exe Payload 2").OnEvent("Click", (*) => Start(4))
MioGui.Add("Button", "w220", "5. Warning Flood (TRISODIUM)").OnEvent("Click", (*) => Start(5))
MioGui.Add("Button", "w220", "6. Hydrogen.exe").OnEvent("Click", (*) => Start(6))
MioGui.Add("Button", "w220", "7. 000.exe Glitch").OnEvent("Click", (*) => Start(7))
MioGui.Add("Button", "w220", "8. NoEscape Screw").OnEvent("Click", (*) => Start(8))

MioGui.Show()

~Esc:: {
    Global IsStopped := 1
    Sleep(100)
    DllCall("InvalidateRect", "Ptr", 0, "Ptr", 0, "Int", 1)
}
F4:: ExitApp()

Start(n) {
    Global IsStopped := 0
    Loop {
        if (IsStopped = 1)
            break

        h := DllCall("GetDC", "Ptr", 0)
        sw := A_ScreenWidth
        sh := A_ScreenHeight

        if (n = 1) { ; Rainbow
            DllCall("gdi32\BitBlt", "Ptr", h, "Int", 0, "Int", 0, "Int", sw, "Int", sh, "Ptr", h, "Int", 0, "Int", 0, "UInt", 0x550009)
            Sleep(40)
        }
        else if (n = 2) { ; Tunnel
            DllCall("gdi32\StretchBlt", "Ptr", h, "Int", 10, "Int", 10, "Int", sw-20, "Int", sh-20, "Ptr", h, "Int", 0, "Int", 0, "Int", sw, "Int", sh, "UInt", 0xCC0020)
            Sleep(20)
        }
        else if (n = 3) { ; Melter
            x := Random(0, sw)
            DllCall("gdi32\BitBlt", "Ptr", h, "Int", x, "Int", 10, "Int", 60, "Int", sh, "Ptr", h, "Int", x, "Int", 0, "UInt", 0xCC0020)
            Sleep(1)
        }
        else if (n = 4) { ; Tin.exe
            h_slice := Random(10, 40), y_pos := Random(0, sh - h_slice), x_offset := Random(-40, 40)
            DllCall("gdi32\BitBlt", "Ptr", h, "Int", x_offset, "Int", y_pos, "Int", sw, "Int", h_slice, "Ptr", h, "Int", 0, "Int", y_pos, "UInt", 0xCC0020)
            Sleep(5)
        }
        else if (n = 5) { ; Trisodium Flood
            x := Random(0, sw-150), y := Random(0, sh-150)
            ico := DllCall("LoadIcon", "Ptr", 0, "Ptr", Random(32513, 32516))
            DllCall("user32\DrawIconEx", "Ptr", h, "Int", x, "Int", y, "Ptr", ico, "Int", 150, "Int", 150, "UInt", 0, "Ptr", 0, "UInt", 3)
            Sleep(10)
        }
        else if (n = 6) { ; Hydrogen.exe
            DllCall("gdi32\BitBlt", "Ptr", h, "Int", Random(-15, 15), "Int", Random(-15, 15), "Int", sw, "Int", sh, "Ptr", h, "Int", 0, "Int", 0, "UInt", 0xCC0020)
            DllCall("gdi32\StretchBlt", "Ptr", h, "Int", 1, "Int", 1, "Int", sw-2, "Int", sh-2, "Ptr", h, "Int", 0, "Int", 0, "Int", sw, "Int", sh, "UInt", 0xCC0020)
            Sleep(10)
        }
        else if (n = 7) { ; 000.exe Line Glitch
            ; Disegna linee nere o colorate casuali che tagliano lo schermo
            DllCall("gdi32\BitBlt", "Ptr", h, "Int", 0, "Int", Random(0, sh), "Int", sw, "Int", Random(1, 5), "Ptr", h, "Int", Random(-10, 10), "Int", 0, "UInt", 0xCC0020)
            Sleep(10)
        }
        else if (n = 8) { ; NoEscape Screen Screw
            ; Effetto distorsione a vite (Stretch verso l'interno con offset)
            DllCall("gdi32\StretchBlt", "Ptr", h, "Int", -10, "Int", -10, "Int", sw+20, "Int", sh+20, "Ptr", h, "Int", 0, "Int", 0, "Int", sw, "Int", sh, "UInt", 0xCC0020)
            Sleep(30)
        }
        
        DllCall("ReleaseDC", "Ptr", 0, "Ptr", h)
    }
}