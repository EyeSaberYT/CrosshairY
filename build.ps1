# Builds the app and its installer.
#   .\build.ps1                 everything goes to .\dist
#   .\build.ps1 -Out C:\temp    use a short folder if your project path is very long
param([string]$Out = (Join-Path $PSScriptRoot 'dist'))
$ErrorActionPreference = 'Stop'

$iscc = @("$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe",
          "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
          "$env:ProgramFiles\Inno Setup 6\ISCC.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $iscc) { throw 'Inno Setup 6 is missing. Install it with: winget install JRSoftware.InnoSetup' }

New-Item -ItemType Directory -Force $Out | Out-Null
$Out = (Resolve-Path $Out).Path
$app = Join-Path $Out 'CrosshairY'
$version = ([xml](Get-Content -Raw "$PSScriptRoot\CrosshairY.csproj")).SelectSingleNode('//Version').InnerText

# Self-contained: people who install it do not need to install .NET.
dotnet publish "$PSScriptRoot\CrosshairY.csproj" -c Release -r win-x64 --self-contained true -o $app --nologo -v quiet
if ($LASTEXITCODE) { throw 'The app did not build.' }

& $iscc /Qp "/DVersion=$version" "/DAppDir=$app" "/O$Out" "$PSScriptRoot\installer\CrosshairY.iss"
if ($LASTEXITCODE) { throw 'The installer did not build.' }
Write-Host "Done: $Out\CrosshairY-Setup-$version.exe"
