#!/usr/bin/env bash

gamename="Pummel Party"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="Pummel Party"
steamsubdir="PummelParty_Data"

itzultool_version=0.5
tempfolder=pummel-party-eu-instalazioa

file_count=1
emip_file_0_es="https://ibaios.eus/itzulpenak/pummelparty/pummel-party-eu-es.emip"
emip_file_0_fr="https://ibaios.eus/itzulpenak/pummelparty/pummel-party-eu-fr.emip"

ascii=$(cat <<'END'
                                                                                
              oOxxxx. dd      ko:Ol     'dd;Oo     .dx.kxxxxx.Oo                
              OK.  kX.O0      NxlXxO; .dx00cNkk:  lkOK,K:     Nk                
              OXdddXl k0      NdcN. ckO; k0cN, :OOc lK,0xlllc Nx                
              OK.     x0      NocX.      k0cN;      lK,0c     Xx                
              OK       lx;;';k0;;X.      kKcX;      lX,0l'.'. Xk''''            
              ..         ....    .        . .        . ...... ......            
        ;;;,''...      .         .,,,''..   .;;;::;;;;;;;;. .;;.        ;:;     
        NWX000KWWc    .X0.       :XXkkk0Kk. .lOOOOKNXOOkkkx. 'KWd     .OWK;     
        NWd.   .NWl  .K0NK.      ;KK.   ,KK,      cXK.         ;NX:  oNXl       
        NWd.   .WWx..KK..0K.     ;XX.   xXX'      cXK.           oWOXWx.        
        NWXKXNNWK;..XX,  .KK'    ;XNKKXXNk,       cXK.            cWW;          
        NWk;.     .KN0xddoOXX'   ;XWl;;OW0'       cXK.            ;WW.          
        NWd.     .KXlc,,,,,;0K'  ;NW,   .KWo      cXK.            ;WW.          
        NWd.    .KK:        .kK' :WW'     oW0'    :XK.            ;NW.          
        ,dc.    ,oc.         .:d..lk.      .ok'   .lx.            .oO.          
END
)

endascii=$(cat <<'END'
                                                                                
                                 .xWMMMMMMMMMMMMMMMMWO'                         
                              .kNX0kxxxxxxxxxxxxxxxxkOKW0c                      
                             0WOocccccccccccccccccccccclxXW.                    
                            0Noccccccccccccccloooolccccccl0M.                   
                           .MxccccccccccccccccclllodolcccclNo                   
                          .kWoccccccccccccccccccccclodlccccXl                   
                      :KWK0OOccccccccccccccccccccccccodlcccN;                   
                     ;Wx:;;;;;cccccccccccccccccccccccldlcclW.                   
                     lX:;;;;;;cccccccccccccccccccccccclcccoN                    
                     lX:;;;;;;:cccccccccccccccccccccccccccxN                    
                     lX:;;;;;;:ccccccccccccccccccccccccccck0                    
                     :N:;;;;;;:ccccccccccccccccccccccccccc0x                    
                      ,0c;;;;;;cccccccccccccccccccccccccccXl                    
                        ckc;;;;ccccccccccdkO0OkoccccccccclN,                    
                          dx:;;ccccccccoKNNNNNNN0lcccccccoW.                    
                            Od::ccccccc0Nd:xKx:xNkcccccccdW                     
                              0dccccccc0NNO:;:0NNkcccccccOx                     
                              .Wc'',;;:0Nx:d0d:xNk:;;,''lN                      
                              .Wc''''''ONXXNNNXXNd''''''lN                      
                              .Wc''''''ONdckXkcxNd''''''lN                      
                              .Wc''''''ONNO:;:0NNd''''''lN                      
                              .Wl''''''ONx:d0o:kNd''''''oW                      
                                 dxl;,'ONKXNNNXXNd',;cxd                        
                                       :0KKKKKK0k,                              
                                                                                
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

set_path_manually() {
    message="Ez da jokoaren karpeta aurkitu. Idatzi eskuz non dagoen."
    case $store in
        steam) example="/home/erabiltzailea/.steam/steam/steamapps/common/$steamfolder" ;;
        *)
            message="Idatzi jokoaren datuen karpeta non dagoen."
            example=/home/erabiltzailea/.../"PummelParty_Data"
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
    esac

    if [[ -z "$path" ]]; then
        case $store in
            steam) get_steam_path ;;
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

store=steam

get_game_path "${2:-}"

create_temp_folder

download_itzultool

download_emip

apply_emip

final_message

exit 0