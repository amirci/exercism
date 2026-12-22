"""Track guesses and outcomes in Save the Cow."""

from enum import Enum, auto


class GameStatus(Enum):
    """Possible outcomes of the game."""

    ONGOING = auto()
    WIN = auto()
    LOSE = auto()


class GameOverError(RuntimeError):
    """Raised when a guess is made after the game ends."""


class SaveTheCow:
    """Reveal a secret word while allowing ten failed guesses."""

    def __init__(self, word):
        self.word = word
        self.guessed = set()
        self.remaining_guesses = 9
        self.status = GameStatus.ONGOING

    def guess(self, letter):
        """Record a guess and update the game's outcome."""
        if self.status != GameStatus.ONGOING:
            raise GameOverError("You cannot guess after the game is over.")

        failed = letter in self.guessed or letter not in self.word
        self.guessed.add(letter)
        if failed:
            if self.remaining_guesses == 0:
                self.status = GameStatus.LOSE
            else:
                self.remaining_guesses -= 1
        elif set(self.word).issubset(self.guessed):
            self.status = GameStatus.WIN

    def get_masked_word(self):
        """Return the word with unguessed letters hidden."""
        return "".join(letter if letter in self.guessed else "_" for letter in self.word)

    def get_status(self):
        """Return the current game status."""
        return self.status
