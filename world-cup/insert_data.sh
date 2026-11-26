#! /bin/bash

if [[ $1 == "test" ]]
then
  PSQL="psql --username=postgres --dbname=worldcuptest -t --no-align -c"
else
  PSQL="psql --username=freecodecamp --dbname=worldcup -t --no-align -c"
fi

# Do not change code above this line. Use the PSQL variable above to query your database.

# Vaciar las tablas para poder ejecutar el script varias veces
echo $($PSQL "TRUNCATE TABLE games, teams RESTART IDENTITY")

# Insertar cada equipo una sola vez, ganadores y rivales
tail -n +2 games.csv | cut -d, -f3,4 | tr ',' '\n' | sort -u | while read TEAM
do
  echo $($PSQL "INSERT INTO teams(name) VALUES('$TEAM')")
done

# Insertar los partidos con los ids de los equipos
while IFS=, read YEAR ROUND WINNER OPPONENT WINNER_GOALS OPPONENT_GOALS
do
  if [[ $YEAR != year ]]
  then
    echo $($PSQL "INSERT INTO games(year, round, winner_id, opponent_id, winner_goals, opponent_goals) VALUES($YEAR, '$ROUND', (SELECT team_id FROM teams WHERE name='$WINNER'), (SELECT team_id FROM teams WHERE name='$OPPONENT'), $WINNER_GOALS, $OPPONENT_GOALS)")
  fi
done < games.csv
