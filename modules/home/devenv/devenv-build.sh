#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash


directory=./
list_files(){
    echo "Available devenv environments:"
    echo
    echo "-----------------------"
    for file in "$directory"/*.nix
    do
        echo "$file" | sed 's/.nix//g' | sed 's/^.\{3\}//'
    done
    echo "-----------------------"
    echo
    echo "Enter 'devenv-build <environment>' to generate environment in current directory"
}

complete_build(){
    read -rp "Create a ${1} environment in new directory ${2}?: " user_choise
    if [ "$user_choise" = "y" ] || [ "$user_choise" =  "yes" ]; then
        echo "Creating environment"
        sleep 1
        echo "done"
    fi
}

# Check the user arguments
input="$1"
location=./"$2"

case "$input" in
    "-l")
        list_files
        ;;
    "python")
        complete_build "$1" "$2"
        ;;
    *)
        echo "Incorrect Input"
        list_files
        ;;
esac

