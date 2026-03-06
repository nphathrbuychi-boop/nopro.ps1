Clear-Host
$host.UI.RawUI.WindowTitle = "NOPRO LOADER"

$pid = Read-Host "Enter PID"

$process = Get-Process -Id $pid -ErrorAction SilentlyContinue

if ($process) {

    Write-Host "Success"

    Start-Process cmd -ArgumentList '/k cmd /v:on /c "title CMD NOPRO && color 0a && echo CMD : NOPRO && echo GAME : RUNNING && echo KEY : - && echo. && set /p key=Enter Key: && if /I !key!==dev (cls && echo ╔══════════════════╗ && echo ║    NOPRO MENU    ║ && echo ╠══════════════════╣ && echo ║ [1] GHOSTX       ║ && echo ║ [2] CR           ║ && echo ╚══════════════════╝ && set /p sel=SELECT ^> && if !sel!==1 (cls && echo [ NOPRO ] && echo Checking Game... && timeout /t 1 >nul && echo Connecting... && timeout /t 1 >nul && echo Injecting GHOSTX... && timeout /t 1 >nul && echo Done. && pause) else if !sel!==2 (cls && echo [ NOPRO ] && echo Checking Game... && timeout /t 1 >nul && echo Connecting... && timeout /t 1 >nul && echo Injecting CR... && timeout /t 1 >nul && echo Done. && pause) else (echo Invalid Option && pause)) else (echo Invalid Key && pause)"'

}
else {

    Write-Host "PID not found"

}
