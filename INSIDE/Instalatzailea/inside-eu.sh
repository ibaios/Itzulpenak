#!/usr/bin/env bash

gamename="INSIDE"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="INSIDE"
steamsubdir="INSIDE_Data"
gogfolder="INSIDE"
gogsubdir="INSIDE_Data"
epicfolder="INSIDE"
epicsubdir="INSIDE_Data"

itzultool_version=0.5
tempfolder=inside-eu-instalazioa

file_count=1
emip_file_0_es="https://ibaios.eus/itzulpenak/inside/inside-eu-es.emip"
emip_file_0_fr="https://ibaios.eus/itzulpenak/inside/inside-eu-fr.emip"

ascii=$(cat <<'END'
WWWWMMMMMWWWWMMMMMWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
MMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWW
0xOxMOOOkKkxkOXoNdxKOkWWWWMMMMMWWWWMMMMMWWWMMMMMMWWWMMMMMWWWWMMMMMWWWW
0XWdNkkWkXkkOKO0KxxWKxWMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
NKKKWMMMXKKNMMMXXKKWWMMMWXKKKKNMMMMMXKKXWMMWKKKKXXXNWMMMMMMXXKKKKKXXXW
O   0WWW:  cMWW:  .WMMKc.      ,OWWMl  .XWWN.       .lXMMWN.         0
k   0MMM:   dWMc  .WMW'  '0K0c  .XMMl  .NMMN.  :KK0l  .0MMW.  ;KKKKKKN
k   KMMMc    OMc  .NWX   :WWWKOOONMWc  .WMMW.  cMMMN.  lWMM.  :WWMMMMM
k   0MMM:    .Xc  .WMW:  .lOXWMMMMMMl  .NMMN.  lMMMN.  lMMW.  ;XXNNMMM
O   0WWW:     ,,  .WMMNOl.   .ckNWWMl  .NWWN.  lWWWX.  oMWN.      ,WWW
k   0MMM:  .d     .WMMMMMMXOo.  ,NMMc  .NMMN.  lMMMN.  lMMW.  ,OO0KMMM
k   KMMMc  .Nd    .NWWMMMMWWWx   KMWc  .WMMW.  cMMMN.  lWMM.  :WWMMMMM
O   0WWW:  'WW:   .WMW...cMMMx   0WMl  .NWWN.  lMWWK.  oMWW.  :MMMWWWW
O   0WWW:  'MWN;  .WMMo  .ldo.  ,NWMl  .NWWN.  'cc;.  ,NMWN.         K
0cccKMMMdcclWMMNlccWWMMKxlccccoOWMMWdcccWMMWcccccccox0WWMMWlcccccccccK
WWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
MMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWMMMMMWWWWMMMMMWWWWMMMMMWWWW
MMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWWMMMMWWWWMMMMMWWWWMMMMMWWWW
WWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMMWWWWMMMMWWWWMMMMM
END
)

endascii=$(cat <<'END'
......................................................................
......................................................................
......................................................................
...............................                  .....................
............................                         .................
..........................                              ..............
.........................                               ..............
.........................                   ......       .............
.........................                  ...........  ..............
.........................        ...     .............................
..........................      ......   .............................
...........................      .....................................
............................       ...................................
.............................       ..................................
..............................     ...................................
................................cx....................................
................................;x,...................................
................................       ...............................
.............................            .............................
.........................'.               ............................
........................'.                ............................
......................'''                 ............................
.....................'''.                 ............................
.....................'.'                  ............................
....................'...                  ............................
...................'. ..                  ............................
....................                      ............................
................... ..                    ............................
....................'                     ............................
..................  ..                    ............................
..................   .                    ............................
..................                       .............................
..................           ..          .............................
..................      .......          ............................. 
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
    if [[ "$1" == "steam" || "$1" == "gog" || "$1" == "epic" || "$1" == "beste" ]]; then
        store="$1"
    else
        while true; do
            read -p "Zein dendatan erosi duzu jokoa?
            1: Steam
            2: GOG
            3: Epic Games
            4: Beste bat
            (idatzi 1-4 eta sakatu SARTU tekla)
            " d
            case $d in
                1 ) store=steam; break;;
                2 ) store=gog; break;;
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

get_gog_path() {
    echo "GOG dendako jokoaren instalazioa bilatzen..."
    if [[ -z "$gogfolder" ]]; then
        return
    fi
    for optpath in "$HOME/Games/Heroic/$gogfolder" "$HOME/GOG Games/$gogfolder"; do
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
        gog) example="/home/erabiltzailea/Games/Heroic/$gogfolder" ;;
        epic) example="/home/erabiltzailea/Games/Heroic/$epicfolder" ;;
        *)
            message="Idatzi jokoaren datuen karpeta non dagoen."
            example=/home/erabiltzailea/.../"INSIDE_Data"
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
        gog) subdir="$gogsubdir" ;;
        epic) subdir="$epicsubdir" ;;
    esac

    if [[ -z "$path" ]]; then
        case $store in
            steam) get_steam_path ;;
            gog) get_gog_path ;;
            epic) get_epic_path ;;
        esac
        if [[ -z "$path" ]]; then
            set_path_manually
        fi
    fi

    # GOGeko Linuxerako jokoek "game" karpetan dituzte fitxategiak
    if [[ "$store" == "gog" && -f "$path/start.sh" && -d "$path/game" ]]; then
        path="$path/game"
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

download_itzultool() {
    echo ""
    echo "ItzulTool deskargatzen..."

    # Sistemaren arkitekturarako ItzulTool bertsioa
    case "$(uname -m)" in
        x86_64|amd64) itzultool_arch=linux-x64 ;;
        aarch64|arm64) itzultool_arch=linux-arm64 ;;
        *)
            echo "Sistemaren arkitektura ($(uname -m)) ez da onartzen."
            ok=0
            ;;
    esac

    handle_error

    itzultool_filename=itzultool-runtime-"$itzultool_version"-"$itzultool_arch"

    # Deskargatu ItzulTool
    wget https://github.com/ibaios/itzultool/releases/download/v"$itzultool_version"/"$itzultool_filename" || ok=0

    handle_error

    chmod +x ./"$itzultool_filename" || ok=0

    handle_error

    echo "Deskargatuta."
}

download_emip() {
    echo ""
    echo "EMIP itzulpen-fitxategiak deskargatzen..."

    for (( i=0; i<file_count; i++ )); do
        varname="emip_file_${i}_${locale}"
        wget "${!varname}" -O emip_"$i".emip || ok=0

        handle_error
    done

    echo "Deskargatuta."
}

apply_emip() {
    echo ""
    echo "Itzulpena aplikatzen. Honek luze jo dezake..."

    for (( i=0; i<file_count; i++ )); do
        ./"$itzultool_filename" applyemip emip_"$i".emip "$path" || ok=0

        handle_error
    done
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

download_itzultool

download_emip

apply_emip

final_message

exit 0