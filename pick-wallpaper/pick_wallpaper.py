"""Print the wallpaper to show at a given time.

The choice depends only on the images, the time and the period, so nothing is
stored between runs and every caller gets the same answer.
"""

import argparse
import math
import random
from datetime import datetime
from fractions import Fraction
from pathlib import Path

# Meteorological seasons: winter is December to February
SEASONS = ["winter", "spring", "summer", "fall"]

# Seasonal images fill half of the hours, unless there are so few of them that
# each would be shown more than MAX_WEIGHT times as often as a common image.
SEASONAL_SHARE = Fraction(1, 2)
MAX_WEIGHT = 3


def season_of(time):
    return SEASONS[time.month % 12 // 3]


def seasonal_share(seasonal, common):
    """Fraction of the hours that shows a seasonal image."""
    if not seasonal:
        return Fraction(0)
    if not common:
        return Fraction(1)
    capped = Fraction(MAX_WEIGHT * seasonal, MAX_WEIGHT * seasonal + common)
    return min(SEASONAL_SHARE, capped)


def shuffled(images, seed):
    images = sorted(images)
    # Two images always alternate
    if len(images) > 2:
        random.Random(seed).shuffle(images)
    return images


def deal(images, group, index):
    """Image at `index` when every image is shown once per round."""
    number, position = divmod(index, len(images))
    current = shuffled(images, f"{group}-{number}")
    previous = shuffled(images, f"{group}-{number - 1}")
    # Do not repeat an image across rounds. Swapping the first two keeps the
    # last one, which the next round compares with.
    if len(images) > 2 and current[0] == previous[-1]:
        current[0], current[1] = current[1], current[0]
    return current[position]


def choose(seasonal, common, hour):
    """Image for an hour, counted from the epoch."""
    share = seasonal_share(len(seasonal), len(common))
    before = math.floor(hour * share)
    if math.floor((hour + 1) * share) > before:
        return deal(seasonal, "seasonal", before)
    return deal(common, "common", hour - before)


def pick(root, period, time):
    names = {
        season: {path.name for path in (root / season / period).iterdir()}
        for season in SEASONS
    }
    season = season_of(time)
    # An image in every season is a common one
    common = set.intersection(*names.values())
    seasonal = names[season] - common
    if not common and not seasonal:
        raise SystemExit(f"no wallpapers in {root / season / period}")
    hour = int(time.timestamp()) // 3600
    return root / season / period / choose(seasonal, common, hour)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path, help="the wallpapers package")
    parser.add_argument("period", choices=["day", "night"])
    parser.add_argument(
        "--at",
        type=datetime.fromisoformat,
        default=datetime.now(),
        help="ISO 8601 time (default: now)",
    )
    args = parser.parse_args()
    print(pick(args.root, args.period, args.at))


if __name__ == "__main__":
    main()
