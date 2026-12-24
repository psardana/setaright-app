# Windows version of stage.sh: fills crates\setaright-app\llama\ with
# llama-server.exe, the DLLs next to it and llama.cpp's licence, from one of
# llama.cpp's Windows release archives (llama-b12110-bin-win-cpu-*.zip).
#   powershell -File tools\llama\stage.ps1 C:\llama-dl\llama-b12110-bin-win-cpu-arm64.zip
param([Parameter(Mandatory = $true)][string]$Archive)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path "$PSScriptRoot\..\..").Path
$dest = Join-Path $root 'crates\setaright-app\llama'
$work = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid())
Expand-Archive -Path $Archive -DestinationPath $work
$server = Get-ChildItem $work -Recurse -Filter llama-server.exe | Select-Object -First 1
if (-not $server) { throw "no llama-server.exe in $Archive" }
$src = $server.DirectoryName
Get-ChildItem $dest | Where-Object { $_.Name -ne 'README.txt' } | Remove-Item -Recurse -Force
# The server and every DLL it may load (Windows has no list of needed
# libraries that is easy to follow, and the archive's DLLs are all llama.cpp's).
Copy-Item "$src\llama-server.exe" $dest
Get-ChildItem $src -Filter *.dll | Copy-Item -Destination $dest
# The Windows archives carry only the OpenMP licence; llama.cpp's own
# LICENSE is taken from next to the archive (copied from another archive).
Get-ChildItem $src -Filter 'LICENSE-*' | Copy-Item -Destination $dest
$licence = Join-Path (Split-Path $Archive) 'LICENSE'
if (Test-Path $licence) { Copy-Item $licence (Join-Path $dest 'LICENSE-llama.cpp.txt') } else { Write-Warning "no llama.cpp LICENSE next to $Archive" }
Remove-Item $work -Recurse -Force
"staged $((Get-ChildItem $dest).Count) files from $(Split-Path $Archive -Leaf)"
