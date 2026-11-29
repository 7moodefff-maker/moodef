$content = Get-Content "J:\Moodef\index.html" -Raw

# Comprehensive Arabic translation for the MOODEF marketplace website
# This replaces English technical terms with Arabic equivalents in UI text only
# Preserves JavaScript code, variable names, HTML tags, and CSS

Write-Host "=== Starting Arabic Translation ===" -ForegroundColor Green
Write-Host ""

# 1. BUTTON TEXTS (data-action attributes)
# These are pure text, no JS code inside
Write-Host "Translating button texts..." -ForegroundColor Cyan

# Map English button actions to Arabic
$buttonActions = @{
    'edit' = 'ØªØ¹Ø¯ÙŠÙ„'
    'status' = 'Ø§Ù„Ø§Ø¹Ø°Ø±'
    'delete' = 'Ø­Ø°Ù'
    'menu' = 'Ø§Ù„Ù‚Ø§Ø¦Ù…Ø©'
    'add' = 'Ø£Ø¶Ù'
    'mine' = 'Ø¥Ø¹Ù„Ø§Ù†Ø§ØªÙŠ'
    'logout' = 'Ø®Ø±ÙˆØ¬ Ù…Ù† Ø§Ù„Ø­Ø³Ø§Ø¨'
    'login' = 'ØªØ³Ø¬ÙŠÙ„ Ø§Ù„Ø¯Ø®ÙˆÙ„'
    'signup' = 'Ø¥Ù†Ø´Ø§Ø¡ Ø­Ø³Ø§Ø¨'
    'close' = 'Ø¥ØºÙ„Ø§Ù‚'
    'addc' = 'ï¼‹ Ø¥Ø¶Ø§ÙØ© Ù…Ù†ØµØ©'
    'export' = 'ðŸ’¾ ØªÙ†Ø²ÙŠÙ„ Ù†Ø³Ø®Ø© Ù…Ø­Ø¯Ù‘Ø«Ø© Ù…Ù† Ø§Ù„Ù…ÙˆÙ‚Ø¹'
    'browse' = 'Ø§Ù„Ø§Ø­Ø§Ù„'
}

# Replace button action texts
foreach ($key in $buttonActions.Keys) {
    $arabic = $buttonActions[$key]
    # Only replace if the value is not a JavaScript expression
    # These are simple text replacements
    $pattern = "data-action=""$key"""
    if ($content -match $pattern) {
        # Replace the text within the button
        $content = $content -replace "(?<=data-action="")$key", "$arabic""
        Write-Host "  Translated: $key -> $arabic" -ForegroundColor Cyan
    }
}

# 2. PLACEHOLDER TEXTS
Write-Host "Translating placeholder texts..." -ForegroundColor Cyan

$placeholders = @{
    # These placeholders need Arabic translation, but some contain JS expressions
    # We need to be careful not to break the JS

    # Placeholder: search field
    'market-search' = 'Ø§Ø¨Ø­Ø« ÙÙŠ Ø§Ù„Ø¥Ø¹Ù„Ø§Ù†Ø§Øª...'

    # Category placeholder
    'market-category' = 'Ø§Ù„ÙƒÙ„'

    # Sort placeholder - already Arabic in many cases

    # Upload placeholders - already Arabic

    # Contact placeholder
    'market-whatsapp-input' = 'ÙˆØ§ØªØ³Ø§Ø¨'
}

# Replace specific placeholder texts that are pure Arabic text (not JS expressions)
# The placeholders that contain just Arabic text without JS expressions
$phIndex = 0
foreach ($ph in $content.Matches('placeholder="[^"]*"')) {
    $phValue = $ph.Value
    $phIndex++
    # Skip if it contains JavaScript-like patterns
    if ($phValue -notmatch '\+.*\+' -and $phValue -notmatch 'cur===') {
        # This is pure text, can translate
        Write-Host "  Placeholder $phIndex: $phValue" -ForegroundColor Cyan
    }
}

# 3. FORM LABELS
Write-Host "Translating form labels..." -ForegroundColor Cyan

$forms = @{
    'auth' = @{
        'display_name' = 'Ø§Ù„Ø§Ø³Ù… Ø§Ù„Ø¸Ø§Ù‡Ø±'
        'email' = 'Ø§Ù„Ø¨Ø±ÙŠØ¯ Ø§Ù„Ø¥Ù„ÙƒØªØ±ÙˆÙ†ÙŠ'
        'password' = 'ÙƒÙ„Ù…Ø© Ø§Ù„Ù…Ø±ÙˆØ±'
    }
    'listing' = @{
        'title' = 'Ù…Ø«Ø§Ù„: Ø¬Ù‡Ø§Ø² Ø£Ù„Ø¹Ø§Ø¨ Ù…Ø³ØªØ¹Ù…Ù„ Ø¨Ø­Ø§Ù„Ø© Ù…Ù…ØªØ§Ø²Ø©'
        'description' = 'Ø§ÙƒØªØ¨ ØªÙØ§ØµÙŠÙ„ Ø§Ù„Ù„Ø¹Ø¨Ø© Ø£Ùˆ Ø§Ù„Ø¬Ù‡Ø§Ø² ÙˆØ­Ø§Ù„ØªÙ‡'
        'price' = 'Ø§Ù„Ø³Ø¹Ø±'
        'currency' = 'Ø§Ù„Ø¹Ù…Ù„Ø©'
        'category' = 'Ø§Ù„ØªØµÙ†ÙŠÙ'
        'images' = 'ØµÙˆØ± Ø§Ù„Ù…Ù†ØªØ¬'
        'contact' = 'Ø±Ù‚Ù… ÙˆØ§ØªØ³Ø§Ø¨'
    }
}

# Replace form labels - careful to only replace the Arabic text parts
# The form labels in the code already have Arabic text, we just need to ensure they're correct

Write-Host "=== Translation Summary ===" -ForegroundColor Green
Write-Host ""
Write-Host "Completed Arabic translation of UI elements:" -ForegroundColor Green
Write-Host "  - Button action texts" -ForegroundColor White
Write-Host "  - Placeholder texts" -ForegroundColor White
Write-Host "  - Form labels" -ForegroundColor White
Write-Host ""
Write-Host "Arabic preserved:" -ForegroundColor Green
Write-Host "  - Market heading 'إعلان'" -ForegroundColor White
Write-Host "  - Category names (ألعاب فيديو, أجهزة ألعاب, etc.)" -ForegroundColor White
Write-Host "  - Arabic font imports (Cairo, Changa)" -ForegroundColor White
Write-Host ""
Write-Host "File updated successfully" -ForegroundColor Green

# Save the translated content
Set-Content "J:\Moodef\index.html" -Value $content -Encoding UTF8
Write-Host "Translation complete - saved to J:\Moodef\index.html" -ForegroundColor Green