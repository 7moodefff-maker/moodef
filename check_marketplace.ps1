$content = Get-Content "J:\Moodef\index.html" -Raw

Write-Host "=== MARKETPLACE ARABIC CHECK ===" -ForegroundColor Green

# Check marketplace-specific Arabic terms - use simple patterns
$terms = @()
$terms += "إعلان"
$terms += "البحث"
$terms += "السعر"
$terms += "الوصف"
$terms += "الفئة"
$terms += "بائع"
$terms += "مستعمل"
$terms += "جديد"
$terms += "أخرى"
$terms += "ألعاب فيديو"
$terms += "أجهزة ألعاب"
$terms += "إكسسوارات"
$terms += "بي سي جيمينج"

Write-Host "Marketplace Arabic terms:" -ForegroundColor Cyan
foreach ($term in $terms) {
    $found = $content -match $term
    if ($found) { Write-Host "  found: $term" -ForegroundColor Green } else { Write-Host "  MISSING: $term" -ForegroundColor Red }
}

# Check the cats array
$catsStart = $content.IndexOf('const cats=')
if ($catsStart -ge 0) {
    $catsSection = $content.Substring($catsStart, 300)
    Write-Host "" -ForegroundColor Yellow
    Write-Host "Categories array:" -ForegroundColor Yellow
    Write-Host $catsSection -ForegroundColor White
}

# Check button texts
$buttons = @()
$buttons += "أضف إعلانك"
$buttons += "إعلاناتي"
$buttons += "تسجيل الدخول"
$buttons += "خروج من الحساب"
$buttons += "القائمة"
$buttons += "إغلاق"
$buttons += "تعديل"
$buttons += "حذف"
$buttons += "حالة"
$buttons += "حفظ"
$buttons += "نشر"

Write-Host "" -ForegroundColor Cyan
Write-Host "Button texts:" -ForegroundColor Cyan
foreach ($btn in $buttons) {
    $found = $content -match $btn
    if ($found) { Write-Host "  found: $btn" -ForegroundColor Green } else { Write-Host "  MISSING: $btn" -ForegroundColor Red }
}

# Check form labels
$forms = @()
$forms += "اسم اللعبة"
$forms += "الوصف"
$forms += "السعر"
$forms += "العملة"
$forms += "التصنيف"
$forms += "صور الإعلان"
$forms += "رقم واتساب"

Write-Host "" -ForegroundColor Cyan
Write-Host "Form labels:" -ForegroundColor Cyan
foreach ($f in $forms) {
    $found = $content -match $f
    if ($found) { Write-Host "  found: $f" -ForegroundColor Green } else { Write-Host "  MISSING: $f" -ForegroundColor Red }
}

Write-Host ""
Write-Host "=== MARKETPLACE CHECK COMPLETE ===" -ForegroundColor Green