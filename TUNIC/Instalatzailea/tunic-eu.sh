#!/usr/bin/env bash

gamename="TUNIC"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="TUNIC"
steamsubdir="Tunic_Data"
gogfolder="TUNIC"
gogsubdir="Tunic_Data"
itchiofolder="TUNIC"
itchiosubdir="Tunic_Data"
epicfolder="TUNIC"
epicsubdir="Tunic_Data"

itzultool_version=0.5
tempfolder=tunic-eu-instalazioa

file_count=1
emip_file_0_es="https://ibaios.eus/itzulpenak/tunic/tunic-eu-es.emip"
emip_file_0_fr="https://ibaios.eus/itzulpenak/tunic/tunic-eu-fr.emip"

ascii=$(cat <<'END'
                                                                                
   OlccOdccccccl0cccllllkdlclcccl0ccccccccc0cccOoccxxccoOcccc:::::::::::cO:;;   
                                                                                
   XNNNNNNNNNNNNNk 'NNNNl     ONNN0 .XNNXl      ONNO   0XXXk    .:x0XNNNXKkdl   
   XOOOOWMMMNOOO0O  MMMM,     kMMMO  WMMMMNc    OMMx   0MMMd   xWMMMOollodONx   
        NMMMd       MMMM,     kMMMO  WMMMMMMX:  OMMx   0MMMd  oMMMW'            
        NMMMd       MMMM,     kMMMO  WMMldWMMMX;0MMk   0MMMd  0MMMK             
        NMMMd       MMMM;     kMMMO  WMM: .dWMMMMMMk   0MMMd  dMMMN.            
        NMMMd       kMMMNl;,:xMMMW,  WMM:   .xWMMMMx   0MMMd   OMMMNo;'',,:l;   
       .NMMMk        ;kNMMMMMMWKd.  .WMMo     .xWMMx   XMMMO    'dKWMMMMMMN0:   
                         .....                                       ....       
   ;:::::::::::::::::::::::::::::::::::::::::::::::::::::::::;;;;;;;;;;;;;;;,   
       ..               ..       .             ..       .                       
END
)

endascii=$(cat <<'END'
                                                                                
                                                             MXkl,.c  N         
         Mx. .,:oOX                                      MXx;.      ,  NM       
       NM .        .;dK                    MKllKM     MXo.    .,::   oM         
       NMk   doc:,.    .l0         M      k;    ;XM M0;   .,cooodKc   NMN       
        M:  'X0dooooc,.   .oNM       M k:.   '.  .KK,   'loooooxKXK   xMN       
        M'  :XXXkooooool,.  .lNM  Xkl'    .;loo'      'looooooxXXXX,  :M        
        M,  :XXXX0dooooooo:.  .,..     .;loooool    .cooooooodKXXXXc  'M        
        Mc  'XXXXXKxoooooooo;.  ...,:looooooooo:   ,oooooooooKXXXXXc  'M        
       NM0   0XXXXXXkoooooooooloooooooooooooooo.  ,oooooooooOXXXXXX'  cM        
       N M.  ;XXXXXXXkoooooooooooooooooooooooooocloooooooooxXXXXXXO   KMN       
        NMO   xXXXXXXXOooooooooooooooooooooooooooooooooooooKXXXXXX,  ,M N       
          Mo   kXXXX0xc.:oooooooooooooooooooooooooooooooo;lKXXXXXl   KMN        
           Md   lo;.   :ooo;..'loooooooooooooooc'..coooooc  'lOK:  .0MN         
            MO.      .coool    ,ooooooooooooooo.   .ooooooc       ,XM           
             MN:    .looooo:'',loooooooooooooool,.,coooooooc    .xM N           
             NMO   :Oxddooooooooooool:,,;cooooooooooooodxkO0c   OM              
            MNMK.  .;xKXK00Okkxxdddd.     ;ddxxxkkO00KXX0d:.  .l  N             
              N MO;    .;lxOKXXXXXXXKkddxOXXXXXXXX0Odc;.    ,x M                
                    Ol,.     ..',;;:ccccccc:;;,..      .;o0                     
                      MMk   ...                 ...  .XM                        
                     NMX.  .::::::::;;;;;;;::::::::   cM N                      
                    N M'   ;:::::::::::::::::::::::'   kMN                      
                      Mk.   ..;:::::::::::::::::;.    ,KMN                      
                        MKl.    ..',;:::::;,'..    .oXM                         
                            Xx:.               .:xXM                            
                               MN0koc:;;;:cokK M                                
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

choose_whether_compress() {
    if [[ "$1" == "true" || "$1" == "false" ]]; then
        compress="$1"
    else
        # Aukeratu bundlea konprimatu edo ez
        while true; do
            read -p "Amaieran bundlea konprimatu? Diskoan leku gutxiago hartuko du, baina konprimatzeko prozesua motela da (5min inguru).
            1: Bai
            2: Ez
            (idatzi 1 edo 2 eta sakatu SARTU tekla)
            " c
            case $c in
                1 ) compress=true; break;;
                2 ) compress=false; break;;
                * ) echo "
                OKERREKO AUKERA. Idatzi 1 (BAI) edo 2 (EZ) eta sakatu SARTU tekla.
                ";;
            esac
        done
    fi
}

