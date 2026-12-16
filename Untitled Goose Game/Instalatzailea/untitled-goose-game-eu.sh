#!/usr/bin/env bash

gamename="Untitled Goose Game"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="Untitled Goose Game"
steamsubdir="Untitled_Data"
itchiofolder="Untitled Goose Game"
itchiosubdir="Untitled_Data"
epicfolder="Untitled Goose Game"
epicsubdir="Untitled_Data"

tempfolder=untitled-goose-game-eu-instalazioa

l10n_file_es="https://ibaios.eus/itzulpenak/untitledgoosegame/untitled-goose-game-eu-es.zip"
l10n_file_fr="https://ibaios.eus/itzulpenak/untitledgoosegame/untitled-goose-game-eu-fr.zip"

ascii=$(cat <<'END'
                                          
o    o         o   o   o  8             8 
8    8         8       8  8             8 
8    8 odYo.  o8P o8  o8P 8 .oPYo. .oPYo8 
8    8 8' `8   8   8   8  8 8oooo8 8    8 
8    8 8   8   8   8   8  8 8.     8    8 
`YooP' 8   8   8   8   8  8 `Yooo' `YooP' 
:.....:..::..::..::..::..:..:.....::.....:
::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::
                                                                  
.oPYo.                               .oPYo.                       
8    8                               8    8                       
8      .oPYo. .oPYo. .oPYo. .oPYo.   8      .oPYo. ooYoYo. .oPYo. 
8   oo 8    8 8    8 Yb..   8oooo8   8   oo .oooo8 8' 8  8 8oooo8 
8    8 8    8 8    8   'Yb. 8.       8    8 8    8 8  8  8 8.     
`YooP8 `YooP' `YooP' `YooP' `Yooo'   `YooP8 `YooP8 8  8  8 `Yooo' 
:....8 :.....::.....::.....::.....::::....8 :.....:..:..:..:.....:
:::::8 :::::::::::::::::::::::::::::::::::8 ::::::::::::::::::::::
:::::..:::::::::::::::::::::::::::::::::::..::::::::::::::::::::::
END
)

endascii=$(cat <<'END'
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::::::::::::;;:::::::::::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::::::::,''''''',;:::::::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::::::;''''''''''',::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::,'''''''''''''';::::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::::,'''''',kl''''''';:::::::::::::::::::::::::::::::
:::::::::::::::::::::::::::::;''''''';KMWx''''''',::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::;'''''''lNMMMM0;'''''',:::::::::::::::::::::::::::::
:::::::::::::::::::::::::::,'''''''dWMMMMMMN:''''''';:::::::::::::::::::::::::::
::::::::::::::::::::::::::,'''''''xWMMMMMMMMNc''''''';::::::::::::::::::::::::::
:::::::::::::::::::::::::''''''';KMMMMMMMMMMMWd''''''',:::::::::::::::::::::::::
:::::::::::::::::::::::;''''''':NMMMMMMMMNNMMMMO,'''''',::::::::::::::::::::::::
::::::::::::::::::::::,'''''''lWMMMMMMMd.  .:dKWK;''''''':::::::::::::::::::::::
:::::::::::::::::::::,'''''''xMMMMMMMMx ..:oxxOMMNc''''''';:::::::::::::::::::::
::::::::::::::::::::''''''',0MMMMMMMMMk  xMMMMMMMMWd''''''';::::::::::::::::::::
::::::::::::::::::;''''''';XMMMMMMMMMMMx..;OMMMMMMMMk''''''',:::::::::::::::::::
:::::::::::::::::;'''''''lNMMMMMMMMMMWNKd...;NMMMMMMM0;'''''''::::::::::::::::::
::::::::::::::::,'''''''xWMNodkOOdc;...  ....'WMMMMMMMNc''''''';::::::::::::::::
:::::::::::::::''''''''OMMMWl... ........... 'WMMMMMMMMWl''''''',:::::::::::::::
:::::::::::::;''''''';KMMMMMMX:............ ;NMMMMMMMMMMWx''''''',::::::::::::::
::::::::::::;'''''''cNMMMMMMMMM0..........:OMMMMMMMMMMMMMMO,'''''',:::::::::::::
:::::::::::,'''''''dWMMMMMMMMMMMK. .',''kWMMMMMMMMMMMMMMMMMX:''''''';:::::::::::
::::::::::,'''''''OMMMMMMMMMMMMMMWdoMMO;KNWMMMMMMMMMMMMMMMMMWo''''''';::::::::::
::::::::;''''''';0MMMMMMMMMMMMMMMMN'looddolXMMMMMMMMMMMMMMMMMWd''''''',:::::::::
:::::::;'''''''cNMMMMMMMMMMMMMMMMMMXoOOWMMMMMMMMMMMMMMMMMMMMMMMO,'''''',::::::::
:::::::,'''''';kOOOOOOOOOOOOOOOOOOOOkOOOOOOOOOOOOOOOOOOOOOOOOOOOd'''''''::::::::
:::::::;''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''',::::::::
::::::::;''''''''''''''''''''''''''''''''''''''''''''''''''''''''''''',:::::::::
::::::::::;,,'''''''''''''''''''''''''''''''''''''''''''''''''''''',;:::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
END
)

