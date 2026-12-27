#!/bin/bash
# Random Number Guess Game
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo -e "\n~~~ Number Guessing Game ~~~\n"

echo "Enter your username:"
read USERNAME

CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM user_info WHERE username='$USERNAME') AS exist_value")
if [[ $CHECK == 't' ]]
then
  NUM_OF_GAMES=$($PSQL "SELECT games_played FROM user_info WHERE username='$USERNAME'")
  BEST_GAMES=$($PSQL "SELECT best_game FROM user_info WHERE username='$USERNAME'")
  echo "Welcome, $USERNAME! You have played $NUM_OF_GAMES games, and your best game took $BEST_GAME guesses."
else
  echo "Welcome, $USERNAME! It looks like this is your first time here."
fi
