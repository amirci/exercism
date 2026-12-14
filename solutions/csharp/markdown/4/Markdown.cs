using System.Text.RegularExpressions;
using ParseState = (ContainerBlock Root, UnorderedListBlock? ActiveList);

internal abstract record Block;
internal record ContainerBlock(List<Block> Children) : Block;
internal sealed record UnorderedListBlock(List<Block> Children) : ContainerBlock(Children);
internal sealed record HeaderBlock(int Level, string Text) : Block;
internal sealed record ParagraphBlock(string Text) : Block;
internal sealed record ListItemBlock(string Text) : Block;

public static class Markdown
{
    private static readonly Regex StrongPattern = new(@"__(.+)__");
    private static readonly Regex EmphasisPattern = new(@"_(.+)_");

    public static string Parse(string markdown)
    {
        ParseState initialState = (new ContainerBlock([]), null);

        var root = markdown
            .Split('\n')
            .Select(ParseBlock)
            .Aggregate(initialState, AddBlock)
            .Root;

        return Render(root);
    }

    private static ParseState AddBlock(ParseState state, Block block) => block switch
    {
        ListItemBlock item when state.ActiveList is { } list => AddListItem(state, list, item),
        ListItemBlock item => StartList(state, item),
        _ => AddRootBlock(state, block)
    };

    private static ParseState AddListItem(ParseState state, UnorderedListBlock list, ListItemBlock item)
    {
        list.Children.Add(item);
        return state;
    }

    private static ParseState StartList(ParseState state, ListItemBlock item)
    {
        var list = new UnorderedListBlock([item]);
        state.Root.Children.Add(list);
        return (state.Root, list);
    }

    private static ParseState AddRootBlock(ParseState state, Block block)
    {
        state.Root.Children.Add(block);
        return (state.Root, null);
    }

    private static string Render(Block block) => block switch
    {
        UnorderedListBlock list => CreateTag(string.Concat(list.Children.Select(Render)), "ul"),
        ContainerBlock container => string.Concat(container.Children.Select(Render)),
        HeaderBlock header => CreateTag(header.Text, $"h{header.Level}"),
        ParagraphBlock paragraph => CreateTag(ParseInline(paragraph.Text), "p"),
        ListItemBlock item => CreateTag(ParseInline(item.Text), "li"),
        _ => throw new ArgumentOutOfRangeException(nameof(block))
    };

    private static Block ParseBlock(string line) =>
        ParseHeader(line) ?? ParseListItem(line) ?? ParseParagraph(line);

    private static Block? ParseHeader(string line)
    {
        var level = line.TakeWhile(character => character == '#').Count();
        return level is > 0 and <= 6
            ? new HeaderBlock(level, line[(level + 1)..])
            : null;
    }

    private static Block? ParseListItem(string line) =>
        line.StartsWith('*') ? new ListItemBlock(line[2..]) : null;

    private static ParagraphBlock ParseParagraph(string line) => new(line);

    private static string ParseInline(string text)
    {
        var withStrong = StrongPattern.Replace(text, "<strong>$1</strong>");
        return EmphasisPattern.Replace(withStrong, "<em>$1</em>");
    }

    private static string CreateTag(string text, string tag) => $"<{tag}>{text}</{tag}>";
}
