$content = Get-Content "J:\Moodef\index.html" -Raw

$oldHeader = '<button class="btn" id="editBtn" data-act="toggle"></button>'
$newHeader = '<button class="btn" id="editBtn" data-act="toggle"></button><button class="btn" onclick="toggleLang()">🌐 EN/AR</button>'

$content = $content.Replace($oldHeader, $newHeader)
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
"Done"