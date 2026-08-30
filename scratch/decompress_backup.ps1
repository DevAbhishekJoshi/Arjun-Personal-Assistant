$inputPath = "D:\arjun-repo\Arjun\db_cluster-04-12-2025@19-23-04.backup.gz"
$outputPath = "D:\arjun-repo\Arjun\temp_restore\db_backup.sql"
try {
    $input = [System.IO.File]::OpenRead($inputPath)
    $output = [System.IO.File]::Create($outputPath)
    $gzipStream = New-Object System.IO.Compression.GzipStream $input, ([System.IO.Compression.CompressionMode]::Decompress)
    $gzipStream.CopyTo($output)
    $gzipStream.Close()
    $output.Close()
    $input.Close()
    Write-Host "Success: Extracted to $outputPath"
} catch {
    Write-Host "Error: $($_.Exception.Message)"
}
