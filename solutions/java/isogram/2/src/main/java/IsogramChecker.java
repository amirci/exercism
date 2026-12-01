import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

class IsogramChecker {

    boolean isIsogram(String phrase) {
        var letters = new HashSet<>();

        return phrase.toLowerCase(Locale.ROOT)
            .chars()
            .filter(Character::isLetter)
            .allMatch(letters::add);
    }

}
