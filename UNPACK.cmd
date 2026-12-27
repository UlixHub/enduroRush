@echo off
setlocal
pushd "%~dp0" || exit /b 1
if exist "EnduroRush-Windows" goto exists
if exist "EnduroRush-Duo.zip" goto verify
for %%F in (EnduroRush-Duo.zip.001 EnduroRush-Duo.zip.002 EnduroRush-Duo.zip.003 EnduroRush-Duo.zip.004 EnduroRush-Duo.zip.005 EnduroRush-Duo.zip.006 EnduroRush-Duo.zip.007 EnduroRush-Duo.zip.008) do if not exist "%%F" goto failed
echo Joining Enduro Rush for Windows...
copy /b EnduroRush-Duo.zip.001+EnduroRush-Duo.zip.002+EnduroRush-Duo.zip.003+EnduroRush-Duo.zip.004+EnduroRush-Duo.zip.005+EnduroRush-Duo.zip.006+EnduroRush-Duo.zip.007+EnduroRush-Duo.zip.008 EnduroRush-Duo.zip >nul
if errorlevel 1 goto failed
:verify
echo Checking SHA256 and extracting...
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; if ([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash([IO.File]::ReadAllBytes('EnduroRush-Duo.zip'))).Replace('-','') -ne 'EA6470431084555356329F1D8ED48F514786A140A01193EB71DEAEDB7375C4A5') {throw 'Checksum mismatch'}; [void][Reflection.Assembly]::LoadWithPartialName('System.IO.Compression.FileSystem'); [IO.Compression.ZipFile]::ExtractToDirectory('EnduroRush-Duo.zip', '.')"
if errorlevel 1 goto failed
if not exist "EnduroRush-Windows\Enduro Rush.exe" goto failed
echo OK. Open EnduroRush-Windows and run Enduro Rush.exe
popd
pause
exit /b 0
:exists
echo EnduroRush-Windows already exists. No files replaced.
goto stop
:failed
echo Could not unpack. Extract the entire GitHub ZIP into a new folder and try again.
:stop
popd
pause
exit /b 1
