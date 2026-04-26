#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  RESULT=$($PSQL "
    SELECT e.atomic_number, e.name, e.symbol, t.type, 
           p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius
    FROM elements e
    JOIN properties p ON e.atomic_number = p.atomic_number
    JOIN types t ON p.type_id = t.type_id
    WHERE e.atomic_number::TEXT = '$1'
       OR LOWER(e.symbol) = LOWER('$1')
       OR LOWER(e.name) = LOWER('$1')
  ")

  if [[ -z $RESULT ]]
  then
    echo "I could not find that element in the database."
  else
    IFS="|" read NUM NAME SYMBOL TYPE MASS MELT BOIL <<< "$RESULT"

    echo "The element with atomic number $(echo $NUM | xargs) is $(echo $NAME | xargs) ($(echo $SYMBOL | xargs)). It's a $(echo $TYPE | xargs), with a mass of $(echo $MASS | xargs) amu. $(echo $NAME | xargs) has a melting point of $(echo $MELT | xargs) celsius and a boiling point of $(echo $BOIL | xargs) celsius."
  fi
fi

# version 2
# version 3
# version 4
# final version