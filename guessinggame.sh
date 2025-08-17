#!/usr/bin/env bash

# Function to count files
file_count() {
  echo $(ls -1 | wc -l)
}

correct=$(file_count)

echo "Welcome to the Guessing Game!"
echo "How many files are in the current directory?"

while true; do
  read -p "Enter your guess: " guess

  if [[ ! $guess =~ ^[0-9]+$ ]]; then
    echo "Please enter a valid number."
    continue
  fi

  if [[ $guess -lt $correct ]]; then
    echo "Too low! Try again."
  elif [[ $guess -gt $correct ]]; then
    echo "Too high! Try again."
  else
    echo "Congratulations! You guessed it right: $correct files."
    break
  fi
done
