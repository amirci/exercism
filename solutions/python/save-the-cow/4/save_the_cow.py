"""Track guesses and outcomes in Save the Cow."""

from __future__ import annotations

from collections.abc import Callable
from enum import Enum, auto
from typing import TypeAlias


class GameStatus(Enum):
    """Possible outcomes of the game."""

    ONGOING = auto()
    WIN = auto()
    LOSE = auto()


class GameOverError(RuntimeError):
    """Raised when a guess is made after the game ends."""

    def __init__(self) -> None:
        super().__init__("You cannot guess after the game is over.")


GuessHandler: TypeAlias = Callable[..., "StateTransition"]

Guesses: TypeAlias = set[str]

StateTransition: TypeAlias = tuple[GuessHandler, GameStatus, int, Guesses]


def finished_state(_game: SaveTheCow, _letter: str) -> None:
    """Reject guesses once the game has finished."""
    raise GameOverError()


def ongoing_state(game: SaveTheCow, letter: str) -> StateTransition:
    """Return the next handler, status, count, and guesses without mutating the game."""
    failed = letter in game.guessed or letter not in game.word
    guessed = game.guessed | {letter}

    match failed, game.remaining_guesses:
        case True, 0:
            return finished_state, GameStatus.LOSE, 0, guessed
        case True, remaining:
            return ongoing_state, GameStatus.ONGOING, remaining - 1, guessed
        case False, remaining if set(game.word).issubset(guessed):
            return finished_state, GameStatus.WIN, remaining, guessed
        case _, remaining:
            return ongoing_state, GameStatus.ONGOING, remaining, guessed


class SaveTheCow:
    """Reveal a secret word while allowing ten failed guesses."""

    def __init__(self, word: str) -> None:
        self._word = word
        self._guessed: Guesses = set()
        self._status = GameStatus.ONGOING
        self._remaining_guesses = 9
        self._guess = ongoing_state

    def guess(self, letter: str) -> None:
        """Delegate a guess and apply the returned state values."""
        self._guess, self._status, self._remaining_guesses, self._guessed = self._guess(
            self, letter
        )

    @property
    def remaining_guesses(self) -> int:
        """Return the number of failed guesses still allowed."""
        return self._remaining_guesses

    @property
    def word(self) -> str:
        """Return the secret word."""
        return self._word

    @property
    def guessed(self) -> Guesses:
        """Return the letters guessed so far."""
        return self._guessed

    def get_masked_word(self) -> str:
        """Return the word with unguessed letters hidden."""
        return "".join(
            letter if letter in self._guessed else "_" for letter in self._word
        )

    def get_status(self) -> GameStatus:
        """Return the current game status."""
        return self._status
