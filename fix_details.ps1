$content = Get-Content "J:\Moodef\index.html" -Raw

# Use literal strings with @ to avoid PowerShell parsing
$old = [System.IO.File]::ReadAllText("J:\Moodef\old_string.txt", [System.Text.Encoding]::UTF8)
$new = [System.IO.File]::ReadAllText("J:\Moodef\new_string.txt", [System.Text.Encoding]::UTF8)

$oldEscaped = [regex]::Escape($old)
$content = $content -replace $oldEscaped, $new
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
"Done"