# Builds VD Shaders and its Setup into dist. Needs Visual Studio 2022 Build Tools with C++ and CMake.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$cmake = (Get-Command cmake -ErrorAction SilentlyContinue).Source
if (-not $cmake) { $cmake = 'C:\Program Files\CMake\bin\cmake.exe' }
$csc = "$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe"

& $cmake -S $root -B "$root\build" -G 'Visual Studio 17 2022' -A x64
if ($LASTEXITCODE) { throw 'CMake could not configure the build.' }
& $cmake --build "$root\build" --config Release --parallel --target Unishade
if ($LASTEXITCODE) { throw 'The build failed.' }

$stage = "$root\build\stage"
$dist = "$root\dist"
if (Test-Path $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
New-Item -ItemType Directory -Force $stage, $dist | Out-Null
Copy-Item "$root\package\*" $stage -Recurse
Copy-Item "$root\build\Release\VD Shaders.exe", "$root\LICENSE", "$root\LICENSE-Unishade.txt", "$root\CREDITS.txt" $stage

$common = '/nologo', '/target:winexe', '/optimize', "/win32icon:$root\assets\Unishade.ico", '/r:System.IO.Compression.dll', '/r:System.IO.Compression.FileSystem.dll', '/r:System.Windows.Forms.dll', '/r:System.Drawing.dll'
& $csc $common "/out:$stage\Uninstall.exe" "$root\setup\Setup.cs"
if ($LASTEXITCODE) { throw 'Uninstall.exe did not compile.' }

$zip = "$root\build\payload.zip"
if (Test-Path $zip) { Remove-Item -LiteralPath $zip }
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::CreateFromDirectory($stage, $zip)
& $csc $common "/resource:$zip,payload.zip" "/out:$dist\VD-Shaders-Setup.exe" "$root\setup\Setup.cs"
if ($LASTEXITCODE) { throw 'Setup did not compile.' }
Get-Item "$dist\VD-Shaders-Setup.exe" | Select-Object Name, Length
