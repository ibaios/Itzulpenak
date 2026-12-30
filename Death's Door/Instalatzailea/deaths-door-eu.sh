#!/usr/bin/env bash

gamename="Death's Door"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="Death's Door"
steamsubdir="DeathsDoor_Data"
gogfolder="Death's Door"
gogsubdir="DeathsDoor_Data"
epicfolder="Death's Door"
epicsubdir="DeathsDoor_Data"

itzultool_version=0.5
tempfolder=deaths-door-eu-instalazioa

file_count=9
emip_file_0_es="https://ibaios.eus/itzulpenak/deathsdoor/level2-eu-es.emip"
emip_file_0_fr="https://ibaios.eus/itzulpenak/deathsdoor/level2-eu-fr.emip"
emip_file_1_es="https://ibaios.eus/itzulpenak/deathsdoor/level3-eu-es.emip"
emip_file_1_fr="https://ibaios.eus/itzulpenak/deathsdoor/level3-eu-fr.emip"
emip_file_2_es="https://ibaios.eus/itzulpenak/deathsdoor/level15-eu-es.emip"
emip_file_2_fr="https://ibaios.eus/itzulpenak/deathsdoor/level15-eu-fr.emip"
emip_file_3_es="https://ibaios.eus/itzulpenak/deathsdoor/level18-eu-es.emip"
emip_file_3_fr="https://ibaios.eus/itzulpenak/deathsdoor/level18-eu-fr.emip"
emip_file_4_es="https://ibaios.eus/itzulpenak/deathsdoor/level20-eu-es.emip"
emip_file_4_fr="https://ibaios.eus/itzulpenak/deathsdoor/level20-eu-fr.emip"
emip_file_5_es="https://ibaios.eus/itzulpenak/deathsdoor/level21-eu-es.emip"
emip_file_5_fr="https://ibaios.eus/itzulpenak/deathsdoor/level21-eu-fr.emip"
emip_file_6_es="https://ibaios.eus/itzulpenak/deathsdoor/level22-eu-es.emip"
emip_file_6_fr="https://ibaios.eus/itzulpenak/deathsdoor/level22-eu-fr.emip"
emip_file_7_es="https://ibaios.eus/itzulpenak/deathsdoor/level25-eu-es.emip"
emip_file_7_fr="https://ibaios.eus/itzulpenak/deathsdoor/level25-eu-fr.emip"
emip_file_8_es="https://ibaios.eus/itzulpenak/deathsdoor/sharedassets16-eu-es.emip"
emip_file_8_fr="https://ibaios.eus/itzulpenak/deathsdoor/sharedassets16-eu-fr.emip"

ascii=$(cat <<'END'
                                      OO                                                 
                                     ,XWWXc                                               
                                    oWWWWWWk                                     ..       
                                   ;WWWWWWWWl                                   XWWl      
  ...,;,,;,'     :xdoodxkoloolll:  NWWWWWWWWN  xdxlllolc::::: :cclloc    olllll ,WN       
  .WWWW0..lWWX0c    WWWX       Kd .WWWWWWWWWW. WO .cNWWW0xOWW  .WWW      :WWW      ':;:'  
   lWWW.      xWK   dWWd       :, 'WWWWWWWWWW' N    xWW;    X  .WWX      :WWK    dXWK .NNx
   ;WWW.       lW0  cWWc          :WWWWWWWWWW;      OWW,       'WWK      ,WWO   KWW       
   .WWW.       .WW: :WW:          oWWWWWWWWWWc      OWW.       'WWO      ;WWo   WWN       
   .WWW,        WWN.:WW'          dWWN. d lWWo      KWW.       :WWd      :WWc   lWWx      
    WWW'        NWW :WW,     O    0WWN'   o0WO      XWW        cWWl      lWW,    :WWO     
    WWW;        WWN :WWXkkkkOX    O dW.   kWWX      NWW        dWWXkdddxdXWW.     .WWX.   
    NWWc       cWWc :WW.     0    WXk'    .WWN      WWW        OWWl      0WW.       xWN:  
    xWWo      .NWN  :WW           WWo      OWW      WWW        XWW,      XWW         XWW. 
    OWWo     .KWW   :WW        .  WK       'WW      WWW        WWW.      WWW         xWWc 
   cWWWX:;:oONWN    KWWd:;:c:;xk .WX       .WW     'WWW        WWW.     .WWN  .x     NWW, 
 dXWO.   .                   :Nk .NWkx'xO.xOWW   .xNWWW0,    :0WWWk   .c0WWW: :WKkokXWWc  
            ,::loooddddl:'                                   colccc,..;.                  
              .WWWK    .NWXd       ,lxxdc'       .lkKXXKkd.    'WWW   .0X0o'              
               WWWK       dWK    :KWW. .WWK:    xNWo    ,WWO    WWW       NWO             
               KWWX        XWK  ;WW,     cWWl  0WW,       WWX   WWW       .WWl            
               kWWW        lWWl NW0       WWW ,WWX        :WWo  WWW       .WWl            
               oWWW        'WWk.WWd       NWW.lWWd        .WWN  WWX       OW0             
               :WWW        'WWd.WWo       WWW.:WWo         WWW  WWW:,,,'lKd               
               'WWW        oWW; WWk      ,WWX 'WWx         NWW  WWN  kWl                  
               .WWW.      .NWW. oWN     .XWW   WWN         WWO .WWK   oN,                 
                WWW.      KWWd   'WKc';dNWx    'WWx       oWW  .WWO   .WX                 
               'WWW.   .cXWWd                    NWk.   .xWo   ,WWd    XW0cckNd           
             ,dNWWWX0XNWW0                          .l:.      :KWWK;    :WWWWc            
               .';::'.                                                    ..              
 
END
)

