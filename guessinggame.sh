#!/bin/bash

# Function to count files in current directory
count_files() {
    ls -1 | wc -l
}

# Function to play the guessing game
guessing_game() {
    local file_count=$(count_files)
    local guess
    local attempts=0
    
    echo "How many files are in the current directory?"
    
    while true; do
        read -p "Guess: " guess
        ((attempts++))
        
        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
            continue
        fi
        
        if (( guess < file_count )); then
            echo "Your guess is too low."
        elif (( guess > file_count )); then
            echo "Your guess is too high."
        else
            echo "Congratulations! You guessed correctly in $attempts attempts!"
            break
        fi
    done
}

# Main program
guessing_game
