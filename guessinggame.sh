
#!/usr/bin/env bash

# Count regular files in the current directory
count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

# Store the correct number of files
total=$(count_files)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

guess=-1

# Continue until the user finds the correct answer
while [ "$guess" -ne "$total" ]; do
    read -r -p "Enter your guess: " answer

    # Check that the input is a number
    if ! [[ "$answer" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
    else
        guess=$((10#$answer))

        if [ "$guess" -lt "$total" ]; then
            echo "Your guess is too low. Try again!"
        elif [ "$guess" -gt "$total" ]; then
            echo "Your guess is too high. Try again!"
        else
            echo "Congratulations! You guessed the correct number!"
        fi
    fi
done

echo "Thank you for playing!"
