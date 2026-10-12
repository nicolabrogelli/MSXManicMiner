after time 3 {keymatrixdown 7 128}
after time 3.2 {keymatrixup 7 128}
after time 5 {
    set err [catch {screenshot "C:/Users/87003101/Documents/Progetti/asm/MSX-MANICMINER/out/ingame.png"} msg]
    set f [open "C:/Users/87003101/Documents/Progetti/asm/MSX-MANICMINER/out/log.txt" "w"]
    puts $f "Code: $err, Msg: $msg"
    close $f
    exit
}
