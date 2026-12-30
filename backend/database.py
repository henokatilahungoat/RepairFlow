import sqlite3
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
DATABASE_PATH = BASE_DIR / "database" / "repairflow.db"
SCHEMA_PATH = BASE_DIR / "database" / "schema.sql"


def get_connection():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    connection.execute("PRAGMA foreign_keys = ON")
    return connection


def initialize_database():
    connection = get_connection()

    try:
        with open(SCHEMA_PATH) as file:
            connection.executescript(file.read())

        connection.commit()
        print("Database initialized successfully.")

    finally:
        connection.close()


if __name__ == "__main__":
    initialize_database()