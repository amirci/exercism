import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.stream.Collectors;

class ParallelLetterFrequency {

    private final String[] texts;

    ParallelLetterFrequency(String[] texts) {
        this.texts = texts.clone();
    }

    Map<Character, Integer> countLetters() {
        return Arrays.stream(texts)
            .parallel()
            .map(ParallelLetterFrequency::countText)
            .collect(HashMap::new,
                (totals, partial) -> partial.forEach((letter, count) -> totals.merge(letter, count, Integer::sum)),
                (left, right) -> right.forEach((letter, count) -> left.merge(letter, count, Integer::sum)));
    }

    private static Map<Character, Integer> countText(String text) {
        return text.chars()
            .filter(Character::isLetter)
            .map(Character::toLowerCase)
            .mapToObj(letter -> (char) letter)
            .collect(Collectors.toMap(letter -> letter, letter -> 1, Integer::sum));
    }
}
