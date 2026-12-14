#!/usr/bin/env bash

# Guessing Game Project

function count_files {
    local number_of_files
    number_of_files=$(find . -maxdepth 1 -type f | wc -l)
    echo "$number_of_files"
}

function ask_for_guess {
    echo "How many files are in the current directory?"
    read -r guess
}

function check_guess {
    if [[ $guess -lt $actual_files ]]; then
        echo "Your guess is too low. Try again."
    elif [[ $guess -gt $actual_files ]]; then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! Your guess is correct."
        return 0
    fi
    return 1
}

# Count files in the current directory
actual_files=$(count_files)

# Welcome the user
echo "Welcome to the Guessing Game!"

# Continue until the correct guess is entered
while true
do
    ask_for_guess

    if check_guess; then
        break
    fi
done

echo "Thank you for playing!"
