#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash


complete_build(){
    read -rp "Create a ${1} environment in the current directory? [y/n]: " build_choise
    build_file="${1}.nix"
    full_path="${2}${build_file}" 
    echo "fullpath: $full_path"
    if [ "$build_choise" == "y" ] || [ "$build_choise" == "yes" ]; then
        echo building "$build_file"
        sleep 1
        if [ "$1" == "python" ] || [ "$1" == "jupyter" ]; then
            touch requirements.txt
        fi
        devenv init
        cp "$full_path" ./devenv.nix
        devenv allow
        echo "environment created and '$build_file' copied"
    else
        echo "Decision terminated"
        exit
    fi
}

config_directory=$HOME/nix/modules/home/devenv/ #Directory containing configs
user_chosen_config=$1 # User input chosen build 

for file in "$config_directory"/*.nix
do
    option=$(echo "$file" | sed 's|^.*/||' | sed 's/.nix//g')
    if [ "$option" == "$user_chosen_config" ]; then
        # Run command to build this config
        echo "You have chosen ${user_chosen_config}"
        complete_build "$user_chosen_config" "$config_directory"
        exit
    fi
done


echo "Available devenv configs: "
for file in "$config_directory"/*.nix
do
    echo "$file" | sed 's|^.*/||' | sed 's/.nix//g'
done



