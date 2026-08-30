$inputFile = "D:\arjun-repo\Arjun\temp_restore\db_backup.sql"
$outputFile = "D:\arjun-repo\Arjun\temp_restore\final_restore.sql"

$content = Get-Content $inputFile

$cleanSql = @()
$cleanSql += "-- Final Cleaned Supabase Restore Script"
$cleanSql += "-- Enable extensions"
$cleanSql += "CREATE EXTENSION IF NOT EXISTS vector;"
$cleanSql += ""

$extract = $false
foreach ($line in $content) {
    # Skip owners and system settings
    if ($line -match "OWNER TO" -or $line -match "SET " -or $line -match "SELECT pg_catalog") {
        continue
    }

    # Capture public schema objects
    if ($line -match "CREATE TABLE public\." -or $line -match "COPY public\." -or $line -match "ALTER TABLE ONLY public\.") {
        $extract = $true
    }
    
    # Stop if we hit other schemas
    if ($line -match "CREATE TABLE auth\." -or $line -match "CREATE TABLE storage\." -or $line -match "CREATE TABLE realtime\.") {
        $extract = $false
    }

    if ($extract) {
        # Clean up lines - remove schema qualifiers if they cause issues, but keeping public. is usually fine
        $cleanSql += $line
    }
    
    if ($line -eq "\.") {
        $extract = $false
    }
}

$cleanSql | Out-File $outputFile -Encoding utf8
Write-Host "Final SQL saved to $outputFile"
