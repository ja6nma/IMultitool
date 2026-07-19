@echo off
title DEADTOOL by: ITTM
chcp 65001 >nul
color 3
mode con: cols=100 lines=46

net session >nul 2>&1
if %errorlevel% NEQ 0 (
    echo Restart the script and run it as admin!
    pause
    exit /b
)

call :menu
pause

:menu
title By: DEADTOOL by: ITTM
cls
echo ******************************* by: D3ADTE@M ****************************
echo # d8888b. d8888b.  .d8b.  d8888b.      d888888b  .d88b.   .d88b.  db      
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
echo	[1] Saved Wi-Fi Password            [11] Timestamps
echo	[2] Active connections (CMD)        [12] Web Credentials
echo	[3] Local IP + all adapters (CMD)
echo	[4] Scan the local network
echo	[5] RDSploit
echo	[6] Flush DNS
echo	[7] PingSweep
echo	[8] Stealth Mode
echo	[9] Domain Intel
echo	[10] Web Lookup
echo.
echo.
echo.
set /p "choice=→ Number: "

if "%choice%"=="" goto menu
if "%choice%"=="1" goto SavedWIFIPass
if "%choice%"=="2" goto connections
if "%choice%"=="3" goto myip
if "%choice%"=="4" goto trace
if "%choice%"=="5" goto RDSploit
if "%choice%"=="6" goto flushdns
if "%choice%"=="7" goto pingsweep
if "%choice%"=="8" goto toggleping
if "%choice%"=="9" goto domainintel
if "%choice%"=="10" goto weblookup
if "%choice%"=="11" goto timestamp
if "%choice%"=="12" goto credman
goto menu

:: {1} Network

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
	if "%target%"=="" goto menu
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

:flushdns
	cls
	ipconfig /flushdns
	ipconfig /registerdns
	pause
	cls
	goto menu

:pingsweep
	cls
	echo Scanning local network (192.168.1.?)...
	for /L %%i in (1,1,255) do (
		title Scanning 192.168.1.%%i...
		ping -n 1 -w 100 192.168.1.%%i | find "TTL=" && echo 192.168.1.%%i is ONLINE
	)
	pause
	cls
	goto menu

:toggleping
	cls
	echo 1) Block Ping (Stealth Mode)
	echo 2) Allow Ping
	set /p "fw=Choose: "
	if "%fw%"=="1" netsh advfirewall firewall add rule name="Block Ping" dir=in action=block protocol=icmpv4
	if "%fw%"=="2" netsh advfirewall firewall delete rule name="Block Ping"
	pause
	cls
	goto menu

:domainintel
	cls
	set /p "domain=Enter domain: "
	if "%domain%"=="" goto menu
	echo.
	echo DNS A Records (IPs)
	powershell -Command "Resolve-DnsName %domain% -Type A -ErrorAction SilentlyContinue | Select-Object IPAddress, TTL | Format-Table -AutoSize"
	echo DNS MX Records (Mail)
	powershell -Command "Resolve-DnsName %domain% -Type MX -ErrorAction SilentlyContinue | Select-Object NameExchange, Preference | Format-Table -AutoSize"
	echo DNS TXT Records
	powershell -Command "Resolve-DnsName %domain% -Type TXT -ErrorAction SilentlyContinue | Select-Object Strings | Format-Table -AutoSize"
	pause
	cls
	goto menu

:weblookup
	cls
	set /p "webhost=Enter Website Domain or IP: "
	if "%webhost%"=="" goto menu
	echo.
	echo Checking host availability...
	echo.
	powershell -Command "Write-Host 'Port 80 (HTTP)  -> ' -NoNewline; if ((Test-NetConnection %webhost% -Port 80 -WarningAction SilentlyContinue).TcpTestSucceeded) { Write-Host 'ONLINE (OPEN)' -ForegroundColor Green } else { Write-Host 'OFFLINE (CLOSED)' -ForegroundColor Red }"
	powershell -Command "Write-Host 'Port 443 (HTTPS) -> ' -NoNewline; if ((Test-NetConnection %webhost% -Port 443 -WarningAction SilentlyContinue).TcpTestSucceeded) { Write-Host 'ONLINE (OPEN)' -ForegroundColor Green } else { Write-Host 'OFFLINE (CLOSED)' -ForegroundColor Red }"
	echo.
	echoResponse Stats
	ping -n 3 %webhost% | findstr "TTL="
	if %errorlevel% NEQ 0 echo Host is not responding to Ping
	pause
	cls
	goto menu

:: {2} Other

:timestamp
	cls
	set /p "file=File path: "
	set /p "datetime=New date and time (DD-MM-YYYY HH:MM:SS): "
	powershell -Command "& { $f = Get-Item '%file%'; $d = [datetime]::ParseExact('%datetime%', 'dd-MM-yyyy HH:mm:ss', $null); $f.CreationTime = $d; $f.LastWriteTime = $d; $f.LastAccessTime = $d; Write-Host 'Changed to:' $d }"
	pause
	cls
	goto menu
	
:credman
	cls
	start control keymgr.dll
	cls
	goto menu