# FUNTZIOAK

choose_overridden_lang() {
    if [[ "$1" == "es" || "$1" == "fr" ]]; then
        locale="$1"
    else
        while true; do
            read -p "Zein hizkuntza gainidatzi nahi duzu?
            1: Gaztelania
            2: Frantsesa
            (idatzi 1 (Gaztelania) edo 2 (Frantsesa) eta sakatu SARTU tekla)
            " esfr
            case $esfr in
                1 ) locale='es'; break;;
                2 ) locale='fr'; break;;
                * ) echo "
                OKERREKO AUKERA. Idatzi 1 (Gaztelania) edo 2 (Frantsesa) eta sakatu SARTU tekla.
                ";;
            esac
        done
    fi
}

choose_store() {
    if [[ "$1" == "steam" || "$1" == "itchio" || "$1" == "epic" || "$1" == "beste" ]]; then
        store="$1"
    else
        while true; do
            read -p "Zein dendatan erosi duzu jokoa?
            1: Steam
            2: itch.io
            3: Epic Games
            4: Beste bat
            (idatzi 1-4 eta sakatu SARTU tekla)
            " d
            case $d in
                1 ) store=steam; break;;
                2 ) store=itchio; break;;
                3 ) store=epic; break;;
                4 ) store=beste; break;;
                * ) echo "
                OKERREKO AUKERA. Idatzi 1-4 eta sakatu SARTU tekla.
                ";;
            esac
        done
    fi
}

