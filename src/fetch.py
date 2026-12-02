import csv
from pathlib import Path

import pydata_google_auth
from google.cloud import bigquery

SCOPES = ["https://www.googleapis.com/auth/bigquery"]

PROJECT = "eth-onchain-515615"
ROOT = Path(__file__).parent.parent  

def read_sql(name):
    path = ROOT / 'sql' / f'{name}.sql'
    return path.read_text(encoding='utf-8')

def save_csv(rows, path):
    if not rows:
        return 0
    with open(path, 'w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    return len(rows)


def run_query(sql):
    creds = pydata_google_auth.get_user_credentials(SCOPES)
    client = bigquery.Client(project=PROJECT, credentials=creds)
    job = client.query(sql)
    rows = job.result()
    out = []
    for row in rows:
        out.append(dict(row.items()))
    return out

def refresh():
    for sql_file in sorted((ROOT / 'sql').glob('*.sql')):
        name = sql_file.stem
        sql = read_sql(name)
        rows = run_query(sql)
        path = ROOT / 'results' / f'{name}.csv'
        save = save_csv(rows, path)
        print(f'{name}: {len(rows)} rows')

if __name__ == '__main__':
    refresh()
