for {set x 1} {$x > 0} {incr x} {
if {$x == 5} {
puts "Upper limit reached"
break
}
puts "x = $x"
}
