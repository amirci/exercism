
object RunLengthEncoding {

    private val sameCharRepeated = Regex("""(.)\1+""")

    fun encode(input: String) = input.replace(sameCharRepeated, ::encodePart)

    private fun encodePart(match: MatchResult) = "${match.value.length}${match.value[0]}"

    fun decode(input: String) = input.replace(digitPair, ::decodePart)

    private val digitPair = Regex("""(\d+)+(\D)""")

    private fun decodePart(part: MatchResult): String {
        val (nbr, chr) = part.destructured
        val rpt = nbr.toInt()
        return chr.repeat(rpt)
    }
}
