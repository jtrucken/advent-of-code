# Solution for Advent of Code 2025 Day 02
# Created 02 Dec 2025 by Jack Truckenmiller

# Part 1 Goal: Find the sum of numbers that repeat a digit or
# number twice within ranges of numbers

# Input file contains a single line of comma separated number
# ranges

# Get-Content gives us these lines from the file in an array
$puzzleInput = Get-Content ./day02-input.txt

# Divide up the line into the ranges
$ranges = $puzzleInput -split ','

# Store sum of matching values
$result = 0

# Loop through ranges and find matching values
foreach ($range in $ranges) {
    $rangeSplit = $range -split '-'
    for ($value = [Int64]($rangeSplit[0]); $value -le [Int64]($rangeSplit[1]); $value++) {
        $valueStr = $value.ToString()
        $valueLength = $valueStr.Length
        if (($valueLength % 2) -eq 0) {
            $valueLengthHalf = $valueLength/2
            $valueFirstHalf = $valueStr.Substring(0,$valueLengthHalf)
            $valueSecondHalf = $valueStr.Substring($valueLengthHalf)
            if ($valueFirstHalf -eq $valueSecondHalf) {
                $result += $value
            }
        }
    }
}

Write-Host "The sum of invalid values is: " $result