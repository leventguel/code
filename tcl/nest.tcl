if {$argc == 2} {
set x [lindex $argv 0]
set y [lindex $argv 1]
puts "Beginning the while loop"
for {set i $x} {$i <= $y} {incr i} {puts $i}
} else {
puts "Invalid number of arguments"
}