choose_store() {
    if [[ "$1" == "steam" || "$1" == "gog" || "$1" == "itchio" || "$1" == "epic" || "$1" == "beste" ]]; then
        store="$1"
    else
        while true; do
            read -p "Zein dendatan erosi duzu jokoa?
            1: Steam
            2: GOG
            3: itch.io
            4: Epic Games
            5: Beste bat
            (idatzi 1-5 eta sakatu SARTU tekla)
            " d
            case $d in
                1 ) store=steam; break;;
                2 ) store=gog; break;;
                3 ) store=itchio; break;;
                4 ) store=epic; break;;
                5 ) store=beste; break;;
                * ) echo "
                OKERREKO AUKERA. Idatzi 1-5 eta sakatu SARTU tekla.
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
        gog) example="/home/erabiltzailea/Games/Heroic/$gogfolder" ;;
        itchio) example="/home/erabiltzailea/.config/itch/apps/$itchiofolder" ;;
        epic) example="/home/erabiltzailea/Games/Heroic/$epicfolder" ;;
        *)
            message="Idatzi jokoaren datuen karpeta non dagoen."
            example=/home/erabiltzailea/.../"Tunic_Data"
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
        itchio) subdir="$itchiosubdir" ;;
        epic) subdir="$epicsubdir" ;;
    esac

    if [[ -z "$path" ]]; then
        case $store in
            steam) get_steam_path ;;
            gog) get_gog_path ;;
            itchio) get_itchio_path ;;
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

decompress_assets() {
    echo ""
    echo "Baliabideak deskonprimatzen..."

    ./"$itzultool_filename" decompress "$path"/data.unity3d || ok=0

    handle_error
}

extract_assets() {
    echo ""
    echo "Baliabideak ateratzen..."

    ./"$itzultool_filename" extractassets "$path"/data.unity3d resources.assets || ok=0

    handle_error
}

apply_emip() {
    echo ""
    echo "Itzulpena aplikatzen. Honek luze jo dezake..."

    for (( i=0; i<file_count; i++ )); do
        ./"$itzultool_filename" applyemip emip_"$i".emip "$path" || ok=0

        handle_error
    done
}

replace_assets() {
    echo ""
    echo "Baliabideak bundlean ordezkatzen..."

    ./"$itzultool_filename" replaceassets "$path"/data.unity3d "$path"/resources.assets || ok=0

    handle_error
}

compress_assets() {
    if [[ "$compress" == true ]]; then
        echo ""
        echo "Baliabideak konprimatzen. Honek luze jo dezake (5min inguru)..."

        ./"$itzultool_filename" compress "$path"/data.unity3d || ok=0

        handle_error
    fi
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

choose_whether_compress "${2:-}"

choose_store "${3:-}"

get_game_path "${4:-}"

create_temp_folder

download_itzultool

download_emip

decompress_assets

extract_assets

apply_emip

replace_assets

compress_assets

final_message

exit 0