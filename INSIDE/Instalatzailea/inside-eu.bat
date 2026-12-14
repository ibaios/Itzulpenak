@echo off
chcp 65001 >nul
setlocal EnableExtensions DisableDelayedExpansion

set "gamename=INSIDE"
set "author=ibaios"
set "email=ibaios@disroot.org"

set "steamfolder=INSIDE"
set "steamsubdir=INSIDE_Data"
set "gogfolder=INSIDE"
set "gogsubdir=INSIDE_Data"
set "epicfolder=INSIDE"
set "epicsubdir=INSIDE_Data"

set "itzultool_version=0.5"
set "itzultool_filename=itzultool-runtime-%itzultool_version%-win-x64.exe"
set "tempfolder=%TEMP%\inside-eu-instalazioa"

set "file_count=1"
set "emip_file_0_es=https://ibaios.eus/itzulpenak/inside/inside-eu-es.emip"
set "emip_file_0_fr=https://ibaios.eus/itzulpenak/inside/inside-eu-fr.emip"

:: EXEKUZIOA

echo.
call :print_ascii
echo.
setlocal EnableDelayedExpansion
echo(Itzultzailea: !author!
echo.
echo(!gamename! euskaraz - Instalatzen...
endlocal

call :choose_overridden_lang "%~1"

call :choose_store "%~2"

call :get_game_path "%~3"

call :create_temp_folder
if errorlevel 1 goto handle_error

call :download_itzultool
if errorlevel 1 goto handle_error

call :download_emip
if errorlevel 1 goto handle_error

call :apply_emip
if errorlevel 1 goto handle_error

call :final_message

echo.
echo Sakatu edozein tekla irteteko...
pause >nul
exit /b 0

:: FUNTZIOAK

:print_ascii
echo(WWWWMMMMMWWWWMMMMMWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
echo(MMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWW
echo(0xOxMOOOkKkxkOXoNdxKOkWWWWMMMMMWWWWMMMMMWWWMMMMMMWWWMMMMMWWWWMMMMMWWWW
echo(0XWdNkkWkXkkOKO0KxxWKxWMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
echo(NKKKWMMMXKKNMMMXXKKWWMMMWXKKKKNMMMMMXKKXWMMWKKKKXXXNWMMMMMMXXKKKKKXXXW
echo(O   0WWW:  cMWW:  .WMMKc.      ,OWWMl  .XWWN.       .lXMMWN.         0
echo(k   0MMM:   dWMc  .WMW'  '0K0c  .XMMl  .NMMN.  :KK0l  .0MMW.  ;KKKKKKN
echo(k   KMMMc    OMc  .NWX   :WWWKOOONMWc  .WMMW.  cMMMN.  lWMM.  :WWMMMMM
echo(k   0MMM:    .Xc  .WMW:  .lOXWMMMMMMl  .NMMN.  lMMMN.  lMMW.  ;XXNNMMM
echo(O   0WWW:     ,,  .WMMNOl.   .ckNWWMl  .NWWN.  lWWWX.  oMWN.      ,WWW
echo(k   0MMM:  .d     .WMMMMMMXOo.  ,NMMc  .NMMN.  lMMMN.  lMMW.  ,OO0KMMM
echo(k   KMMMc  .Nd    .NWWMMMMWWWx   KMWc  .WMMW.  cMMMN.  lWMM.  :WWMMMMM
echo(O   0WWW:  'WW:   .WMW...cMMMx   0WMl  .NWWN.  lMWWK.  oMWW.  :MMMWWWW
echo(O   0WWW:  'MWN;  .WMMo  .ldo.  ,NWMl  .NWWN.  'cc;.  ,NMWN.         K
echo(0cccKMMMdcclWMMNlccWWMMKxlccccoOWMMWdcccWMMWcccccccox0WWMMWlcccccccccK
echo(WWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
echo(MMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWMMMMMWWWWMMMMMWWWWMMMMMWWWW
echo(MMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWW
echo(WWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
exit /b 0

:print_endascii
echo(......................................................................
echo(......................................................................
echo(......................................................................
echo(...............................                  .....................
echo(............................                         .................
echo(..........................                              ..............
echo(.........................                               ..............
echo(.........................                   ......       .............
echo(.........................                  ...........  ..............
echo(.........................        ...     .............................
echo(..........................      ......   .............................
echo(...........................      .....................................
echo(............................       ...................................
echo(.............................       ..................................
echo(..............................     ...................................
echo(................................cx....................................
echo(................................;x,...................................
echo(................................       ...............................
echo(.............................            .............................
echo(.........................'.               ............................
echo(........................'.                ............................
echo(......................'''                 ............................
echo(.....................'''.                 ............................
echo(.....................'.'                  ............................
echo(....................'...                  ............................
echo(...................'. ..                  ............................
echo(....................                      ............................
echo(................... ..                    ............................
echo(....................'                     ............................
echo(..................  ..                    ............................
echo(..................   .                    ............................
echo(..................                       .............................
echo(..................           ..          .............................
echo(..................      .......          ............................. 
exit /b 0

:choose_overridden_lang
set "locale="
if "%~1"=="es" set "locale=es"
if "%~1"=="fr" set "locale=fr"
if defined locale exit /b 0

:choose_overridden_lang_loop
echo Zein hizkuntza gainidatzi nahi duzu?
echo(    1: Gaztelania
echo(    2: Frantsesa
echo(    (idatzi 1 (Gaztelania) edo 2 (Frantsesa) eta sakatu SARTU tekla)
set "esfr="
set /p "esfr="
if "%esfr%"=="1" set "locale=es"
if "%esfr%"=="2" set "locale=fr"
if defined locale exit /b 0
echo.
echo(OKERREKO AUKERA. Idatzi 1 (Gaztelania) edo 2 (Frantsesa) eta sakatu SARTU tekla.
echo.
goto choose_overridden_lang_loop

:choose_store
set "store="
if /i "%~1"=="steam" set "store=steam"
if /i "%~1"=="gog" set "store=gog"
if /i "%~1"=="epic" set "store=epic"
if /i "%~1"=="beste" set "store=beste"
if defined store exit /b 0

:choose_store_loop
echo Zein dendatan erosi duzu jokoa?
echo(    1: Steam
echo(    2: GOG
echo(    3: Epic Games
echo(    4: Beste bat
echo(    (idatzi 1-4 eta sakatu SARTU tekla)
set "d="
set /p "d="
if "%d%"=="1" set "store=steam"
if "%d%"=="2" set "store=gog"
if "%d%"=="3" set "store=epic"
if "%d%"=="4" set "store=beste"
if defined store exit /b 0
echo.
echo(OKERREKO AUKERA. Idatzi 1-4 eta sakatu SARTU tekla.
echo.
goto choose_store_loop

:get_steam_path
echo STEAM dendako jokoaren instalazioa bilatzen...
set "steampath="
for /f "tokens=2,*" %%a in ('reg query "HKCU\Software\Valve\Steam" /v SteamPath 2^>nul') do set "steampath=%%b"
if not defined steampath set "steampath=%ProgramFiles(x86)%\Steam"
set "steampath=%steampath:/=\%"
set "steamconfigpath=%steampath%\steamapps\libraryfolders.vdf"
if not exist "%steamconfigpath%" set "steamconfigpath=%steampath%\config\libraryfolders.vdf"
if exist "%steamconfigpath%" goto get_steam_path_read
echo EZIN IZAN DA STEAM-EKO KONFIGURAZIO FITXATEGIA AURKITU.
exit /b 0

:get_steam_path_read
set "paths_count=0"
for /f "usebackq tokens=1,*" %%a in ("%steamconfigpath%") do if /i "%%~a"=="path" call :add_steam_path "%%~b"
if %paths_count%==0 exit /b 0
if %paths_count%==1 set "gamepath=%path_1%"
if %paths_count%==1 exit /b 0

:: Galdetu erabiltzaileari
echo Jokoarentzako karpeta posible bat baino gehiago aurkitu dira. Zein da jokoaren benetako karpeta?
set "i=1"
:get_steam_path_list
setlocal EnableDelayedExpansion
echo(%i%: !path_%i%!
endlocal
set /a i+=1
if %i% leq %paths_count% goto get_steam_path_list

:get_steam_path_choose
set "selpath="
set /p "selpath=Aukera: "
set "gamepath="
if defined selpath call set "gamepath=%%path_%selpath%%%"
if defined gamepath exit /b 0
echo Okerreko aukera.
goto get_steam_path_choose

:add_steam_path
set "base=%~1"
set "base=%base:\\=\%"
if not exist "%base%\steamapps\common\%steamfolder%\" exit /b 0
set /a paths_count+=1
set "path_%paths_count%=%base%\steamapps\common\%steamfolder%"
exit /b 0

:get_gog_path
echo GOG dendako jokoaren instalazioa bilatzen...
if not defined gogfolder exit /b 0
if not defined gamepath if exist "%ProgramFiles(x86)%\GOG Galaxy\Games\%gogfolder%\" set "gamepath=%ProgramFiles(x86)%\GOG Galaxy\Games\%gogfolder%"
if not defined gamepath if exist "C:\GOG Games\%gogfolder%\" set "gamepath=C:\GOG Games\%gogfolder%"
exit /b 0

:get_epic_path
echo EPIC GAMES dendako jokoaren instalazioa bilatzen...
if not defined epicfolder exit /b 0
if not defined gamepath if exist "%ProgramFiles%\Epic Games\%epicfolder%\" set "gamepath=%ProgramFiles%\Epic Games\%epicfolder%"
exit /b 0

:set_path_manually
setlocal EnableDelayedExpansion
set "message=Idatzi jokoaren datuen karpeta non dagoen."
set "example=C:\...\INSIDE_Data"
if "%store%"=="steam" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="steam" set "example=C:\Program Files (x86)\Steam\steamapps\common\!steamfolder!"
if "%store%"=="gog" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="gog" set "example=C:\Program Files (x86)\GOG Galaxy\Games\!gogfolder!"
if "%store%"=="epic" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="epic" set "example=C:\Program Files\Epic Games\!epicfolder!"
echo(!message!
echo((adb. !example!)
endlocal
:set_path_manually_loop
set "gamepath="
set /p "gamepath=Kokalekua: "
if not defined gamepath goto set_path_manually_retry
set "gamepath=%gamepath:"=%"
if exist "%gamepath%\" exit /b 0
:set_path_manually_retry
echo Sartutako kokalekua ez da existitzen. Saiatu berriz.
goto set_path_manually_loop

:get_game_path
set "gamepath=%~1"
set "subdir="
if "%store%"=="steam" set "subdir=%steamsubdir%"
if "%store%"=="gog" set "subdir=%gogsubdir%"
if "%store%"=="epic" set "subdir=%epicsubdir%"
if not defined gamepath if "%store%"=="steam" call :get_steam_path
if not defined gamepath if "%store%"=="gog" call :get_gog_path
if not defined gamepath if "%store%"=="epic" call :get_epic_path
if not defined gamepath call :set_path_manually
if "%gamepath:~-1%"=="\" set "gamepath=%gamepath:~0,-1%"

setlocal EnableDelayedExpansion
echo(Path: !gamepath!
endlocal
if defined subdir set "gamepath=%gamepath%\%subdir%"
exit /b 0

:create_temp_folder
if exist "%tempfolder%" rmdir /s /q "%tempfolder%"
mkdir "%tempfolder%" || exit /b 1
cd /d "%tempfolder%" || exit /b 1
exit /b 0

:handle_error
echo Huts egin du.
echo Instalazioko fitxategiak ezabatzen...
cd /d "%TEMP%"
if exist "%tempfolder%" rmdir /s /q "%tempfolder%"

:: Errorea
echo.
echo ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗
echo ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗
echo.
setlocal EnableDelayedExpansion
echo(Arazoren bat gertatu da '!gamename!' jokoaren euskaratzea instalatzean. Saiatu berriro edo idatzi !email! helbidera lagun zaitzadan.
endlocal
echo.
echo Sakatu edozein tekla irteteko...
pause >nul
exit /b 1

:download_itzultool
echo.
echo ItzulTool deskargatzen...

:: Deskargatu ItzulTool
curl -fL "https://github.com/ibaios/itzultool/releases/download/v%itzultool_version%/%itzultool_filename%" -o "%itzultool_filename%" || exit /b 1

echo Deskargatuta.
exit /b 0

:download_emip
echo.
echo EMIP itzulpen-fitxategiak deskargatzen...

set "i=0"
:download_emip_loop
if %i% geq %file_count% goto download_emip_end
call set "url=%%emip_file_%i%_%locale%%%"
curl -fL "%url%" -o "emip_%i%.emip" || exit /b 1
set /a i+=1
goto download_emip_loop
:download_emip_end

echo Deskargatuta.
exit /b 0

:apply_emip
echo.
echo Itzulpena aplikatzen. Honek luze jo dezake...

set "i=0"
:apply_emip_loop
if %i% geq %file_count% exit /b 0
".\%itzultool_filename%" applyemip "emip_%i%.emip" "%gamepath%" || exit /b 1
set /a i+=1
goto apply_emip_loop

:final_message
echo.
echo Instalazioko fitxategiak ezabatzen...
cd /d "%TEMP%"
rmdir /s /q "%tempfolder%"
echo Eginda.

echo.
call :print_endascii
echo.
echo ✔  Instalazioa behar bezala burutu da.
setlocal EnableDelayedExpansion
echo(   Orain, '!gamename!' euskaraz izango duzu.
endlocal
exit /b 0
