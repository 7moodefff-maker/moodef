$content = Get-Content "J:\Moodef\index.html" -Raw

$oldScript = 'function toggleLang() { currentLang = currentLang === ''ar'' ? ''en'' : ''ar''; document.documentElement.lang = currentLang; document.documentElement.dir = currentLang === ''ar'' ? ''rtl'' : ''ltr''; draw(); }'
$newScript = 'function toggleLang() { currentLang = currentLang === ''ar'' ? ''en'' : ''ar''; document.documentElement.lang = currentLang; document.documentElement.dir = currentLang === ''ar'' ? ''rtl'' : ''ltr''; let btn = document.getElementById(''langBtn''); if(btn) btn.textContent = currentLang === ''ar'' ? ''English'' : ''عربي''; draw(); }'

$content = $content.Replace($oldScript, $newScript)

$oldHeaderBtn = '<button class="btn" onclick="toggleLang()">🌐 EN/AR</button>'
$newHeaderBtn = '<button class="btn" id="langBtn" onclick="toggleLang()">English</button>'

$content = $content.Replace($oldHeaderBtn, $newHeaderBtn)
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
"Done"