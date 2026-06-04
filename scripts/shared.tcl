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

set prefix "\[sisyphus\]"

proc fatal {msg} {
    set frame [info frame -1]
    set file [dict get $frame file]
    set line [dict get $frame line]
    puts stderr "\033\[31m${::prefix} FATAL: $msg ($file:$line)\033\[0m"
    exit 1
}

proc warn {msg} {
    puts "\033\[33m${::prefix} WARN: $msg\033\[0m"
}

proc log {msg} {
    puts "\033\[34m${::prefix} INFO: $msg\033\[0m"
}
