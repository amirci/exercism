"""Truncate microblog posts to five user-perceived characters."""

import itertools
import unicodedata


def truncate(data: str) -> str:
    """Return up to five grapheme clusters, trimming trailing white space."""
    slices = itertools.islice(unicodedata.iter_graphemes(data), 5)

    return "".join(map(str, slices)).rstrip()
