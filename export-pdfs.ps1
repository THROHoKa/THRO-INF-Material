[CmdletBinding()]
param(
    [string[]]$Deck,
    [string]$OutputDirectory,
    [string]$Chrome = (Join-Path $env:ProgramFiles 'Google\Chrome\Application\chrome.exe')
)

$ErrorActionPreference = 'Stop'
if (!(Test-Path -LiteralPath $Chrome -PathType Leaf)) {
    throw 'Chrome was not found. Pass its path with -Chrome.'
}

$root = Join-Path $PSScriptRoot 'slides'
$manifest = Get-Content -LiteralPath (Join-Path $root 'slides.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$selected = $manifest
if ($Deck) {
    $known = @($manifest | ForEach-Object { $_.id })
    foreach ($id in $Deck) {
        if ($id -cnotin $known) { throw "Unknown deck ID $id" }
    }
    $selected = $manifest | Where-Object { $_.id -cin $Deck }
}

foreach ($item in $selected) {
    $folder = Join-Path $root $item.id
    $index = (Resolve-Path -LiteralPath (Join-Path $folder 'index.html')).ProviderPath
    $page = ([Uri]$index).AbsoluteUri
    $directory = $folder
    $name = 'presentation.pdf'
    if ($OutputDirectory) {
        $directory = $OutputDirectory
        $name = $item.id + '.pdf'
        [void](New-Item -ItemType Directory -Force -Path $directory)
    }
    $destination = Join-Path $directory $name
    $token = [Guid]::NewGuid().ToString()
    $temporary = Join-Path $directory ('.print-' + $token + '.pdf')
    $profile = Join-Path ([IO.Path]::GetTempPath()) ('codex-slides-' + $token)
    $flags = @(
        '--headless=new', '--disable-gpu', '--no-first-run', '--no-default-browser-check',
        '--window-size=1440,1000', '--no-pdf-header-footer',
        ('"--user-data-dir=' + $profile + '"'), ('"--print-to-pdf=' + $temporary + '"'),
        ('"' + $page + '"')
    )
    try {
        $process = Start-Process -FilePath $Chrome -ArgumentList $flags -Wait -PassThru
        if ($process.ExitCode -ne 0 -or !(Test-Path -LiteralPath $temporary -PathType Leaf) -or
                (Get-Item -LiteralPath $temporary).Length -eq 0) {
            throw "Could not render $($item.id)"
        }
        Move-Item -LiteralPath $temporary -Destination $destination -Force
        Write-Output $destination
    } finally {
        Remove-Item -LiteralPath $temporary, $profile -Recurse -Force -ErrorAction SilentlyContinue
    }
}
