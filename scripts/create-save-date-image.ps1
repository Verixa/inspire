# Rebuild the social preview with the same local fonts and photograph as the page.
param([ValidateSet('library', 'table')][string]$Style = 'library')
$ErrorActionPreference = 'Stop'
$isTable = $Style -eq 'table'
Add-Type -AssemblyName System.Drawing
$projectDirectory = Split-Path -Parent $PSScriptRoot
$assetDirectory = Join-Path $projectDirectory 'assets'
$fontCollection = [System.Drawing.Text.PrivateFontCollection]::new()
foreach ($fontFile in @('font-1.ttf', 'font-2.ttf', 'font-5.ttf', 'font-6.ttf')) {
    $fontCollection.AddFontFile((Join-Path $assetDirectory $fontFile))
}
$serifFamily = $fontCollection.Families | Where-Object Name -eq 'Cormorant Garamond' | Select-Object -First 1
$sansFamily = $fontCollection.Families | Where-Object Name -like 'DM Sans*' | Select-Object -First 1
$bitmap = [System.Drawing.Bitmap]::new(1200, 630)
$graphics = [System.Drawing.Graphics]::FromImage($bitmap)
$graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$graphics.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
$paperColour = if ($isTable) { '#fcf8ef' } else { '#f3eddf' }
$inkColour = if ($isTable) { '#934d36' } else { '#263c31' }
$graphics.Clear([System.Drawing.ColorTranslator]::FromHtml($paperColour))
$inkBrush = [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml($inkColour))
$linePen = [System.Drawing.Pen]::new([System.Drawing.ColorTranslator]::FromHtml('#c8c7b3'), 1)
$photoPen = [System.Drawing.Pen]::new([System.Drawing.Color]::FromArgb(150, 243, 237, 223), 1)
$format = [System.Drawing.StringFormat]::new()
$format.Alignment = [System.Drawing.StringAlignment]::Center
$format.LineAlignment = [System.Drawing.StringAlignment]::Center
$fonts = @(
    [System.Drawing.Font]::new($serifFamily, 30, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel),
    [System.Drawing.Font]::new($serifFamily, 156, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel),
    [System.Drawing.Font]::new($serifFamily, 40, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel),
    [System.Drawing.Font]::new($sansFamily, 29, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel),
    [System.Drawing.Font]::new($sansFamily, 24, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel),
    [System.Drawing.Font]::new($serifFamily, 34, [System.Drawing.FontStyle]::Italic, [System.Drawing.GraphicsUnit]::Pixel)
)
if ($isTable) {
    $format.Alignment = [System.Drawing.StringAlignment]::Near
    $fonts[0].Dispose()
    $fonts[1].Dispose()
    $fonts[2].Dispose()
    $fonts[0] = [System.Drawing.Font]::new($sansFamily, 28, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
    $fonts[1] = [System.Drawing.Font]::new($sansFamily, 132, [System.Drawing.FontStyle]::Regular, [System.Drawing.GraphicsUnit]::Pixel)
    $fonts[2] = [System.Drawing.Font]::new($serifFamily, 40, [System.Drawing.FontStyle]::Italic, [System.Drawing.GraphicsUnit]::Pixel)
}

function Draw-CenteredText([string]$Text, [single]$Top, [single]$Height, [System.Drawing.Font]$Font) {
    $textLeft = if ($isTable) { 70 } else { 44 }
    $textWidth = if ($isTable) { 640 } else { 672 }
    $graphics.DrawString($Text, $Font, $inkBrush, [System.Drawing.RectangleF]::new($textLeft, $Top, $textWidth, $Height), $format)
}

Draw-CenteredText 'Join us for' 68 44 $fonts[0]
Draw-CenteredText 'Inspire,' 104 170 $fonts[1]
Draw-CenteredText 'A Charlotte Mason Gathering' 272 58 $fonts[2]
if ($isTable) { $graphics.DrawLine($linePen, 70, 355, 680, 355) }
else { $graphics.DrawLine($linePen, 110, 355, 650, 355) }
Draw-CenteredText 'Saturday April 24, 2027' 379 46 $fonts[3]
Draw-CenteredText "At the Metropolitan Bible Church`nin Ottawa" 438 70 $fonts[4]
Draw-CenteredText 'Registration coming soon' 535 52 $fonts[5]

if ($isTable) {
    $photo = [System.Drawing.Image]::FromFile((Join-Path $assetDirectory 'books-and-pastries.jpg'))
    $arch = [System.Drawing.Drawing2D.GraphicsPath]::new()
    $arch.AddArc(782, 62, 396, 396, 180, 180)
    $arch.AddLine(1178, 260, 1178, 568)
    $arch.AddLine(1178, 568, 782, 568)
    $arch.CloseFigure()
    $graphics.SetClip($arch)
    $sourceWidth = [single]($photo.Height * 396 / 506)
    $sourceLeft = [single](($photo.Width - $sourceWidth) / 2)
    $graphics.DrawImage($photo, [System.Drawing.Rectangle]::new(782, 62, 396, 506), $sourceLeft, 0, $sourceWidth, $photo.Height, [System.Drawing.GraphicsUnit]::Pixel)
    $graphics.ResetClip()
    $arch.Dispose()
} else {
    $photo = [System.Drawing.Image]::FromFile((Join-Path $assetDirectory 'vintage-books-and-coffee.jpg'))
    $graphics.FillRectangle($inkBrush, 760, 0, 440, 630)
    $photoWidth = [single]396
    $photoHeight = [single]($photo.Height * $photoWidth / $photo.Width)
    $photoTop = [single]((630 - $photoHeight) / 2)
    $graphics.DrawImage($photo, [System.Drawing.RectangleF]::new(782, $photoTop, $photoWidth, $photoHeight))
    $graphics.DrawRectangle($photoPen, 781, 21, 398, 588)
}

$jpegEncoder = [System.Drawing.Imaging.ImageCodecInfo]::GetImageEncoders() | Where-Object MimeType -eq 'image/jpeg'
$jpegParameters = [System.Drawing.Imaging.EncoderParameters]::new(1)
$jpegParameters.Param[0] = [System.Drawing.Imaging.EncoderParameter]::new([System.Drawing.Imaging.Encoder]::Quality, [long]90)
$outputFilename = if ($isTable) { 'save-the-date-table-social.jpg' } else { 'save-the-date-vintage-social.jpg' }
$bitmap.Save((Join-Path $assetDirectory $outputFilename), $jpegEncoder, $jpegParameters)

$photo.Dispose()
$jpegParameters.Dispose()
foreach ($font in $fonts) { $font.Dispose() }
$format.Dispose()
$photoPen.Dispose()
$linePen.Dispose()
$inkBrush.Dispose()
$graphics.Dispose()
$bitmap.Dispose()
$fontCollection.Dispose()
Write-Output ('Created assets/' + $outputFilename + ' (1200 x 630).')
