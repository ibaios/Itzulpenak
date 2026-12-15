@echo off
chcp 65001 >nul
setlocal EnableExtensions DisableDelayedExpansion

set "gamename=Owlboy"
set "author=ibaios"
set "email=ibaios@disroot.org"

set "steamfolder=Owlboy"
set "steamsubdir=Data"
set "gogfolder=Owlboy"
set "gogsubdir=Data"

set "tempfolder=%TEMP%\owlboy-eu-instalazioa"

set "l10n_file=https://ibaios.eus/itzulpenak/owlboy/owlboy-eu.zip"

:: EXEKUZIOA

echo.
call :print_ascii
echo.
setlocal EnableDelayedExpansion
echo(Itzultzailea: !author!
echo.
echo(!gamename! euskaraz - Instalatzen...
endlocal

call :choose_store "%~1"

call :get_game_path "%~2"

call :create_temp_folder
if errorlevel 1 goto handle_error

call :download_l10n
if errorlevel 1 goto handle_error

call :apply_l10n
if errorlevel 1 goto handle_error

call :final_message

echo.
echo Sakatu edozein tekla irteteko...
pause >nul
exit /b 0

:: FUNTZIOAK

:print_ascii
echo(
echo(    ...    .::    .   .::::::     :::::::.      ...  .-:.     ::-.
echo( .;;;;;;;. ';;,  ;;  ;;;' ;;;      ;;;'';;'  .;;;;;;;.';;.   ;;;;'
echo(,[[     \[[,'[[, [[, [['  [[[      [[[__[[\.,[[     \[[,'[[,[[['  
echo($$$,     $$$  Y$c$$$c$P   $$'      $$""""Y$$$$$,     $$$  c$$"    
echo("888,_ _,88P   "88"888   o88oo,.___88o,,od8P"888,_ _,88P,8P"`     
echo(  "YMMMMMP"     "M "M"   """"YUMMM""YUMMMP"   "YMMMMMP"mM"        
echo(                                                                  
exit /b 0

:print_endascii
echo(                                                                               
echo(              o;.                                      .:c                     
echo(              do:cc.                                .cc;x:                     
echo(              .k   ;oc.                          .co;   0.                     
echo(               O. xc..lo.                      .ol..cd ,d                      
echo(               'k ,KKo..ll.                  .oc..dKK' 0.                      
echo(                ll :XXKd..x;                co..dXXK; d;                       
echo(                 dc :KKXK: :d             .x; cKXXK; lc                        
echo(                  co '0XXXd .k.          ,x..xXXXO. dc                         
echo(                   'k. dXXXO..k.  ....  ,x .0XXXo .x.                          
echo(                     dc ,OXXO .kc:;,,;:lk .0XXO' lo                            
echo(                      ,d, c0Xk .,coddoc' .0X0; ,d'                             
echo(                        :d. cKxOkkkkkkkkkk0: 'd;                               
echo(                         oc ;Okkkkkkkkkkkkk' dl                                
echo(                        oc lOkkkkkkxxkkkkkkO; oc                               
echo(                       ;d cOkkkkx,... ,kkkkkO' k'                              
echo(                       O .Okkkkd .x;;x..xkkkkk .0                              
echo(                      cl lkkkkx .O.  .k. kOOO0c x,                             
echo(                      0. 0O00K' O.    .k ;XXXXO 'k                             
echo(                     .K .XXXX0 .k      O. KXXXX. 0                             
echo(                   .:l; :XXXXx cl      d, kXXXX, :l::.                         
echo(                 .oc..ckXXXXXd lc      o: xXXXXKk:..l0                         
echo(                cd .dKXXXXXXXx :o      x, OXXXXXXXKd.                          
echo(                .d; ;xKXXXXXX0 .O      0 .KXXXXXXKx,                           
echo(                  ;oc..;o0XXXX: d;    ;l lXXXXOl,..co;                         
echo(                    .:ll 'XXXX0. O'  'k .KXXXK. ol:.                           
echo(                       d; xXXXX0' cccc ,KXXXXl lc                              
echo(                        O..OXXXXKd;..,xXXXXXd ,k                               
echo(                        .k..kXXXXXXXXXXXXXXo 'O.                               
echo(                         .d; :0XXXXXXXXXXO, co                                 
echo(                           :d. ;d0KXXX0o, ,d,                                  
echo(                             :oc'......,ll,                                    
echo(                                ';::::;.                                       
echo(                                                                               
exit /b 0

:choose_store
set "store="
if /i "%~1"=="steam" set "store=steam"
if /i "%~1"=="gog" set "store=gog"
if /i "%~1"=="beste" set "store=beste"
if defined store exit /b 0

:choose_store_loop
echo Zein dendatan erosi duzu jokoa?
echo(    1: Steam
echo(    2: GOG
echo(    3: Beste bat
echo(    (idatzi 1-3 eta sakatu SARTU tekla)
set "d="
set /p "d="
if "%d%"=="1" set "store=steam"
if "%d%"=="2" set "store=gog"
if "%d%"=="3" set "store=beste"
if defined store exit /b 0
echo.
echo(OKERREKO AUKERA. Idatzi 1-3 eta sakatu SARTU tekla.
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

:set_path_manually
setlocal EnableDelayedExpansion
set "message=Idatzi jokoaren datuen karpeta non dagoen."
set "example=C:\...\Data"
if "%store%"=="steam" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="steam" set "example=C:\Program Files (x86)\Steam\steamapps\common\!steamfolder!"
if "%store%"=="gog" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="gog" set "example=C:\Program Files (x86)\GOG Galaxy\Games\!gogfolder!"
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
if not defined gamepath if "%store%"=="steam" call :get_steam_path
if not defined gamepath if "%store%"=="gog" call :get_gog_path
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

:download_l10n
echo.
echo Itzulpen-fitxategia deskargatzen...

call set "url=%%l10n_file%%"
curl -fL "%url%" -o "l10n.zip" || exit /b 1

echo Deskargatuta.
exit /b 0

:apply_l10n
echo.
echo Itzulpena deskonprimatzen...

tar -xf "l10n.zip" -C "%gamepath%" || exit /b 1
exit /b 0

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
