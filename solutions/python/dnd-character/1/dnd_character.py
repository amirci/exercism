"""Generate D&D characters using the standard ability score rules."""

from math import floor
from random import randint


class Character:
    """A character with six randomly generated abilities and hitpoints."""

    def __init__(self):
        self.strength = self.ability()
        self.dexterity = self.ability()
        self.constitution = self.ability()
        self.intelligence = self.ability()
        self.wisdom = self.ability()
        self.charisma = self.ability()
        self.hitpoints = 10 + modifier(self.constitution)

    def ability(self):
        """Roll four six-sided dice and sum the highest three."""
        rolls = sorted((randint(1, 6) for _ in range(4)), reverse=True)
        return sum(rolls[:3])


def modifier(value):
    """Return the ability modifier, rounding down as specified."""
    return floor((value - 10) / 2)
