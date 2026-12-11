import datetime 
import load, trends
from pathlib import Path

def build_report(today):
    lines = []
    lines.append('# Ethereum this week')
    here = Path(__file__).parent.parent
    trend_rows = load.load_csv(here / 'results' / 'burn_trend.csv')
    last = trend_rows[-1]
    latest = last['day']
    lines.append(f'Data through {latest}')
    rows = load.load_csv(here / 'results' / 'daily_burn.csv')
    burn = load.column(rows, 'eth_burned')
    change = trends.week_over_week(burn, today)
    lines.append(trends.headline('ETH burned', change))
    rows = load.load_csv(here / 'results' / 'daily_activity.csv')
    burn = load.column(rows, 'avg_base_fee_gwei')
    change = trends.week_over_week(burn, today)
    lines.append(trends.headline('Base fee', change))
    rows = load.load_csv(here / 'results' / 'daily_activity.csv')
    burn = load.column(rows, 'pct_full')
    change = trends.week_over_week(burn, today)
    lines.append(trends.headline('Blocks Full', change))
    avg_30d = load.to_number(last['burn_30d'])
    lines.append(f'30-day average burn: {avg_30d:.1f} ETH a day')
    top_rows = load.load_csv(here / 'results' / 'top_contracts.csv')
    top = top_rows[0]
    address = top['to_address']
    count = top['tx_count']
    lines.append(f'Busiest contract: {address} ({count} transactions)')
    return '\n\n'.join(lines)

if __name__ == '__main__':
    here = Path(__file__).parent.parent
    today = datetime.date.today()
    text = build_report(today)
    (here / 'reports' / 'latest.md').write_text(text, encoding='utf-8')