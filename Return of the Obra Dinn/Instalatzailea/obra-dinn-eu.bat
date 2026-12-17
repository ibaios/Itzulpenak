@echo off
chcp 65001 >nul
setlocal EnableExtensions DisableDelayedExpansion

set "gamename=Return of the Obra Dinn"
set "author=ibaios"
set "email=ibaios@disroot.org"

set "steamfolder=ObraDinn"
set "steamsubdir=ObraDinn_Data"
set "gogfolder=ObraDinn"
set "gogsubdir=ObraDinn_Data"

set "tempfolder=%TEMP%\return-of-the-obra-dinn-eu-instalazioa"

set "l10n_file_es=https://ibaios.eus/itzulpenak/obradinn/obra-dinn-eu-es.zip"
set "l10n_file_fr=https://ibaios.eus/itzulpenak/obradinn/obra-dinn-eu-fr.zip"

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
echo(     ,-                                                   
echo(     ^|  )     ^|                      ,-   ^|   ^|           
echo(     ^|-^<  ,-  ^|-      ;-  ;-    ,-   ^|    ^|-  ^|-  ,-      
echo(     ^|  \ ^|-' ^|   ^| ^| ^|   ^| ^|   ^| ^|  ^|-   ^|   ^| ^| ^|-'     
echo(     '  ' `-' `-' `-` '   ' '   `-'  ^|    `-' ' ' `-'     
echo(                                    -'                    
echo(                                                          
echo(     x~X88888Hx        uW8"                               
echo(   H8X 888888888h    `t888           u                    
echo(  8888:`*888888888:   8888         d88B :@8c        u     
echo(  88888:        `%%8   9888 z88N  ="8888f8888r    us888u   
echo(  `88888          ?^>  9888  888E   4888^>'88"   @88 "8888" 
echo(`  ?888%%           X  9888  888E   4888^> '    9888  9888  
echo(  ~*??             ^>  9888  888E   4888^>      9888  9888  
echo(  x88888h         ^<   9888  888E   d888L  +   9888  9888  
echo(:"""8888888x     x    8888  888"  ^^"8888*"    9888  9888  
echo(`    `*888888888"     `%%888*%%"       "Y"      "888*""888" 
echo(        ""***""          "`                    ^Y"   ^^Y'  
echo(                                                          
echo(                                                          
echo(                                                          
echo(                                                          
echo(     xH888888Hx         @88^>                              
echo(   H8888888888888:      %%8P      u     u       u     u    
echo(  888*"""?""*88888X            x@88k u@88c   x@88k u@88c  
echo(' f     d8x    ^^%%88k    @88u  ^^"8888""8888" ^^"8888""8888" 
echo( '^>    ^<88888X   '?8  ''888E`   8888  888R    8888  888R  
echo(  `:  :`888888^>    8^>   888E    8888  888R    8888  888R  
echo(         `"*88     X    888E    8888  888R    8888  888R  
echo(     xHHhx  "      !    888E    8888  888R    8888  888R  
echo(   X88888888hx    !     888^&   "*88*" 8888"  "*88*" 8888" 
echo(  !   "*888888888"      R888"    ""   'Y"      ""   'Y"   
echo(         ^^"***"`         ""                               
echo(                                                          
exit /b 0

:print_endascii
echo(                                               ,,,,,                            
echo(                                          ,,,,'''''',,,,                        
echo(                                         ;,    ,,,,     :                       
echo(                                        c'  ,coo;;;:c,   :'                     
echo(                                        l  c:;l     '::, :'                     
echo(                                       :'  ,;,,,,,,,,c:, :'                     
echo(                                    ';:o,'   c,,,,, ';'  c                      
echo(                             ,cddkkKKKKKKK0kkxkoccc     c                       
echo(                         ,:dd0KXNXcdWWWWWWWWd,XWXKK0dddl                        
echo(                      ';cOKNWWWWWWk,NNKKKXWN:xWWWWWWWX0KOc'                     
echo(                    ,;;x0cdWWWWW0kxlclcllllc:oxONWWWNkcXK0Xk,                   
echo(                  ,;cxKWW0l:K0dlcolcccc::::loxollok0;d0WWWKKNc                  
echo(                 ;,:0WNXWWNxcooc;             ,;oolcxNWWWWWW0XO'                
echo(                ;;;kKXWWWKccol;     ;oxX0xdl,    'dlll0WWWWWWONN;               
echo(               c';ocookKOocc:      lXWWWWWWWWO'    lcll0X00oxWxWX               
echo(               c'lkoxkxK:lll      ,ldd0NWWWWWKl     lllcKOkOKWXOWl              
echo(              : ,okOOOKx:ll:      O0c;:ok;'cO,      oolcKWWWWWWxWN              
echo(              c coddk0Kk:oc;      ;o0K:'K0odx       ocolKWWWWWWkWW'             
echo(              c :llxdOx0;lcl'     cl'':;l:c;       ,ooo,NKNWWWWxWW'             
echo(              c cc:c;:oOlcolc:     dKOddd:        :llll0WdlclkWxWW'             
echo(              ,, ococdxOOd;lccc'     ;;,        ;lollc0WWWWWWWONWO              
echo(               c ,lcoldx0xOlcdcoc,'          ''dclclxNWWWWWWWK0WX;              
echo(               ;l ,oc:oxkdkKkd:olollc:,::;:dlllccoxX00NWWWWWX0WKl               
echo(                cd ,o:l:'':k0K0Oklllcclllll:codO0WWWKc:kNWW0XWXo                
echo(                 :d  :l:coxdx00KKWXXKK0Ok0KK0WWWWWWWWW0oXKKWNkx                 
echo(                  :d:  ;lcoxxkk000'oXWWWWWWN';NWWWWWWWXKKWKx:c'                 
echo(                   ,ccc,   ;coOx0; 0XXWNNWWWd,xWWWNXKKXXK0d,,,                  
echo(                    ',';c;'   ,:looO0K0XNNNWKO000K0Kdcolc,,,                    
echo(                      'l;cdolc,   ,''''c,cc:c,;,,;ccl:' ,;                      
echo(                       c   ',:ldccccccc;,,;ccccccc,  ,,,                        
echo(                       ;,,,,    ,,,;:::cclcl     ',,'                           
echo(                            ,,,,,,,,       o,,,,,                               
echo(                                    ,,,,,,:,                                    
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
set "example=C:\...\ObraDinn_Data"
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

call set "url=%%l10n_file_%locale%%%"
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
