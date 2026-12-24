"""Generate D&D characters using the standard ability score rules."""

from math import floor
from random import randint


class Character:
    """A character with six randomly generated abilities and hit points."""

    def __init__(self):
        self._initialize_abilities()
        self.hitpoints = 10 + modifier(self.constitution)

    def _initialize_abilities(self) -> None:
        (
            self.strength,
            self.dexterity,
            self.constitution,
            self.intelligence,
            self.wisdom,
            self.charisma,
        ) = self._generate_abilities()

    def _generate_abilities(self) -> tuple[int, int, int, int, int, int]:
        return (self.ability() for value in range(6))

    def ability(self):
        """Roll four six-sided dice and sum the highest three."""
        rolls = sorted((randint(1, 6) for _ in range(4)), reverse=True)
        return sum(rolls[:3])


def modifier(value):
    """Return the ability modifier, rounding down as specified."""
    return floor((value - 10) / 2)
