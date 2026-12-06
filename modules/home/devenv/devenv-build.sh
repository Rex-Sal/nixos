#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash


complete_build(){
    read -rp "Create a ${1} environment in the current directory? [y/n]: " build_choise
    build_file="${1}.nix"
    full_path="${2}${build_file}" 
    if [ -f "$full_path" ]; then
        if [ "$build_choise" == "y" ] || [ "$build_choise" == "yes" ]; then
            echo Building "$1" devenv environment...
            sleep 1
            if [ "$1" == "python" ] || [ "$1" == "jupyter" ]; then
                touch requirements.txt
            fi
            devenv init
            cp "$full_path" ./devenv.nix
            devenv allow
            echo "environment created and '$build_file' copied"
        else
            echo "Devenv build terminated..."
            exit
        fi
    else
        echo "Config file not found"
        exit
    fi
}

list_configs(){
    count=0
    echo "Available devenv configurations: "
    echo "---------------------------------"
    for file in "$config_directory"/*.nix
    do
        (( count+=1 ))
        option=$(echo "$file" | sed 's|^.*/||' | sed 's/.nix//g')
        echo "${count}. ${option}"
        #echo "${count}. ${file}" | sed 's|^.*/||' | sed 's/.nix//g'
    done
    echo "---------------------------------"
    echo "Enter 'devenv-build <config>' to choose a configuration"
}

config_directory=$HOME/nix/modules/home/devenv/ #Directory containing configs
user_chosen_config=$1 # User input chosen build 

found=0
for file in "$config_directory"/*.nix
do
    option=$(echo "$file" | sed 's|^.*/||' | sed 's/.nix//g')
    if [ "$option" == "$user_chosen_config" ]; then
        # Run command to build this config
        echo "${user_chosen_config} devenv configuration found"
        echo "---------------------------------"
        found=1
        complete_build "$user_chosen_config" "$config_directory"
        break
    fi
done

if [ "$found" -eq 0 ]; then
    list_configs
fi

