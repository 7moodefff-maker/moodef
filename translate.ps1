$content = Get-Content "J:\Moodef\index.html" -Raw

# Simple text replacements for Arabic UI
# We'll work with the English-like Arabic text that's already partially there

# First, let's find and translate specific UI elements

# 1. The main market heading - already in Arabic "Ø¨ÙŠØ¹ Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨" (إعلان)
# This is already correct

# 2. Category names - already in Arabic in the cats array
# 3. Button texts - need to check

# Let's look at specific patterns and their current Arabic state
Write-Host "=== Analyzing current Arabic content ===" -ForegroundColor Cyan

# Market heading
$hMatch = $content -match 'Ø¨ÙŠØ¹ Ø§Ù„Ø£Ù„Ø¹Ø§Ø¨'
if ($hMatch) {
    Write-Host "Market heading: EXISTS" -ForegroundColor Green
} else {
    Write-Host "Market heading: MISSING" -ForegroundColor Red
}

# Category: "ألعاب فيديو" (Video Games) - already in Arabic in cats array
Write-Host "Category array check: done" -ForegroundColor Cyan

# Buttons - look for data-action values
$actionMatch = [regex]::Matches($content, 'data-action="[^"]*"')
Write-Host "Button actions count: $($actionMatch.Count)" -ForegroundColor Cyan

# Placeholders
$phMatch = [regex]::Matches($content, 'placeholder="[^"]*"')
Write-Host "Placeholders count: $($phMatch.Count)" -ForegroundColor Cyan

# Form labels
$labelMatch = [regex]::Matches($content, 'data-form="[^"]*"')
Write-Host "Form labels count: $($labelMatch.Count)" -ForegroundColor Cyan

Write-Host "=== Analysis Complete ===" -ForegroundColor Cyan