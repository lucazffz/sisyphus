# =============================================================================
# shared.tcl
# Project-level shared utilities — loads .env and provides helpers
# =============================================================================
proc load_env {path} {
    set f [open $path r]
    while {[gets $f line] >= 0} {
        if {[regexp {^([^#=]+)=(.*)$} $line _ k v]} {
            set ::env([string trim $k]) [string trim $v]
        }
    }
    close $f
}

load_env [file join [file dirname [info script]] "../.env"]

proc fatal {msg} {
    set frame [info frame -1]
    set file [dict get $frame file]
    set line [dict get $frame line]
    puts stderr "\033\[31m\[Sisyphus\] FATAL: $msg ($file:$line)\033\[0m"
    exit 1
}

proc warn {msg} {
    puts "\033\[33m\[Sisyphus\] WARN: $msg\033\[0m"
}

proc log {msg} {
    puts "\033\[34m\[Sisyphus\] INFO: $msg\033\[0m"
}
