import java.util.Map;
import java.util.function.IntPredicate;
import java.util.stream.Collectors;

class NucleotideCounter {
    private final Map<Character, Integer> counts;

    NucleotideCounter(String sequence) {

        requireValidSequence(sequence);

        var frequencies = emptyCounter() ;

        for (var nucleotide : sequence.toCharArray()) {
            frequencies.merge(nucleotide, 1, Integer::sum);
        }

        counts = Map.copyOf(frequencies);
    }

    Map<Character, Integer> nucleotideCounts() {
        return counts;
    }

    private static final String VALID_NUCLEOTIDES = "ACGT";

    private static Map<Character, Integer> emptyCounter() {
        return VALID_NUCLEOTIDES.chars()
                .mapToObj(nucleotide -> (char) nucleotide)
                .collect(Collectors.toMap(nucleotide -> nucleotide, nucleotide -> 0));
    }

    private static void requireValidSequence(String sequence) {
        if (sequence.chars().anyMatch(NucleotideCounter::isInvalidNucleotide)) {
            throw new IllegalArgumentException("Sequence contains an invalid nucleotide");
        }
    }

    private static boolean isInvalidNucleotide(int nucleotide) {
        return VALID_NUCLEOTIDES.indexOf(nucleotide) == -1;
    }
}
