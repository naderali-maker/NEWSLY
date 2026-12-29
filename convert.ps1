Add-Type -AssemblyName System.Drawing, System.Drawing.Text, System.Drawing.Imaging

$b = New-Object System.Drawing.Bitmap(320, 320)
$g = [System.Drawing.Graphics]::FromImage($b)

$g.Clear([System.Drawing.Color]::White)

# Draw circular background (secondary-navy)
$circBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush([System.Drawing.Point]::new(160, 0), [System.Drawing.Point]::new(160, 320), [System.Drawing.Color]::FromArgb(0x24, 0x3B, 0x5A), [System.Drawing.Color]::FromArgb(0x17, 0x2B, 0x4D))
$g.FillEllipse($circBrush, 0, 0, 320, 320)

# Draw inner border
$borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(0x54, 0x5F, 0x72), 12)
$g.DrawEllipse($borderPen, 8, 8, 304, 304)

# Draw newspaper icon (simple representation - white rectangle with text-like area)
$iconBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)
$g.FillRectangle($iconBrush, 110, 85, 100, 170)  # simplified newspaper shape

# Draw orange accent dot
$dotBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(0xF4, 0xA2, 0x61))
$g.FillEllipse($dotBrush, 260, 56, 24, 24)

$g.Dispose()
$b.Save('assets/images/logo/newspaper_splash.png')
$b.Dispose()

Write-Host 'PNG created successfully'