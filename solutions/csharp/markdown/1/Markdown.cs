using System.Text;
using System.Text.RegularExpressions;

public static class Markdown
{
    private static readonly Regex StrongPattern = new(@"__(.+)__");
    private static readonly Regex EmphasisPattern = new(@"_(.+)_");

    public static string Parse(string markdown)
    {
        var result = new StringBuilder();
        var inList = false;

        foreach (var line in markdown.Split('\n'))
        {
            var headingLevel = line.TakeWhile(character => character == '#').Count();
            if (headingLevel is > 0 and <= 6)
            {
                CloseListIfOpen(result, ref inList);
                result.Append(Wrap(line[(headingLevel + 1)..], $"h{headingLevel}"));
            }
            else if (line.StartsWith('*'))
            {
                if (!inList)
                {
                    result.Append("<ul>");
                    inList = true;
                }

                result.Append(Wrap(ParseInline(line[2..]), "li"));
            }
            else
            {
                CloseListIfOpen(result, ref inList);
                result.Append(Wrap(ParseInline(line), "p"));
            }
        }

        CloseListIfOpen(result, ref inList);
        return result.ToString();
    }

    private static string ParseInline(string text)
    {
        var withStrong = StrongPattern.Replace(text, "<strong>$1</strong>");
        return EmphasisPattern.Replace(withStrong, "<em>$1</em>");
    }

    private static void CloseListIfOpen(StringBuilder result, ref bool inList)
    {
        if (!inList)
        {
            return;
        }

        result.Append("</ul>");
        inList = false;
    }

    private static string Wrap(string text, string tag) => $"<{tag}>{text}</{tag}>";
}
