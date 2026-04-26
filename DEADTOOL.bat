@echo off
chcp 65001 >nul
title By: DEADTOOL by: ITTM
color 3
mode con: cols=100 lines=44
	net session >nul 2>&1
	if %errorlevel% NEQ 0 (
	echo Restart the script and run it as admin
	pause
	exit /b
	)
call :menu
pause

:menu
echo ******************************* by: D3ADTE@M ****************************
echo # d8888b. d88888b  .d8b.  d8888b.      d888888b  .d88b.   .d88b.  db      
echo # 88  `8D 88'     d8' `8b 88  `8D      `~~88~~' .8P  Y8. .8P  Y8. 88      
echo # 88   88 88ooooo 88ooo88 88   88         88    88    88 88    88 88      
echo # 88   88 88~~~~~ 88~~~88 88   88         88    88    88 88    88 88      
echo # 88  .8D 88.     88   88 88  .8D         88    `8b  d8' `8b  d8' 88booo. 
echo # Y8888D' Y88888P YP   YP Y8888D'         YP     `Y88P'   `Y88P'  Y88888P 
echo ******************************* by: D3ADTE@M ****************************
echo.
echo.
echo.
echo	{1} Network                         {2} Other
echo.
echo	[1] Saved Wi-Fi Password            [6] Timestamps
echo	[2] Active connections (CMD)      
echo	[3] Local IP + all adapters (CMD)              
echo	[4] Scan the local network   
echo	[5] RDSploit             
echo.
echo.
echo.
set /p "choice=→ Number: "

if "%choice%"=="1" goto SavedWIFIPass
if "%choice%"=="2" goto connections
if "%choice%"=="3" goto myip
if "%choice%"=="4" goto trace
if "%choice%"=="5" goto RDSploit
if "%choice%"=="6" goto timestamp

:SavedWIFIPass
	cls
	for /f "skip=9 tokens=2 delims=:" %%a in ('netsh wlan show profiles') do (
		for /f "tokens=2 delims=:" %%b in ('netsh wlan show profile name^=%%a key^=clear ^| findstr Key') do echo    %%a  →  %%b
	)
	pause
	cls
	goto menu

:connections
	cls
	start cmd /k netstat -ano | find "ESTABLISHED"
	start cmd /k netstat -ano | find "LISTENING"
	pause
	cls
	goto menu

:myip
	cls
	start cmd /k ipconfig /all
	start cmd /k getmac | findstr /v "N/A" 
	pause
	cls
	goto menu

:trace
	cls
	set /p "target=Enter IP or website: "
	echo.
	tracert -d %target%
	pause
	cls
	goto menu

:RDSploit
	cls
	set /p rdhost="host: "
	set /p rduser="username: "
	set /p rdpass="password: "
	cmdkey /add:%rdhost% /user:%rduser% /pass:%rdpass% >nul
	start /wait mstsc /v:%rdhost%
	cmdkey /delete:%rdhost% >nul
	pause
	cls
	goto menu

:timestamp
	cls
	set /p "file=File path: "
	set /p "datetime=New date and time (DD-MM-YYYY HH:MM:SS): "
	powershell -Command "& { $f = Get-Item '%file%'; $d = [datetime]::ParseExact('%datetime%', 'dd-MM-yyyy HH:mm:ss', $null); $f.CreationTime = $d; $f.LastWriteTime = $d; $f.LastAccessTime = $d; Write-Host 'Changed to:' $d }"
	pause
	cls
	goto menu