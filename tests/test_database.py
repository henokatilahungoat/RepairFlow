import sqlite3
import unittest
from pathlib import Path


class TestDatabase(unittest.TestCase):

    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.db.execute("PRAGMA foreign_keys = ON")

        schema = Path(__file__).resolve().parents[1] / "database" / "schema.sql"

        with open(schema) as file:
            self.db.executescript(file.read())

    def tearDown(self):
        self.db.close()

    def test_tables_exist(self):
        tables = self.db.execute("""
            SELECT name FROM sqlite_master
            WHERE type = 'table'
        """).fetchall()

        self.assertEqual(len(tables), 7)

    def test_negative_inventory(self):
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("""
                INSERT INTO inventory
                (part_name, sku, manufacturer, quantity, unit_cost_cents)
                VALUES ('iPhone Screen', 'APL-001', 'Apple', -5, 10000)
            """)


if __name__ == "__main__":
    unittest.main()