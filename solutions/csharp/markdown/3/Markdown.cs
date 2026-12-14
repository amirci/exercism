using System.Text;
using System.Text.RegularExpressions;

internal abstract record Block;
internal sealed record HeaderBlock(int Level, string Text) : Block;
internal sealed record ParagraphBlock(string Text) : Block;
internal sealed record ListItemBlock(string Text) : Block;
internal sealed record UnorderedListBlock(IReadOnlyList<string> Items) : Block;

public static class Markdown
{
    private delegate T? Parser<T>(string input) where T : class;

    public static string Parse(string markdown)
    {
        var blocks = markdown
            .Split('\n')
            .Select(ParseBlock)
            .OfType<Block>()
            .Aggregate(new List<Block>(), AddBlock)
            .Select(GenerateTagInfo)
            .Select(info => CreateTag(info.Content, info.Tag));

        return string.Concat(blocks);
    }

    private static readonly Regex StrongPattern = new(@"__(.+)__");
    private static readonly Regex EmphasisPattern = new(@"_(.+)_");

    private static Block? ParseBlock(string line) =>
        ParseHeader(line) ?? ParseListItem(line) ?? ParseParagraph(line);

    private static List<Block> AddBlock(List<Block> blocks, Block parsedBlock)
    {
        var previousBlock = blocks.LastOrDefault();
        var block = GroupListItem(parsedBlock, previousBlock);

        if (parsedBlock is ListItemBlock && previousBlock is UnorderedListBlock)
        {
            blocks[^1] = block;
        }
        else
        {
            blocks.Add(block);
        }

        return blocks;
    }

    private static Block GroupListItem(Block block, Block? previousBlock) =>
        (block, previousBlock) switch
        {
            (ListItemBlock item, UnorderedListBlock list) =>
                list with { Items = [.. list.Items, item.Text] },
            (ListItemBlock item, _) => new UnorderedListBlock([item.Text]),
            _ => block
        };

    private static (string Content, string Tag) GenerateTagInfo(Block block) => block switch
    {
        HeaderBlock header => (header.Text, $"h{header.Level}"),
        ParagraphBlock paragraph => (ParseInline(paragraph.Text), "p"),
        UnorderedListBlock list => (
            string.Concat(list.Items.Select(item => CreateTag(ParseInline(item), "li"))),
            "ul"),
        _ => throw new ArgumentOutOfRangeException(nameof(block))
    };

    private static Block? ParseHeader(string line)
    {
        var level = line.TakeWhile(character => character == '#').Count();
        return level is > 0 and <= 6
            ? new HeaderBlock(level, line[(level + 1)..])
            : null;
    }

    private static Block? ParseListItem(string line) =>
        line.StartsWith('*') ? new ListItemBlock(line[2..]) : null;

    private static Block? ParseParagraph(string line) => new ParagraphBlock(line);

    private static string ParseInline(string text)
    {
        var withStrong = StrongPattern.Replace(text, "<strong>$1</strong>");
        return EmphasisPattern.Replace(withStrong, "<em>$1</em>");
    }

    private static string CreateTag(string text, string tag) => $"<{tag}>{text}</{tag}>";
}
