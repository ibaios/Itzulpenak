#!/usr/bin/env bash

gamename="Webbed"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="Webbed"
steamsubdir=""
gogfolder="Webbed"
gogsubdir=""

tempfolder=webbed-eu-instalazioa

l10n_file="https://ibaios.eus/itzulpenak/webbed/webbed-eu.zip"

ascii=$(cat <<'END'
                                                                   
dP   dP   dP  88888888b  888888ba   888888ba   88888888b 888888ba  
88   88   88  88         88    `8b  88    `8b  88        88    `8b 
88  .8P  .8P a88aaaa    a88aaaa8P' a88aaaa8P' a88aaaa    88     88 
88  d8'  d8'  88         88   `8b.  88   `8b.  88        88     88 
88.d8P8.d8P   88         88    .88  88    .88  88        88    .8P 
8888' Y88'    88888888P  88888888P  88888888P  88888888P 8888888P  
                                                                   
END
)

endascii=$(cat <<'END'
                                                                                
               .  ..':.....                                                     
            ,:xxkKXNXXKkolx0K0dk;;                                              
         .xKXXOdlloxkO0Okxocd0kxoclc,'..                                        
      .lOO00KK000Odlllcodxkl:xxxdlllok0KXXXXKdOXOl,'                       ';.  
     ldcc:loxOOOkkkkxxxo::cc:odxxkkkk0KKKK000koccldcdd.              .cdKNXXK0O.
    ,oxoc:::::clodddxdddolox0KKKOxcc:,;xk:cxOOkc.;xc.';;       :;lx0KK0OOOkOkOOo
  .;;KOkxdc:::;;:::cllllclololloodol...';...lOd.   .  .'.   ,d00:;:xolccc::;;,,.
  clOxolc:;;;;;::::;:c;'.,::,.,,..oo .      .xl      ..'. oOxl;,'..''.....      
 dckol:;;;:cllc::::;:l:,cl,;' . . co'.. ... .ld. ..... :;dc;'..                 
.XKo:;;;:loool:;;;c:coddoo;.,..  .loc...... .co;.  .  'c:lodxlo.;'.             
OXkl;;,;loooc;;,:ll::lllll:.',''.:ol;;'.. ..;llc;'....,ooKXXXXXd:cldoc;'.       
0Xd;;,,loolc;,',cc:'.'..';,;;...'':;lxK00l,'''...... ..'lk0KKKKXc',;dkKXKdl     
KOc,,';ccc;,'',;;;,..,;';:ckKKxc,.';kKXXXXXd..'..,,. ....,lx0KKK0;'.,:ldk0KX,   
Xx;'',;;;;''..,,'';,:kko,.:okOOOxo;,;okKKKKKO:. .'. ....   :ldxddo    .',:ldk   
:d;'',;,,,''.'''cKXxcdd00d,.;oo;::oxx:,cxO00K0.                                 
;x;''';.'..''';lxkkdlldkKKc. .',cx00KXOl:,:ll;.    .d                           
 l:''';''..'ooooddo:.'odOkd'.  .,ok00KXXKx;.. ......:d                          
  ',''','':ddlkxxk:...,oxc:lo,. ..,dOKNNNXKOl   '...;:                          
   ;,..';x0xccOxkkc.....lxoOK0o'....cdk0000O:   :''';;                          
    .,';00kl,oOkkk;..'...oxO0XKO:  ;'.,c,       l''':.                          
      'dOOl;;oolxd'.......cdk0KXO  x,''..       d,'';.                          
     .kxdl:.'odox: .....   .ok0o   k,''..       d;''c                           
    .KOOo;...dxxk;.                k,'''           .                            
   0X0ko;'.  dxxd,                 ::'':                                        
  cKOxl;,.  .dxo:.                                                              
 .Oxoc,'     oo;                                                                
   .,.                                                                          
                                                                                
END
)

# FUNTZIOAK

choose_store() {
    if [[ "$1" == "steam" || "$1" == "gog" || "$1" == "beste" ]]; then
        store="$1"
    else
        while true; do
            read -p "Zein dendatan erosi duzu jokoa?
            1: Steam
            2: GOG
            3: Beste bat
            (idatzi 1-3 eta sakatu SARTU tekla)
            " d
            case $d in
                1 ) store=steam; break;;
                2 ) store=gog; break;;
                3 ) store=beste; break;;
                * ) echo "
                OKERREKO AUKERA. Idatzi 1-3 eta sakatu SARTU tekla.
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

set_path_manually() {
    message="Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
    case $store in
        steam) example="/home/erabiltzailea/.steam/steam/steamapps/common/$steamfolder" ;;
        gog) example="/home/erabiltzailea/Games/Heroic/$gogfolder" ;;
        *)
            message="Idatzi jokoaren datuen karpeta non dagoen."
            example=/home/erabiltzailea/.../"game/"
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
    esac

    if [[ -z "$path" ]]; then
        case $store in
            steam) get_steam_path ;;
            gog) get_gog_path ;;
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

download_l10n() {
    echo ""
    echo "Itzulpen-fitxategia deskargatzen..."

    varname="l10n_file"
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

choose_store "${1:-}"

get_game_path "${2:-}"

create_temp_folder

download_l10n

apply_l10n

final_message

exit 0