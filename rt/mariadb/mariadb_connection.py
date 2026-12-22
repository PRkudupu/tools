"""Read-only MariaDB connection test.
Install: python -m pip install PyMySQL==1.2.4
Configure DB_HOST, DB_PORT, DB_NAME, DB_USER, and DB_CA_CERT locally.
Never commit private connection settings or credentials.
"""
import os
from getpass import getpass
import pymysql

def main():
    with pymysql.connect(
        host=os.environ["DB_HOST"],
        port=int(os.getenv("DB_PORT", "3306")),
        database=os.environ["DB_NAME"],
        user=os.environ["DB_USER"],
        password=getpass("Database password: "),
        ssl_ca=os.environ["DB_CA_CERT"],
        ssl_verify_cert=True,
        ssl_verify_identity=True,
        connect_timeout=10,
    ) as conn:
        with conn.cursor() as cursor:
            cursor.execute("SELECT 1")
            print("Connected:", cursor.fetchone()[0])

if __name__ == "__main__":
    main()
