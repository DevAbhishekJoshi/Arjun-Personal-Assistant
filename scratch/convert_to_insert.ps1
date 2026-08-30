$inputFile = "D:\arjun-repo\Arjun\temp_restore\final_restore.sql"
$outputFile = "D:\arjun-repo\Arjun\temp_restore\insert_data.sql"

$lines = Get-Content $inputFile
$output = @()

$tableName = ""
$columns = ""
$inCopy = $false

foreach ($line in $lines) {
    if ($line -match "COPY (public\.\w+) \((.*)\) FROM stdin;") {
        $tableName = $matches[1]
        $columns = $matches[2]
        $inCopy = $true
        continue
    }

    if ($line -eq "\.") {
        $inCopy = $false
        continue
    }

    if ($inCopy) {
        $values = $line -split "`t"
        $formattedValues = @()
        foreach ($val in $values) {
            if ($val -eq "\N") {
                $formattedValues += "NULL"
            } elseif ($val -match "^\[.*\]$") {
                # Vector format
                $formattedValues += "'$val'"
            } elseif ($val -as [double] -and $val -notmatch "[a-zA-Z]") {
                # Number
                $formattedValues += $val
            } else {
                # String - escape single quotes
                $escaped = $val.Replace("'", "''")
                $formattedValues += "'$escaped'"
            }
        }
        $valString = $formattedValues -join ", "
        $output += "INSERT INTO $tableName ($columns) VALUES ($valString);"
    }
}

$output | Out-File $outputFile -Encoding utf8
Write-Host "Converted to INSERT statements in $outputFile"
