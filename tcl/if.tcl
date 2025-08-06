# Set the variable x to the argument
set x [lindex $argv 0]
# Test for condition 1
if {$x == 1} {
puts "Condition 1 - You entered: $x"
# Test for condition 1
} elseif {$x == 2} {
puts "Condition 2 - You entered: $x"
# If neither condition is met perform the default action
} else {
puts "$x is not a valid argument"
}
