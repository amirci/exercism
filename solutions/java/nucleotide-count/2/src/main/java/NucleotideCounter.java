import java.util.HashMap;
import java.util.Map;

class NucleotideCounter {
    private final Map<Character, Integer> counts;

    NucleotideCounter(String sequence) {
        var frequencies = new HashMap<>(Map.of('A', 0, 'C', 0, 'G', 0, 'T', 0));
        for (var nucleotide : sequence.toCharArray()) {
            if (!frequencies.containsKey(nucleotide)) {
                throw new IllegalArgumentException("Invalid nucleotide: " + nucleotide);
            }
            frequencies.merge(nucleotide, 1, Integer::sum);
        }
        counts = Map.copyOf(frequencies);
    }

    Map<Character, Integer> nucleotideCounts() {
        return counts;
    }
}
