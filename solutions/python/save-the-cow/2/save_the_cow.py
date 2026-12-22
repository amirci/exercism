"""Track guesses and outcomes in Save the Cow."""

from dataclasses import dataclass
from enum import Enum, auto


class GameStatus(Enum):
    """Possible outcomes of the game."""

    ONGOING = auto()
    WIN = auto()
    LOSE = auto()


class GameOverError(RuntimeError):
    """Raised when a guess is made after the game ends."""


@dataclass(frozen=True)
class FinishedState:
    """Preserve the final outcome and reject further guesses."""

    status: GameStatus
    remaining_guesses: int

    def guess(self, game, letter):
        """Reject guesses once the game has finished."""
        raise GameOverError("You cannot guess after the game is over.")


@dataclass(frozen=True)
class OngoingState:
    """Track the remaining failures and determine the next state."""

    remaining_guesses: int = 9
    status = GameStatus.ONGOING

    def guess(self, game, letter):
        """Record a guess and return the resulting state."""
        failed = letter in game.guessed or letter not in game.word
        game.guessed.add(letter)

        match failed, self.remaining_guesses:
            case True, 0:
                return FinishedState(GameStatus.LOSE, 0)
            case True, remaining:
                return OngoingState(remaining - 1)
            case False, remaining if set(game.word).issubset(game.guessed):
                return FinishedState(GameStatus.WIN, remaining)
            case _:
                return self


class SaveTheCow:
    """Reveal a secret word while allowing ten failed guesses."""

    def __init__(self, word):
        self.word = word
        self.guessed = set()
        self._state = OngoingState()

    @property
    def remaining_guesses(self):
        """Return the remaining count stored in the current state."""
        return self._state.remaining_guesses

    def guess(self, letter):
        """Delegate a guess and transition to the returned state."""
        self._state = self._state.guess(self, letter)

    def get_masked_word(self):
        """Return the word with unguessed letters hidden."""
        return "".join(letter if letter in self.guessed else "_" for letter in self.word)

    def get_status(self):
        """Return the current game status."""
        return self._state.status
