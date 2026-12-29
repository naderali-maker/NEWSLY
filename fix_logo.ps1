Add-Type -AssemblyName System.Drawing, System.Drawing.Text, System.Drawing.Imaging

$b = New-Object System.Drawing.Bitmap(320, 320)
$g = [System.Drawing.Graphics]::FromImage($b)

# Clear with transparent
$g.Clear([System.Drawing.Color]::Transparent)

# Draw circular background (secondary-navy) - r=150, solid fill
$solidBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(0x24, 0x3B, 0x5A))
$g.FillEllipse($solidBrush, 0, 0, 320, 320)

# Draw inner border - circle r=144, stroke 12
$borderPen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(0x54, 0x5F, 0x72), 12)
$g.DrawEllipse($borderPen, 8, 8, 304, 304)

# Draw orange accent dot
$dotBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(0xF4, 0xA2, 0x61))
$g.FillEllipse($dotBrush, 260, 56, 24, 24)

# Draw newspaper icon - from the SVG paths
# Path 1 (lower newspaper): roughly x=85 to x=235, y=160 to y=260 with curved edges
# Path 2 (upper newspaper): roughly x=85 to x=235, y=100 to y=180 with curved edges
$whiteBrush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)

# Draw lower newspaper shape (approximate from SVG path)
# The path goes: M160 260 -> C140 260 -> 125 250 -> 110 235 -> C95 220 -> 85 195 -> 85 160 -> C85 125 -> 95 100 -> 110 85 -> C125 70 -> 140 60 -> 160 60 -> C180 60 -> 195 70 -> 210 85 -> C225 100 -> 235 125 -> 235 160 -> C225 195 -> 225 220 -> 210 235 Z
# This shape fills the lower portion of the circle
$g.FillRectangle($whiteBrush, 85, 160, 150, 100)

# Draw upper newspaper shape (approximate from SVG path)
# The path goes: M160 180 -> C140 180 -> 125 175 -> 110 165 -> C95 155 -> 85 135 -> 85 100 -> C85 65 -> 95 40 -> 110 30 -> C125 20 -> 140 15 -> 160 15 -> C180 15 -> 195 20 -> 210 30 -> C225 45 -> 235 65 -> 235 100 -> C235 135 -> 225 155 -> 210 165 Z
# This shape fills the upper portion of the circle
$g.FillRectangle($whiteBrush, 85, 100, 150, 80)

# Save to the assets directory
$b.Save('C:\Users\KNG\Projects\newsly\assets\images\logo\newspaper_splash_fixed.png')
$b.Dispose()
$g.Dispose()

Write-Host 'PNG created successfully'