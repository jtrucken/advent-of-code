# Solution for Advent of Code 2025 Day 01
# Created 01 Dec 2025 by Jack Truckenmiller

# Part 1 Goal: Find the number of times the safe dial points at 0

# Input file contains a column of rotation instructions with L
# indicating the dial should rotate left the number next to it
# and R that the dial should rotate right

# Get-Content gives us these lines from the file in an array
$puzzleInput = Get-Content ./day01-input.txt

# Initialize dial value
$dialValue = 50

# Initialize solution value
$numberOf0s = 0
$zeroesPassed = 0

# Spin the dial according to the directions, stayin between 0
# and 99, counting any time the value is 0
foreach ($instruction in $puzzleInput) {
    $direction = $instruction.Substring(0,1)
    # Some instructions have a distance greater than 99+, but since 100
    # simply rotates back to where we started, we only care about the last
    # two digits of the inputs
    if ($instruction.Length -gt 3) {
        $distance = [int]($instruction.Substring($instruction.Length-2))
        $trueDistance = [int]($instruction.Substring(1))
        $zeroesPassed += [Math]::Floor($trueDistance/100)
    }
    else {
        $distance = [int]($instruction.Substring(1))
    }
    if ($direction -eq "L") {
        $rawValue = $dialValue - $distance
        if ($rawValue -eq 0) {
            $numberOf0s++
            #$zeroesPassed++
            $dialValue = $rawValue
        }
        elseif ($rawValue -lt 0) {
            $dialValue = 100 + $rawValue
            $zeroesPassed++
            if ($dialValue -eq 0) {
                $numberOf0s++
                #$zeroesPassed++
            }
        }
        else {
            $dialValue = $rawValue
        }
    }
    elseif ($direction -eq "R") {
        $rawValue = $dialValue + $distance
        if ($rawValue -gt 99) {
            $dialValue = $rawValue - 100
            $zeroesPassed++
            if ($dialValue -eq 0) {
                $numberOf0s++
                #$zeroesPassed++
            }
        }
        else {
            $dialValue = $rawValue
        }
    }
}
Write-Host "The number of times the dial lands on 0 is: " $numberOf0s
Write-Host "The number of 0s passed is: " $zeroesPassed