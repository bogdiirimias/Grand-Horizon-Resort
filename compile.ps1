try {
    $xmlPath = Resolve-Path "./hotel.xml"
    $xslPath = Resolve-Path "./hotel.xsl"
    $outputPath = Join-Path (Get-Item ".").FullName "Hotel Grand Horizon Resort.html"

    Write-Host "Loading XML from $xmlPath"
    $xml = New-Object System.Xml.XmlDocument
    $xml.Load($xmlPath)

    Write-Host "Loading XSLT from $xslPath"
    $xslt = New-Object System.Xml.Xsl.XslCompiledTransform
    $settings = New-Object System.Xml.Xsl.XsltSettings($true, $true)
    $resolver = New-Object System.Xml.XmlUrlResolver
    $xslt.Load($xslPath, $settings, $resolver)

    Write-Host "Transforming..."
    $writer = New-Object System.IO.StreamWriter($outputPath, $false, [System.Text.Encoding]::UTF8)
    $xslt.Transform($xml, $null, $writer)
    $writer.Close()
    Write-Host "Success: Generated $outputPath"
}
catch {
    Write-Host "ERROR: $_"
}

try {
    $xmlPath = Resolve-Path "./hotel_stats.xml"
    $xslPath = Resolve-Path "./hotel_stats.xsl"
    $outputPath = Join-Path (Get-Item ".").FullName "Hotel Grand Horizon Resort Stats.html"

    Write-Host "Loading XML from $xmlPath"
    $xml = New-Object System.Xml.XmlDocument
    $xml.Load($xmlPath)

    Write-Host "Loading XSLT from $xslPath"
    $xslt = New-Object System.Xml.Xsl.XslCompiledTransform
    $settings = New-Object System.Xml.Xsl.XsltSettings($true, $true)
    $resolver = New-Object System.Xml.XmlUrlResolver
    $xslt.Load($xslPath, $settings, $resolver)

    Write-Host "Transforming..."
    $writer = New-Object System.IO.StreamWriter($outputPath, $false, [System.Text.Encoding]::UTF8)
    $xslt.Transform($xml, $null, $writer)
    $writer.Close()
    Write-Host "Success: Generated $outputPath"
}
catch {
    Write-Host "ERROR: $_"
}

# Stergem vechile fisiere pentru a evita confuzia
$oldFiles = @(
    "hotel.html",
    "hotel_stats.html"
)
foreach ($file in $oldFiles) {
    $fPath = Join-Path (Get-Item ".").FullName $file
    if (Test-Path $fPath) {
        Remove-Item $fPath -Force
        Write-Host "Removed old file: $fPath"
    }
}
