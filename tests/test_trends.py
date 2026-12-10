import sys, pathlib, unittest
sys.path.insert(0, str(pathlib.Path(__file__).parent.parent / 'src'))    # so 'import trends' finds src/trends.py
import load
import trends

class TestTrends(unittest.TestCase):
    def test_pct_change_basic(self):
        self.assertEqual(trends.pct_change(100, 80), -20.0)

    def test_pct_change_from_zero(self):
        self.assertIsNone(trends.pct_change(0, 5))

    def test_to_number(self):
        self.assertIsNone(load.to_number(''))

    def test_headline(self):
        self.assertEqual(trends.headline('ETH burned', 0.4), 'ETH burned: flat +0.4% week over week')

    def test_week_totals(self):
        self.assertEqual(trends.week_totals({'2026-11-03': 10, '2026-11-04': 5}), {'2026-11-02': 15})

    def test_summary(self):
        self.assertEqual(load.summary([2,4,6]), {'min': 2, 'max': 6, 'avg': 4})