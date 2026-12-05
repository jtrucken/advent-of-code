# Solution for Advent of Code 2025 Day 03
# Created 03 Dec 2025 by Jack Truckenmiller

# Part 1 Goal: Find the sum of largest possible joltages 

# Input file contains a rows of numbers representing battery
# banks with joltage ratings for each battery

# Function to get highest value from string of numbers
function Get-HighestValue {
    param (
        # String of numbers to get the highest from
        [Parameter(Mandatory)]
        [string]
        $InputString
    )
    
    $highestValue = $InputString[0]
    for ($i = 1; $i -lt $InputString.Length; $i++) {
        if ($highestValue -le $InputString[$i]) {
            $highestValue = $InputString[$i]
        }
    }

    return $highestValue
}

# Get-Content gives us these lines from the file in an array
$puzzleInput = Get-Content ./day03-input.txt

# Initialize result storage
$result = 0

# Loop through the banks, and get the highest value by putting
# the first highest number in the string together with the second
# highest after it
foreach ($bank in $puzzleInput) {
    $firstValue = Get-HighestValue -InputString $bank
    $firstValueIndex = $bank.IndexOf($firstValue)
    if ($firstValueIndex + 1 -eq $bank.Length) {
        $secondValue = $firstValue
        $firstValue = Get-HighestValue -InputString $bank.Substring(0,$bank.Length - 1)
    }
    else {
        $secondValue = Get-HighestValue -InputString $bank.Substring($firstValueIndex + 1)
    }
    $result += [int]($firstValue + $secondValue)
    $batteryArray = @($firstValue,$secondValue)
    $previousValueIndex = $bank.IndexOf($secondValue)
    for ($j = 2; $j -lt 12; $j++) {
        if ($previousValueIndex + 1 -eq)
    }
}

Write-Host "The total output joltage is: " $result