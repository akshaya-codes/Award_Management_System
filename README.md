# 🏆 BeatBlitz Awards: Voting System

A command-line voting system for a music awards show, backed by MySQL. Voters sign up and cast one vote per category, admins manage the nominees, and results appear as live pie charts.

This was my **Grade 12 Computer Science project**: the first program I built that talked to a real database.

![Python](https://img.shields.io/badge/Python-3776AB?logo=python&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Matplotlib](https://img.shields.io/badge/Matplotlib-11557C)

<p align="center">
  <img src="poster.png" width="58%" alt="BeatBlitz Awards poster shown at start-up">
  <img src="docs/pie-chart.png" width="38%" alt="Song of the Year results pie chart">
</p>

## Features

**Voters**
- **Sign up** with a username and a password of at least 8 characters.
- **Sign in**, with three attempts before the program exits.
- **Vote** in Song of the Year, Best Music Video and Album of the Year, once per category. The nominee artwork opens before each vote.
- **See results** as a pie chart straight after voting.
- **Leave a suggestion**, saved to `suggestions.csv`.

**Admins**
- Sign in (three attempts).
- **Add** or **delete** nominees in any category.
- **View** each category's table with its current vote counts.

## A session

```text
          MENU
Award Name         Award ID
-----------------  -
Song of the Year   1
Best Music Video   2
Album of the Year  3
-----------------  -
Options:
1. Vote
2. Exit
Enter choice: 1
Please enter the Award ID of the category you'd like to vote for(1/2/3): 3
ID   Artist          Album
---  --------------  -----------------------
301  Taylor Swift    Midnights
302  Olivia Rodrigo  GUTS
303  Miley Cyrus     Endless Summer Vacation
304  The Weeknd      After Hours
---  --------------  -----------------------
Enter ID of the artist you'd like to vote for: 301
Your vote has been registered, thank you!
```

## Setup

Requirements: Python 3 and a MySQL server.

```bash
pip install -r requirements.txt
mysql -u root -p < schema.sql          # creates the "Project" database with sample nominees
export DB_USER=root DB_PASSWORD='your-mysql-password'
python project.py
```

`schema.sql` creates every table the program uses, a sample set of nominees and a demo admin login (`admin` / `admin123`). Change that login before using this anywhere real. The database connection is read from `DB_HOST` (default `localhost`), `DB_USER` (default `root`) and `DB_PASSWORD`.

## Built with

| | |
|---|---|
| **Python** | Program logic and the menu-driven interface |
| **MySQL** (`mysql-connector-python`) | Voters, admins, nominees and vote counts |
| **Matplotlib** | Results pie charts |
| **Pillow** | Poster and nominee artwork |
| **tabulate** | Table output in the terminal |
| **CSV** | Voter suggestions |

## Files

| File | Purpose |
|---|---|
| `project.py` | The whole program |
| `schema.sql` | Database and sample data |
| `poster.png`, `song.jpg`, `video.jpg`, `album.jpg`, `ty.png` | Images shown during a session |
| `welcome.txt`, `instructions.txt`, `thankyou.txt` | Text shown at the start and end |

## Looking back

Things I'd do differently now:
- **Passwords are stored in plain text.** Today I'd hash them (for example with `bcrypt`), as I did in my later [Gamified Study Planner](https://github.com/akshaya-codes/gamified-study-planner).
- **Every function opens its own database connection.** A single shared connection would be simpler and faster.
- **One vote per category is enforced per session, not per account.** Storing votes in their own table would stop a voter from signing in again and voting twice.

---

Created by **Akshaya Rajan** as a Grade 12 Computer Science project.