get_steam_path() {
    echo "STEAM dendako jokoaren instalazioa bilatzen..."
    steamconfigpath=~/.steam/steam/config/libraryfolders.vdf
    if [[ ! -f "$steamconfigpath" ]]; then
        steamconfigpath=~/.var/app/com.valvesoftware.Steam/.local/share/Steam/config/libraryfolders.vdf
        if [[ ! -f "$steamconfigpath" ]]; then
            steamconfigpath=""
            echo "EZIN IZAN DA STEAM-EKO KONFIGURAZIO FITXATEGIA AURKITU."
        fi
    fi

    if [[ ! -z "$steamconfigpath" ]]; then
        while read -r line; do
            if [[ $line == \"path\"* ]]; then
                base=$(echo "$line" | cut -d '"' -f 4)
                optpath="$base/steamapps/common/$steamfolder"
                if [[ -d "$optpath" ]]; then
                    paths+=("$optpath")
                    #echo "Konfigurazioan $optpath aurkitu da..."
                fi
            fi
        done < "$steamconfigpath"

        if [[ ${#paths[@]} > 0 ]]; then
            if [[ ${#paths[@]} == 1 ]]; then
                path=${paths[0]}
            else
                # Galdetu erabiltzaileari
                echo "Jokoarentzako karpeta posible bat baino gehiago aurkitu dira. Zein da jokoaren benetako karpeta?"
                select selpath in "${paths[@]}"; do
                    if [[ -z "$selpath" ]]; then
                        printf 'Okerreko aukera.\n' "$selpath" >&2
                    else
                        path="$selpath"
                        break
                    fi
                done
            fi
        fi
    fi
}

get_itchio_path() {
    echo "ITCH.IO dendako jokoaren instalazioa bilatzen..."
    if [[ -z "$itchiofolder" ]]; then
        return
    fi
    for optpath in "$HOME/.config/itch/apps/$itchiofolder" "$HOME/.var/app/io.itch.itch/config/itch/apps/$itchiofolder"; do
        if [[ -d "$optpath" ]]; then
            path="$optpath"
            return
        fi
    done
}

get_epic_path() {
    echo "EPIC GAMES dendako jokoaren instalazioa bilatzen..."
    if [[ -z "$epicfolder" ]]; then
        return
    fi
    for optpath in "$HOME/Games/Heroic/$epicfolder"; do
        if [[ -d "$optpath" ]]; then
            path="$optpath"
            return
        fi
    done
}

set_path_manually() {
    message="Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
    case $store in
        steam) example="/home/erabiltzailea/.steam/steam/steamapps/common/$steamfolder" ;;
        itchio) example="/home/erabiltzailea/.config/itch/apps/$itchiofolder" ;;
        epic) example="/home/erabiltzailea/Games/Heroic/$epicfolder" ;;
        *)
            message="Idatzi jokoaren datuen karpeta non dagoen."
            example=/home/erabiltzailea/.../"Untitled_Data"
            ;;
    esac
    read -p "$message
    (adb. $example)
    Kokalekua: " path
    while [[ ! -d "$path" ]]; do
        read -p "Sartutako kokalekua ez da existitzen. Saiatu berriz.
        (adb. $example)
        Kokalekua: " path
    done
}

get_game_path() {
    path="$1"
    paths=()
    subdir=""

    case $store in
        steam) subdir="$steamsubdir" ;;
        itchio) subdir="$itchiosubdir" ;;
        epic) subdir="$epicsubdir" ;;
    esac

    if [[ -z "$path" ]]; then
        case $store in
            steam) get_steam_path ;;
            itchio) get_itchio_path ;;
            epic) get_epic_path ;;
        esac
        if [[ -z "$path" ]]; then
            set_path_manually
        fi
    fi

    echo "Path: $path"
    if [[ -n "$subdir" ]]; then
        path="$path/$subdir"
    fi
}

create_temp_folder() {
    mkdir $tempfolder
    cd $tempfolder
}

handle_error() {
    if [[ $ok == 0 ]]; then
        echo "Huts egin du."
        echo "Instalazioko fitxategiak ezabatzen..."
        cd ..
        rm -R $tempfolder/

        # Errorea
        echo ""
        echo "✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗"
        echo "✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗ ✗"
        echo ""
        echo "Arazoren bat gertatu da '$gamename' jokoaren euskaratzea instalatzean. Saiatu berriro edo idatzi $email helbidera lagun zaitzadan."

        exit 1
    fi
}

download_l10n() {
    echo ""
    echo "Itzulpen-fitxategia deskargatzen..."

    varname="l10n_file_${locale}"
    wget "${!varname}" -O l10n.zip || ok=0

    handle_error

    echo "Deskargatuta."
}

apply_l10n() {
    echo ""
    echo "Itzulpena deskonprimatzen..."

    python3 -m zipfile -e l10n.zip "$path" || ok=0

    handle_error
}

final_message() {
    echo ""
    echo "Instalazioko fitxategiak ezabatzen..."
    cd ..
    rm -R $tempfolder/
    echo "Eginda."

    echo ""
    echo "$endascii"
    echo ""
    echo "✔  Instalazioa behar bezala burutu da."
    echo "   Orain, '$gamename' euskaraz izango duzu."
}

# EXEKUZIOA

echo ""
echo "$ascii"
echo ""
echo "Itzultzailea: $author"
echo ""
echo "$gamename euskaraz - Instalatzen..."

ok=1

choose_overridden_lang "${1:-}"

choose_store "${2:-}"

get_game_path "${3:-}"

create_temp_folder

download_l10n

apply_l10n

final_message

exit 0