#!/bin/bash
# Random Number Guess Game
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
RANDOM_NUM=$(( RANDOM % 1000 + 1 ))

echo -e "\n~~~ Number Guessing Game ~~~\n"

echo "Enter your username:"
read USERNAME

CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM user_info WHERE username='$USERNAME') AS exist_value")
if [[ $CHECK == 't' ]]
then
  NUM_OF_GAMES=$($PSQL "SELECT games_played FROM user_info WHERE username='$USERNAME'")
  BEST_GAME=$($PSQL "SELECT best_game FROM user_info WHERE username='$USERNAME'")
  echo -e "\nWelcome, $USERNAME! You have played $NUM_OF_GAMES games, and your best game took $BEST_GAME guesses."
else
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
fi

echo -e "\nGuess the secret number between 1 and 1000:"

GUESS_NUM=0
COUNT_GUESS=0
while [[ $GUESS_NUM -ne $RANDOM_NUM ]]
do
  (( COUNT_GUESS++ ))
  read GUESS_NUM
  
  if [[ $GUESS_NUM =~ ^[0-9]+$ ]]
    then
    if [[ $GUESS_NUM -gt $RANDOM_NUM ]]
    then
      echo "It's lower than that, guess again:"
    elif [[ $GUESS_NUM -lt $RANDOM_NUM ]]
    then
      echo "It's higher than that, guess again:"
    fi
  else
    echo "That is not an integer, guess again:"
  fi
done

echo "You guessed it in $COUNT_GUESS tries. The secret number was $RANDOM_NUM. Nice job!"
