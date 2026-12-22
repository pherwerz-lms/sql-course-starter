"""Makes shop.db, the practice shop of the course, from shop.sql.

    python3 make_shop.py

If shop.db is there already, it is made new. So you can always go back to the beginning.
"""

import os
import sqlite3

if os.path.exists("shop.db"):
    os.remove("shop.db")

with open("shop.sql", encoding="utf-8") as file:
    script = file.read()

db = sqlite3.connect("shop.db")
db.executescript(script)
db.close()
print("shop.db is ready")