endascii=$(cat <<'END'
                                             ...                                          
                                         .,lkXWXOl'                                       
                                      .;xXWWWWWWWWWKd'                                    
                                    .oXWWWWWWWWWWWWWWW0l.                                 
                                  .dNWWWWWWWWWWWWWWWWWWWXl.                               
                                 :XWWWWWWWWWWWWWWWWWWWWWWW0'                              
                                oWWWWWWWWWWWWWWWWWWWWWWWWWWNc                             
                               xWWWWWWWWWWWWWWWWWWWWWWWWWWWWWo                            
                              dWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWc                           
                             ;WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWN.                          
                            .XWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWx                          
                            :WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWX                          
                            OWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWN.                         
                           .XWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW;                         
                           .NWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWd                         
                           'WWWWWWWWWWWWKxlc:;,c:...:KNWWWWWWWWWk                         
                           ;WWWWWWWWWWW0,     0WWX.   ..'lXWWWWW0                         
                           lWWWWWWWWWWWWWO    oKKd.  .,;clxNWWWWK                         
                           kWWWWWWWWWWWWWd           NWWWWWWWWWWN                         
                           0WWWWWWWWWWWWWc           XWWWWWWWWWWN.                        
                           XWKxxkNWWWWWWW,           KWWWWWWWWWWW.                        
                          .NWc   oWWWWWWN.           kWWWWWWWWWWW'                        
                          .NWK;,. :ONWWWo            cWWWWWWWWWWW,                        
                          .NWWWWWO; .lKK             .NWWWWWWWWWW;                        
                          'WWWWWWWWKl. .              kWWWWWWWWWWc                        
                          ,WWWWWWWWWWN.               'WWWWWWWWWWo                        
                          ;WWWWWWWWWWc                 kWWWWWWWWWx                        
                          cWWWWWWWWWo                  .NWWWWWWWWO                        
                          oWWWWWWWWk                    xWWWWWWWW0                        
                          dWWWWWWWK.                    'WWWWWWWWK                        
                          kWWWWWWN.                      OWWWWWWWK                        
                          OWWWWWWl                       :WWWWWWWX                        
                          OWWWWWN.                       .NWWWWWWX.                       
                          KWWWWWN                         0WWWWWWN.                       
                         .XWWWWWN.                        xWWWWWWN.                       
                         .NWWWWWW:                        kWWWWWWN.                       
                         .NWWWWWWX... .:::  ,..,:;  ,... .NWWWWWWN.                       
                         .WWWWWWWWNNNKWWWd :WWWWW0 .NNNWXNWWWWWWWW'                       
                         .XNNNNWWWWWWWWWWc KWWWWW0 ,WWWWWWWWWWWWW0.                       
                             .....''',;;:..::::::; .:;;;;;,'''''.                         
    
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
            example=/home/erabiltzailea/.../"DeathsDoor_Data"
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