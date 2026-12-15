@echo off
chcp 65001 >nul
setlocal EnableExtensions DisableDelayedExpansion

set "gamename=Kopanito All-Stars Soccer"
set "author=ibaios"
set "email=ibaios@disroot.org"

set "steamfolder=Kopanito All-Stars Soccer"
set "steamsubdir="

set "tempfolder=%TEMP%\kopanito-eu-instalazioa"

set "l10n_file=https://ibaios.eus/itzulpenak/kopanito/kopanito-eu.zip"

:: EXEKUZIOA

echo.
call :print_ascii
echo.
setlocal EnableDelayedExpansion
echo(Itzultzailea: !author!
echo.
echo(!gamename! euskaraz - Instalatzen...
endlocal

set "store=steam"

call :get_game_path "%~1"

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
echo( █████   ████    ███████    ███████████    █████████   ██████   █████ █████ ███████████    ███████   
echo(░░███   ███░   ███░░░░░███ ░░███░░░░░███  ███░░░░░███ ░░██████ ░░███ ░░███ ░█░░░███░░░█  ███░░░░░███ 
echo( ░███  ███    ███     ░░███ ░███    ░███ ░███    ░███  ░███░███ ░███  ░███ ░   ░███  ░  ███     ░░███
echo( ░███████    ░███      ░███ ░██████████  ░███████████  ░███░░███░███  ░███     ░███    ░███      ░███
echo( ░███░░███   ░███      ░███ ░███░░░░░░   ░███░░░░░███  ░███ ░░██████  ░███     ░███    ░███      ░███
echo( ░███ ░░███  ░░███     ███  ░███         ░███    ░███  ░███  ░░█████  ░███     ░███    ░░███     ███ 
echo( █████ ░░████ ░░░███████░   █████        █████   █████ █████  ░░█████ █████    █████    ░░░███████░  
echo(░░░░░   ░░░░    ░░░░░░░    ░░░░░        ░░░░░   ░░░░░ ░░░░░    ░░░░░ ░░░░░    ░░░░░       ░░░░░░░    
echo(                                                                                                     
echo(===============================  A L L - S T A R S       S O C C E R  ===============================
echo(                                                                                                     
exit /b 0

:print_endascii
echo(                ...................                                             
echo(            ...............................                                     
echo(        ......................................                                  
echo(      ............................................                              
echo(     ................................................                           
echo(   ....................................................                         
echo(  .......................................................                       
echo(...........................................................                     
echo(.............................................................                   
echo(...............................................................                 
echo(................................................................                
echo(...............................         .........................               
echo(........................                     ......................             
echo(.....................                           ....................            
echo(...................                                ..................           
echo(.................                                    .................          
echo(................                                       ................         
echo(...............                        .,,,....  ..     ...............         
echo(..............                   'lxOO0KKKKOl:'. .;dOxl'  ..............        
echo(.............                .lkKNNWWloOK00x;.. .:odk0KKOdc,.............       
echo(.............              ,kXXXKKKXXXXXXXKKOxooKKKKKKK000Okxc'..........       
echo(.............            ,xKK0O0OO00KKKKKKKXXXKKKKKKKKK000OOkxl..........       
echo(.............           oOOO00OxO00KKKKKXXXXXXXXXNXXXXKKKKK0Ok'  ........       
echo(.............         ,0c'''.'cO00KKKKXXXXXNNNNWNNWNNNXXXXKKK0k   ........      
echo(.............        ,d;      '0KKKKXXXNNNNNNNWXxok0NWNNNXXKKK0.    ......      
echo(..............      .:.        oKKKXXXNNNNWWNO:     .ckNWNNNXKOl;   .....       
echo(..............      '.         .k0KXNNWWWWXd.           lXNXXXXKKOl  ....       
echo(...............     ,;       .oOKXXNNNNNNX'   ....       dWNNNNXXXKkc....       
echo(................   .::.     l0XXNNNNNWWWWWX'',,'....     0WNNNNNXXX0k...        
echo( ................   .';ll:'c0XXXNNNNNWWWWWWX'ldxdl:'    cWWWWNNNXXK0k...        
echo(  ................  .,:lk00kKXXNNNNNNWWWWWMMK.,lxkd;   ;NMWWWWNNXXK0d..         
echo(   ..................,:ldx0KKXXNNNNNNNWWWWWMWXOO0000KKXNWWWWWNNNXKKK,..         
echo(    .................':codkKXKXXNNNNNNNWWWWWWMMMWWMWWWWWWNWWWNNNKxXo..          
echo(     .................';coxOXNK0XXNNNNNNNWNWWWWWWWWWWWWWWWNX0ko:  o..           
echo(       .................;cox0X:.;cdxkOOOKXNWWWWWWWWWWWWWWWNx      ..            
echo(         ................':oko          .ONNWWWWWWWWWWWWWXo     ...             
echo(           ................'lxl.          dXNNWNNNNNNNX0o.    ...               
echo(              ................'cc:.        ;XXNNNNNNXXKx;.......                
echo(                ..................:clddcldk0000OOkkxdoc,......                  
echo(                    ...................',,;;;;,,'..........                     
echo(                       .................................                        
echo(                          ...........................                           
echo(                               ...................                              
echo(                                      . .......                                  
exit /b 0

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

:set_path_manually
setlocal EnableDelayedExpansion
set "message=Idatzi jokoaren karpeta non dagoen."
set "example=C:\..."
if "%store%"=="steam" set "message=Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
if "%store%"=="steam" set "example=C:\Program Files (x86)\Steam\steamapps\common\!steamfolder!"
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
if not defined gamepath if "%store%"=="steam" call :get_steam_path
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
