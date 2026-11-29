import datetime 
import load
from pathlib import Path

def pct_change(old, new):
    if old == 0 or old is None:
        return None
    if new is None:
        return None
    v = round((new - old) / old * 100, 1)
    return v

    
def monday(day):
    try:
        d = datetime.date.fromisoformat(day[:10])
    except ValueError:
        return None
    start = d - datetime.timedelta(days=d.weekday())
    return str(start)
  
def week_totals(daily):
    out = {}
    for day, burn in daily.items():
        d = monday(day)
        out[d] = out.get(d, 0) + burn    
    return out 

def week_over_week(daily, today):
    weeks = week_totals(daily)
    full = []
    for m in weeks:
        d = datetime.date.fromisoformat(m[:10])
        if d + datetime.timedelta(days=7) <= today:
            full.append(m)
    full.sort()
    if len(full) < 2: 
        return None
    return pct_change(weeks[full[-2]], weeks[full[-1]])

def headline(label, change):
    if change is None: 
        return f'{label}: not enough data'
    if abs(change) <= 1:
        return f'{label}: flat {change:+.1f}% week over week'
    if change > 0:
        return f'{label}: up {abs(change):}% week over week'
    if change < 0:
            return f'{label}: down {abs(change):}% week over week'


if __name__ == '__main__':
    here = Path(__file__).parent.parent
    rows = load.load_csv(here / 'results' / 'daily_burn.csv')
    burn = load.column(rows, 'eth_burned')
    today = datetime.date.today()
    change = week_over_week(burn, today)
    print(headline('ETH burned', change))
    rows = load.load_csv(here / 'results' / 'daily_activity.csv')
    burn = load.column(rows, 'avg_base_fee_gwei')
    today = datetime.date.today()
    change = week_over_week(burn, today)
    print(headline('Base fee', change))