#!/bin/bash
# Random Number Guess Game

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
RANDOM_NUM=$(( RANDOM % 1000 + 1 ))
GAME_LOGIC() {
  # count number of guess
  COUNT_GUESS=0
  # while loop until it break
  while true
  do
    # add 1 for count each loop
    (( COUNT_GUESS++ ))
    read GUESS_NUM

    # if input is integer
    if [[ $GUESS_NUM =~ ^[0-9]+$ ]]
    then
      # if input equal to answer
      if [[ $GUESS_NUM -eq $RANDOM_NUM ]]
      then
        break
      # if input greater
      elif [[ $GUESS_NUM -gt $RANDOM_NUM ]]
      then
        echo "It's lower than that, guess again:"
      # if input less
      else
        echo "It's higher than that, guess again:"
      fi
    # if input not an integer
    else
      echo "That is not an integer, guess again:"
    fi
  done

  echo "You guessed it in $COUNT_GUESS tries. The secret number was $RANDOM_NUM. Nice job!"
}

echo -e "\n~~~ Number Guessing Game ~~~\n"

echo "Enter your username:"
read USERNAME

# check if the user exist in the database
CHECK=$($PSQL "SELECT EXISTS (SELECT 1 FROM user_info WHERE username='$USERNAME') AS exist_value")
# if user exist
if [[ $CHECK == 't' ]]
then
  # collect needed info for welcome message
  NUM_OF_GAMES=$($PSQL "SELECT games_played FROM user_info WHERE username='$USERNAME'")
  BEST_GAME=$($PSQL "SELECT best_game FROM user_info WHERE username='$USERNAME'")
  echo -e "\nWelcome back, $USERNAME! You have played $NUM_OF_GAMES games, and your best game took $BEST_GAME guesses."

  echo -e "\nGuess the secret number between 1 and 1000:"
  GAME_LOGIC

  # update new info to the database
  UPDATE_INFO=$($PSQL "UPDATE user_info SET games_played = games_played + 1, best_game = CASE WHEN best_game <= $COUNT_GUESS THEN best_game ELSE $COUNT_GUESS END WHERE username = '$USERNAME'")
# if user don't exist
else
  echo -e "\nWelcome, $USERNAME! It looks like this is your first time here."
  
  echo -e "\nGuess the secret number between 1 and 1000:"
  GAME_LOGIC

  # insert new info to the database
  INSERT_INFO=$($PSQL "INSERT INTO user_info(username, games_played, best_game) VALUES('$USERNAME', 1, $COUNT_GUESS)")
fi
