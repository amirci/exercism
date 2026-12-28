import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

class Scrabble {
    private static final Map<String, Integer> SCORES_BY_LETTER_GROUP = Map.of(
            "AEIOULNRST", 1,
            "DG", 2,
            "BCMP", 3,
            "FHVWY", 4,
            "K", 5,
            "JX", 8,
            "QZ", 10);

    private static final Map<Character, Integer> LETTER_SCORES = SCORES_BY_LETTER_GROUP.entrySet().stream()
            .flatMap(Scrabble::expandLetterGroup)
            .collect(Collectors.toUnmodifiableMap(Map.Entry::getKey, Map.Entry::getValue));

    private final int score;

    private static Stream<Map.Entry<Character, Integer>> expandLetterGroup(
            Map.Entry<String, Integer> letterGroup) {
        return letterGroup.getKey().chars()
                .mapToObj(letter -> Map.entry((char) letter, letterGroup.getValue()));
    }

    Scrabble(String word) {
        score = word.chars().map(Scrabble::letterScore).sum();
    }

    private static int letterScore(int letter) {
        return LETTER_SCORES.getOrDefault(Character.toUpperCase((char) letter), 0);
    }

    int getScore() {
        return score;
    }
}
