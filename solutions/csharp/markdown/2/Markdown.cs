using System.Text;
using System.Text.RegularExpressions;
using ParseState = (System.Text.StringBuilder Output, bool InList);

internal abstract record Block;
internal sealed record HeaderBlock(int Level, string Text) : Block;
internal sealed record ListItemBlock(string Text) : Block;
internal sealed record ParagraphBlock(string Text) : Block;
internal sealed record Header(int Level, string Text);
internal sealed record ListItem(string Text);

public static class Markdown
{
    private delegate T? Parser<T>(string input) where T : class;

    private static readonly Regex StrongPattern = new(@"__(.+)__");
    private static readonly Regex EmphasisPattern = new(@"_(.+)_");

    private static readonly Parser<Block> ParseBlock = Or(
        Select(ParseHeader, header => (Block)new HeaderBlock(header.Level, header.Text)),
        Or(
            Select(ParseListItem, item => (Block)new ListItemBlock(item.Text)),
            Select(ParseParagraph, paragraph => (Block)new ParagraphBlock(paragraph))));

    public static string Parse(string markdown)
    {
        var state = markdown
            .Split('\n')
            .Aggregate(new ParseState(new StringBuilder(), false), AppendLine);

        CloseListIfOpen(state.Output, state.InList);
        return state.Output.ToString();
    }

    private static ParseState AppendLine(ParseState state, string line)
    {
        var inList = state.InList;

        switch (ParseBlock(line))
        {
            case HeaderBlock header:
                inList = CloseListIfOpen(state.Output, inList);
                state.Output.Append(Wrap(header.Text, $"h{header.Level}"));
                break;
            case ListItemBlock item:
                if (!inList)
                {
                    state.Output.Append("<ul>");
                    inList = true;
                }

                state.Output.Append(Wrap(ParseInline(item.Text), "li"));
                break;
            case ParagraphBlock paragraph:
                inList = CloseListIfOpen(state.Output, inList);
                state.Output.Append(Wrap(ParseInline(paragraph.Text), "p"));
                break;
        }

        return (state.Output, inList);
    }

    private static Parser<T> Or<T>(Parser<T> first, Parser<T> second) where T : class =>
        input => first(input) ?? second(input);

    private static Parser<TResult> Select<TSource, TResult>(
        Parser<TSource> parser,
        Func<TSource, TResult> selector)
        where TSource : class
        where TResult : class =>
        input => parser(input) is { } result ? selector(result) : null;

    private static Header? ParseHeader(string line)
    {
        var level = line.TakeWhile(character => character == '#').Count();
        return level is > 0 and <= 6
            ? new Header(level, line[(level + 1)..])
            : null;
    }

    private static ListItem? ParseListItem(string line) =>
        line.StartsWith('*') ? new ListItem(line[2..]) : null;

    private static string? ParseParagraph(string line) => line;

    private static string ParseInline(string text)
    {
        var withStrong = StrongPattern.Replace(text, "<strong>$1</strong>");
        return EmphasisPattern.Replace(withStrong, "<em>$1</em>");
    }

    private static bool CloseListIfOpen(StringBuilder result, bool inList)
    {
        if (!inList)
        {
            return false;
        }

        result.Append("</ul>");
        return false;
    }

    private static string Wrap(string text, string tag) => $"<{tag}>{text}</{tag}>";
}
