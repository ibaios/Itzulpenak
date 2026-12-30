#!/usr/bin/env bash

gamename="Return of the Obra Dinn"
author="ibaios"
email="ibaios@disroot.org"

steamfolder="ObraDinn"
steamsubdir="ObraDinn_Data"
gogfolder="ObraDinn"
gogsubdir="ObraDinn_Data"

tempfolder=obra-dinn-eu-instalazioa

l10n_file_es="https://ibaios.eus/itzulpenak/obradinn/obra-dinn-eu-es.zip"
l10n_file_fr="https://ibaios.eus/itzulpenak/obradinn/obra-dinn-eu-fr.zip"

ascii=$(cat <<'END'
     ,-                                                   
     |  )     |                      ,-   |   |           
     |-<  ,-  |-      ;-  ;-    ,-   |    |-  |-  ,-      
     |  \ |-' |   | | |   | |   | |  |-   |   | | |-'     
     '  ' `-' `-' `-` '   ' '   `-'  |    `-' ' ' `-'     
                                    -'                    
                                                          
     x~X88888Hx        uW8"                               
   H8X 888888888h    `t888           u                    
  8888:`*888888888:   8888         d88B :@8c        u     
  88888:        `%8   9888 z88N  ="8888f8888r    us888u   
  `88888          ?>  9888  888E   4888>'88"   @88 "8888" 
`  ?888%           X  9888  888E   4888> '    9888  9888  
  ~*??             >  9888  888E   4888>      9888  9888  
  x88888h         <   9888  888E   d888L  +   9888  9888  
:"""8888888x     x    8888  888"  ^"8888*"    9888  9888  
`    `*888888888"     `%888*%"       "Y"      "888*""888" 
        ""***""          "`                    ^Y"   ^Y'  
                                                          
                                                          
                                                          
                                                          
     xH888888Hx         @88>                              
   H8888888888888:      %8P      u     u       u     u    
  888*"""?""*88888X            x@88k u@88c   x@88k u@88c  
' f     d8x    ^%88k    @88u  ^"8888""8888" ^"8888""8888" 
 '>    <88888X   '?8  ''888E`   8888  888R    8888  888R  
  `:  :`888888>    8>   888E    8888  888R    8888  888R  
         `"*88     X    888E    8888  888R    8888  888R  
     xHHhx  "      !    888E    8888  888R    8888  888R  
   X88888888hx    !     888&   "*88*" 8888"  "*88*" 8888" 
  !   "*888888888"      R888"    ""   'Y"      ""   'Y"   
         ^"***"`         ""                               
                                                          
END
)

endascii=$(cat <<'END'
                                               ,,,,,                            
                                          ,,,,'''''',,,,                        
                                         ;,    ,,,,     :                       
                                        c'  ,coo;;;:c,   :'                     
                                        l  c:;l     '::, :'                     
                                       :'  ,;,,,,,,,,c:, :'                     
                                    ';:o,'   c,,,,, ';'  c                      
                             ,cddkkKKKKKKK0kkxkoccc     c                       
                         ,:dd0KXNXcdWWWWWWWWd,XWXKK0dddl                        
                      ';cOKNWWWWWWk,NNKKKXWN:xWWWWWWWX0KOc'                     
                    ,;;x0cdWWWWW0kxlclcllllc:oxONWWWNkcXK0Xk,                   
                  ,;cxKWW0l:K0dlcolcccc::::loxollok0;d0WWWKKNc                  
                 ;,:0WNXWWNxcooc;             ,;oolcxNWWWWWW0XO'                
                ;;;kKXWWWKccol;     ;oxX0xdl,    'dlll0WWWWWWONN;               
               c';ocookKOocc:      lXWWWWWWWWO'    lcll0X00oxWxWX               
               c'lkoxkxK:lll      ,ldd0NWWWWWKl     lllcKOkOKWXOWl              
              : ,okOOOKx:ll:      O0c;:ok;'cO,      oolcKWWWWWWxWN              
              c coddk0Kk:oc;      ;o0K:'K0odx       ocolKWWWWWWkWW'             
              c :llxdOx0;lcl'     cl'':;l:c;       ,ooo,NKNWWWWxWW'             
              c cc:c;:oOlcolc:     dKOddd:        :llll0WdlclkWxWW'             
              ,, ococdxOOd;lccc'     ;;,        ;lollc0WWWWWWWONWO              
               c ,lcoldx0xOlcdcoc,'          ''dclclxNWWWWWWWK0WX;              
               ;l ,oc:oxkdkKkd:olollc:,::;:dlllccoxX00NWWWWWX0WKl               
                cd ,o:l:'':k0K0Oklllcclllll:codO0WWWKc:kNWW0XWXo                
                 :d  :l:coxdx00KKWXXKK0Ok0KK0WWWWWWWWW0oXKKWNkx                 
                  :d:  ;lcoxxkk000'oXWWWWWWN';NWWWWWWWXKKWKx:c'                 
                   ,ccc,   ;coOx0; 0XXWNNWWWd,xWWWNXKKXXK0d,,,                  
                    ',';c;'   ,:looO0K0XNNNWKO000K0Kdcolc,,,                    
                      'l;cdolc,   ,''''c,cc:c,;,,;ccl:' ,;                      
                       c   ',:ldccccccc;,,;ccccccc,  ,,,                        
                       ;,,,,    ,,,;:::cclcl     ',,'                           
                            ,,,,,,,,       o,,,,,                               
                                    ,,,,,,:,                                    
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
            example=/home/erabiltzailea/.../"ObraDinn_Data"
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