#! /usr/bin/env nix-shell
#! nix-shell -i bash -p bash


# First checks

# Initialize array of builds
declare -a configs=()

directory=$HOME/nix/modules/home/devenv/

for file in "$directory"/*.nix
do
    configs+=( "$(echo $file | sed 's/^.\{3\}//')" )
done





input="$1"
case "$input" in
    "list" | "help" | "")
        list_files()
        ;;
    "python")
        complete_build "$1" "$2"
        ;;
    *)
        echo "Incorrect Input"
        list_files
        ;;
esac







# Check the user arguments
location=./"$2"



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
