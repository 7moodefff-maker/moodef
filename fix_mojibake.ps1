$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== FIXING MOJIBAKE IN JSON DATA ===" -ForegroundColor Green

# Create backup first
$backupPath = "J:\Moodef\index.html.backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
Copy-Item "J:\Moodef\index.html" $backupPath
Write-Host "Backup created: $backupPath" -ForegroundColor Cyan

# Find the JSON data section
$jsonStart = $content.IndexOf('window.__DATA__')
$jsonEnd = $content.IndexOf('</script>', $jsonStart)
if ($jsonEnd -lt $jsonStart) {
    Write-Host "ERROR: Could not find JSON section" -ForegroundColor Red
    exit 1
}

$jsonSection = $content.Substring($jsonStart, $jsonEnd - $jsonStart)
Write-Host "JSON section length: $($jsonSection.Length)" -ForegroundColor Cyan

# Function to decode UTF-8 bytes that were misinterpreted as Latin-1
function Decode-Mojibake {
    param($text)
    # The mojibake characters are Latin-1 representations of UTF-8 bytes
    # We need to convert them back to proper UTF-8
    $bytes = [System.Text.Encoding]::GetEncoding("ISO-8859-1").GetBytes($text)
    $decoded = [System.Text.Encoding]::UTF8.GetString($bytes)
    return $decoded
}

# Test the decoding
$test = "Ø³ÙˆÙ†ÙŠ 1"
$decodedTest = Decode-Mojibake $test
Write-Host "Test decode: '$test' -> '$decodedTest'" -ForegroundColor Yellow

# Now process the entire JSON section
# We need to decode all string values in the JSON
# The safest approach: decode the entire JSON section as if it were Latin-1 bytes

# Actually, let's be more careful - only decode the parts that look like mojibake
# Mojibake pattern: sequences of Latin-1 chars in range Ø§-ÙŠ (Arabic UTF-8 bytes)

# Better approach: Find all JSON string values and decode them
# The JSON has format: {"key":"value",...}
# We'll use a regex to find string values and decode them

$fixedJson = $jsonSection

# Use a more targeted approach: replace known mojibake patterns
# But since there are many, let's use the byte conversion approach on the whole JSON
# First, let's verify the JSON is valid after our fix approach

# Approach: Convert the entire JSON section from "Latin-1 interpreted UTF-8" back to UTF-8
# This means: treat the JSON string as if each char is a byte (Latin-1), then decode as UTF-8

try {
    $jsonBytes = [System.Text.Encoding]::GetEncoding("ISO-8859-1").GetBytes($jsonSection)
    $fixedJsonSection = [System.Text.Encoding]::UTF8.GetString($jsonBytes)

    # Validate it's valid JSON by checking if it parses
    # Just do a quick sanity check
    if ($fixedJsonSection -match 'window\.__DATA__\s*=\s*\[.*\]') {
        Write-Host "JSON decode successful!" -ForegroundColor Green

        # Replace in content
        $newContent = $content.Substring(0, $jsonStart) + $fixedJsonSection + $content.Substring($jsonEnd)

        Set-Content "J:\Moodef\index.html" -Value $newContent -Encoding UTF8
        Write-Host "File updated successfully!" -ForegroundColor Green
    } else {
        Write-Host "ERROR: Decoded JSON doesn't look valid" -ForegroundColor Red
    }
} catch {
    Write-Host "ERROR during decode: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== FIX COMPLETE ===" -ForegroundColor Green