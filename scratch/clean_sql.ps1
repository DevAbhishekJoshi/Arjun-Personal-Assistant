$inputFile = "D:\arjun-repo\Arjun\temp_restore\db_backup.sql"
$outputFile = "D:\arjun-repo\Arjun\temp_restore\cleaned_restore.sql"

$content = Get-Content $inputFile

$cleanSql = @()
$cleanSql += "-- Cleaned Supabase Restore Script"
$cleanSql += "-- Created by Arjun Assistant"
$cleanSql += ""

# Search for the start of public table definitions (around line 3272)
$extract = $false
foreach ($line in $content) {
    # Start capturing when we see public schema objects
    if ($line -match "CREATE TABLE public\." -or $line -match "COPY public\." -or $line -match "ALTER TABLE ONLY public\.") {
        $extract = $true
    }
    
    # Skip auth, storage, and other internal schemas
    if ($line -match "CREATE TABLE auth\." -or $line -match "CREATE TABLE storage\." -or $line -match "CREATE TABLE realtime\.") {
        $extract = $false
    }

    if ($extract) {
        $cleanSql += $line
    }
    
    # If it's a COPY command, we need to capture until the end of the data block (\.)
    if ($line -match "COPY public\..* FROM stdin") {
        # The loop will continue and capture until it hits \.
    }
    
    if ($line -eq "\.") {
        $extract = $false
    }
}

$cleanSql | Out-File $outputFile -Encoding utf8
Write-Host "Cleaned SQL saved to $outputFile"
