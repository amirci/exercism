class Scrabble {
    private final int score;

    Scrabble(String word) {
        score = word.chars().map(Scrabble::letterScore).sum();
    }

    private static int letterScore(int letter) {
        return switch (Character.toUpperCase((char) letter)) {
            case 'A', 'E', 'I', 'O', 'U', 'L', 'N', 'R', 'S', 'T' -> 1;
            case 'D', 'G' -> 2;
            case 'B', 'C', 'M', 'P' -> 3;
            case 'F', 'H', 'V', 'W', 'Y' -> 4;
            case 'K' -> 5;
            case 'J', 'X' -> 8;
            case 'Q', 'Z' -> 10;
            default -> 0;
        };
    }

    int getScore() {
        return score;
    }
}
