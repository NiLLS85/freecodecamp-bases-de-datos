# freeCodeCamp: Bases de datos relacionales

Mis cinco proyectos de la certificación [Relational Databases](https://www.freecodecamp.org/learn/relational-databases-v9/) de freeCodeCamp, hechos con PostgreSQL y Bash.

| Carpeta | Proyecto | Ficheros |
| --- | --- | --- |
| [celestial-bodies](celestial-bodies) | Base de datos de cuerpos celestes: galaxias, estrellas, planetas, lunas y asteroides, con claves primarias y ajenas | `universe.sql` |
| [world-cup](world-cup) | Partidos de los Mundiales cargados desde un CSV y consultas de resumen | `insert_data.sh`, `queries.sh`, `games.csv`, `worldcup.sql` |
| [salon](salon) | Programa de citas para una peluquería: menú de servicios, alta de clientes y reserva | `salon.sh`, `salon.sql` |
| [periodic-table](periodic-table) | Arreglo de una base de datos de elementos químicos y script para consultarlos por número, símbolo o nombre | `element.sh`, `periodic_table.sql` |
| [number-guessing-game](number-guessing-game) | Juego de adivinar un número del 1 al 1000 que guarda las partidas de cada usuario | `number_guess.sh`, `number_guess.sql` |

## Cómo probarlo

Hace falta PostgreSQL y un usuario `freecodecamp`. Cada fichero `.sql` crea su base de datos desde cero:

```bash
psql -U postgres < salon/salon.sql
./salon/salon.sh
```

## Uso de IA

Estos proyectos se hicieron con ayuda de un asistente de IA (Claude, de Anthropic), bajo mi dirección. El asistente diseñó la mayor parte de las tablas y escribió la mayor parte de los scripts, y lo comprobó con las pruebas del curso en GitHub Codespaces.
