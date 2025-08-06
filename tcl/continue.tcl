for {set x 1} {$x < 11} {incr x} {
if {$x == 5} {
puts " "
continue
}
puts "x = $x"
}
