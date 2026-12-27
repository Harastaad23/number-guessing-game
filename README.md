# Number Guessing Game

An interactive command-line number guessing game built with Bash and PostgreSQL. Players guess a randomly generated number between 1 and 1000, while a relational database stores their game statistics across sessions.

This project was developed as part of the freeCodeCamp Relational Database curriculum.

## Features

- Random secret number between 1 and 1000.
- Interactive hints indicating whether a guess is too high or too low.
- Regular expression-based input validation.
- New and returning player recognition.
- Persistent tracking of completed games and personal best scores.
- Automatic updates to a player's best score when they win in fewer guesses.

## Technologies Used

- Bash — game logic and command-line interface
- PostgreSQL — persistent player statistics
- SQL — querying, inserting, and updating player records
- Git and GitHub — version control and project hosting

## Database Structure

The application uses the `number_guess` database and queries the following fields in the `user_info` table:

| Column | Description |
| --- | --- |
| `player_id`| Auto-generate player's ID |
| `username` | Player's username |
| `games_played` | Total number of completed games |
| `best_game` | Fewest guesses taken to win a game |

New player records are inserted after their first completed game. For returning players, the application increments the game count and uses a SQL `CASE` expression to preserve or improve their personal best.

## Installation

### Prerequisites

- Bash (Linux, macOS, WSL, or GitHub Codespaces)
- PostgreSQL server and `psql` client
- Git (optional, for cloning the repository)

### Setup

1. Clone or download this repository and open its directory in a terminal.
2. Restore the included SQL dump. Assuming it is named `number_guess.sql` and contains database creation commands, run:

   ```bash
   psql -U postgres -d postgres -f number_guess.sql
   ```

   If the dump does not create the database, create it first and restore into it instead:

   ```bash
   createdb -U postgres number_guess
   psql -U postgres -d number_guess -f number_guess.sql
   ```

3. In `number_guess.sh`, change the PostgreSQL username from `freecodecamp` to your local database role if necessary. Ensure that role has permission to read and update the player table and insert new records.
4. Make the script executable:

   ```bash
   chmod +x number_guess.sh
   ```

## Usage

Start the game:

```bash
./number_guess.sh
```

Enter a username, then guess the secret number until you find it. The game provides hints after incorrect guesses and saves your statistics when you win.

### Example Gameplay

```text
~~~ Number Guessing Game ~~~

Enter your username:
Alex

Welcome, Alex! It looks like this is your first time here.

Guess the secret number between 1 and 1000:
500
It's lower than that, guess again:
250
It's higher than that, guess again:
375
You guessed it in 3 tries. The secret number was 375. Nice job!
```

On a subsequent visit, the game displays the player's previous statistics:

```text
Welcome back, Alex! You have played 1 games, and your best game took 3 guesses.
```

The secret number and statistics above are illustrative.

## Skills Demonstrated

- Bash functions, loops, conditionals, and arithmetic
- Random number generation and command-line input handling
- Regular expressions and input validation
- PostgreSQL integration through `psql`
- SQL `SELECT`, `EXISTS`, `INSERT`, `UPDATE`, and `CASE` expressions
- Persistent application state and player statistics
- Git version control

## Project Scope and Future Improvements

This is an educational command-line application. Potential improvements include handling end-of-input gracefully, strengthening numeric validation, using safely parameterized SQL for usernames, and making database connection settings configurable.

## Acknowledgments

Developed as part of the [freeCodeCamp Relational Database curriculum](https://www.freecodecamp.org/learn/relational-database/).
