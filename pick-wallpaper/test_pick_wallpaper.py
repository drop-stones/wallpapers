import tempfile
import unittest
from collections import Counter
from datetime import datetime
from fractions import Fraction
from pathlib import Path

from pick_wallpaper import SEASONS, choose, pick, season_of, seasonal_share


def images(prefix, count):
    return {f"{prefix}{i}" for i in range(count)}


class SeasonTest(unittest.TestCase):
    def test_every_month(self):
        seasons = [season_of(datetime(2027, m, 1)) for m in range(1, 13)]
        expected = ["winter"] * 2 + ["spring"] * 3 + ["summer"] * 3
        self.assertEqual(seasons, expected + ["fall"] * 3 + ["winter"])


class ShareTest(unittest.TestCase):
    def test_half_when_there_are_enough_seasonal_images(self):
        self.assertEqual(seasonal_share(18, 29), Fraction(1, 2))
        self.assertEqual(seasonal_share(40, 10), Fraction(1, 2))

    def test_capped_when_there_are_few(self):
        self.assertEqual(seasonal_share(2, 52), Fraction(6, 58))

    def test_one_group_is_empty(self):
        self.assertEqual(seasonal_share(0, 5), 0)
        self.assertEqual(seasonal_share(5, 0), 1)


class ChooseTest(unittest.TestCase):
    def test_matches_the_share(self):
        shown = Counter(
            choose(images("s", 2), images("c", 52), hour)[0]
            for hour in range(5800)
        )
        self.assertEqual(shown["s"], 600)

    def test_never_repeats_in_a_row(self):
        for seasonal, common in [(18, 29), (2, 52), (0, 2), (0, 3), (4, 0)]:
            shown = [
                choose(images("s", seasonal), images("c", common), hour)
                for hour in range(5000)
            ]
            self.assertEqual(len(set(shown)), seasonal + common)
            for a, b in zip(shown, shown[1:]):
                self.assertNotEqual(a, b)

    def test_single_image(self):
        self.assertEqual(choose({"a"}, set(), 7), "a")


class PickTest(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name)
        for season in SEASONS:
            for period in ["day", "night"]:
                folder = self.root / season / period
                folder.mkdir(parents=True)
                for name in ["common1", "common2", season]:
                    (folder / f"{name}-{period}.jpg").touch()

    def test_only_shows_the_season_and_period(self):
        shown = {
            pick(self.root, "day", datetime(2027, 4, d, h))
            for d in range(1, 31)
            for h in range(24)
        }
        self.assertEqual(shown, set((self.root / "spring/day").iterdir()))

    def test_same_within_an_hour(self):
        self.assertEqual(
            pick(self.root, "night", datetime(2027, 1, 1, 20, 0)),
            pick(self.root, "night", datetime(2027, 1, 1, 20, 59)),
        )


if __name__ == "__main__":
    unittest.main()
