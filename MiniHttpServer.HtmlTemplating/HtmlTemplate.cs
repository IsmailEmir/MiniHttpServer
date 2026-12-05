using System.Collections;
using System.Globalization;
using System.Net;
using System.Text;
using System.Text.RegularExpressions;

namespace Templater;

public class HtmlTemplate : IHtmlTemplateRenderer
{
    // A private-use character prevents inserted data containing ${...}, $if(...),
    // etc. from being interpreted by later template-processing passes.
    private const string DollarPlaceholder = "\uE000";

    public string RenderFromString(string htmlTemplate, object dataModel)
    {
        if (dataModel == null) return htmlTemplate;

        var dt = dataModel.GetType();

        if (dt == typeof(string) || dt == typeof(int) || dt == typeof(double) ||
            dt == typeof(bool) || dt == typeof(float) || dt == typeof(decimal))
            return Regex.Replace(htmlTemplate, @"\$\{([^}]+)\}", _ => EncodeValue(dataModel));

        var result = htmlTemplate;

        result = ProcessForeachBlocks(result, dataModel);
        result = ProcessIfBlocks(result, dataModel);
        result = ReplaceVariableCore(result, dataModel, null);

        // Restore literal dollar signs only after every template-processing pass.
        // This keeps inserted values from being mistaken for template directives.
        return result.Replace(DollarPlaceholder, "$", StringComparison.Ordinal);
    }

    public string RenderFromFile(string filePath, object dataModel)
    {
        if (!File.Exists(filePath))
            throw new FileNotFoundException("Шаблон не найден", filePath);
        var template = File.ReadAllText(filePath);
        return RenderFromString(template, dataModel);
    }

    public string RenderToFile(string inputFilePath, string outputFilePath, object dataModel)
    {
        var result = RenderFromFile(inputFilePath, dataModel);
        File.WriteAllText(outputFilePath, result);
        return result;
    }

    #region Задача 4: Условия $if / $else / $endif

    private static string ProcessIfBlocks(string template, object dataModel,
        Dictionary<string, object>? overrides = null)
    {
        var result = template;
        int ifIndex;

        while ((ifIndex = result.IndexOf("$if(")) >= 0)
        {
            var endifIndex = FindMatchingEndIf(result, ifIndex);
            if (endifIndex < 0) break;

            var condStart = ifIndex + 4;
            var condEnd = result.IndexOf(')', condStart);
            if (condEnd < 0) break;
            var condition = result.Substring(condStart, condEnd - condStart).Trim();

            var elseIndex = FindElseIndex(result, condEnd + 1, endifIndex);
            var hasElse = elseIndex >= 0 && elseIndex < endifIndex;

            var conditionMet = EvaluateCondition(condition, dataModel, overrides);

            string selectedContent;

            if (hasElse)
            {
                var ifContent = result.Substring(condEnd + 1, elseIndex - condEnd - 1);
                var elseContent = result.Substring(elseIndex + 5, endifIndex - elseIndex - 5);
                selectedContent = conditionMet
                    ? ProcessIfBlocks(ifContent, dataModel, overrides)
                    : ProcessIfBlocks(elseContent, dataModel, overrides);
            }
            else
            {
                var ifContent = result.Substring(condEnd + 1, endifIndex - condEnd - 1);
                selectedContent = conditionMet
                    ? ProcessIfBlocks(ifContent, dataModel, overrides)
                    : "";
            }

            result = result.Substring(0, ifIndex) + selectedContent + result.Substring(endifIndex + 6);
        }

        return result;
    }

    private static int FindMatchingEndIf(string template, int startIf)
    {
        var depth = 0;
        for (var i = startIf; i < template.Length; i++)
            if (i + 3 < template.Length && template.Substring(i, 4) == "$if(")
            {
                depth++;
            }
            else if (i + 5 < template.Length && template.Substring(i, 6) == "$endif")
            {
                depth--;
                if (depth == 0) return i;
            }

        return -1;
    }

    private static int FindElseIndex(string template, int start, int endIf)
    {
        var depth = 0;
        for (var i = start; i < endIf; i++)
            if (i + 3 < template.Length && template.Substring(i, 4) == "$if(") depth++;
            else if (i + 5 < template.Length && template.Substring(i, 6) == "$endif") depth--;
            else if (depth == 0 && i + 4 < template.Length && template.Substring(i, 5) == "$else")
                return i;
        return -1;
    }

    private static bool EvaluateCondition(string condition, object dataModel,
        Dictionary<string, object>? overrides = null)
    {
        if (!condition.Contains(">=") && !condition.Contains("<=") && !condition.Contains("!=") &&
            !condition.Contains("==") && !condition.Contains("<") && !condition.Contains(">"))
        {
            var val = GetPropertyValueFromChain(dataModel, condition, overrides);
            return val is bool b && b;
        }

        foreach (var op in new[] { ">=", "<=", "!=", "==", ">", "<" })
        {
            var idx = condition.IndexOf(op);
            if (idx > 0)
            {
                var left = condition.Substring(0, idx).Trim();
                var right = condition.Substring(idx + op.Length).Trim();

                var leftVal = GetPropertyValueFromChain(dataModel, left, overrides);
                var rightVal = ParseLiteral(right);

                if (leftVal == null) return false;

                switch (op)
                {
                    case ">": return CompareValues(leftVal, rightVal) > 0;
                    case "<": return CompareValues(leftVal, rightVal) < 0;
                    case ">=": return CompareValues(leftVal, rightVal) >= 0;
                    case "<=": return CompareValues(leftVal, rightVal) <= 0;
                    case "==": return Equals(leftVal, rightVal);
                    case "!=": return !Equals(leftVal, rightVal);
                }
            }
        }

        return false;
    }

    private static int CompareValues(object a, object b)
    {
        if (a is IComparable ca && b != null)
            return ca.CompareTo(b);
        return string.Compare(a?.ToString() ?? "", b?.ToString() ?? "", StringComparison.Ordinal);
    }

    private static object? GetPropertyValueFromChain(object dataModel, string chain,
        Dictionary<string, object>? overrides = null)
    {
        if (dataModel == null && (overrides == null || overrides.Count == 0)) return null;

        var parts = chain.Split('.');
        object? current;
        int startIndex;

        if (overrides != null && overrides.TryGetValue(parts[0], out var ov))
        {
            current = ov;
            startIndex = 1;
        }
        else
        {
            var firstProp = dataModel?.GetType().GetProperty(parts[0]);
            if (firstProp != null)
            {
                current = firstProp.GetValue(dataModel);
                startIndex = 1;
            }
            else
            {
                current = dataModel;
                startIndex = 1;
            }
        }

        for (var i = startIndex; i < parts.Length; i++)
        {
            if (current == null) return null;
            var prop = current.GetType().GetProperty(parts[i].Trim());
            if (prop == null) return null;
            current = prop.GetValue(current);
        }

        return current;
    }

    private static object ParseLiteral(string literal)
    {
        literal = literal.Trim();
        if (int.TryParse(literal, out var i)) return i;
        if (double.TryParse(literal, out var d)) return d;
        if (bool.TryParse(literal, out var bl)) return bl;
        return literal.Trim('"', '\'');
    }

    #endregion

    #region Задача 5: Циклы $foreach / $endfor

    private static string ProcessForeachBlocks(string template, object dataModel,
        Dictionary<string, object>? overrides = null)
    {
        var result = template;
        int foreachIndex;

        while ((foreachIndex = result.IndexOf("$foreach(")) >= 0)
        {
            var endforIndex = FindMatchingEndFor(result, foreachIndex);
            if (endforIndex < 0) break;

            var specStart = foreachIndex + 9;
            var closeParen = result.IndexOf(')', specStart);
            if (closeParen < 0) break;
            var spec = result.Substring(specStart, closeParen - specStart).Trim();

            var inIdx = spec.IndexOf(" in ");
            if (inIdx < 0) break;
            var varName = spec.Substring(0, inIdx).Trim().Replace("var ", "");
            var collectionExpr = spec.Substring(inIdx + 4).Trim();

            var collection = GetPropertyValueFromChain(dataModel, collectionExpr, overrides) as IEnumerable;
            if (collection == null)
            {
                result = result.Substring(0, foreachIndex) + result.Substring(endforIndex + 7);
                continue;
            }

            var loopContent = result.Substring(closeParen + 1, endforIndex - closeParen - 1);
            var sb = new StringBuilder();

            foreach (var item in collection)
            {
                // Preserve variables from outer loops so nested loops can resolve
                // expressions such as Outer.Children and ${Outer.Name}.
                var itemOverrides = overrides != null
                    ? new Dictionary<string, object>(overrides)
                    : new Dictionary<string, object>();
                itemOverrides[varName] = item!;

                var processed = loopContent;
                // Expand nested loops first. Each nested iteration receives the
                // complete scope, then evaluates its own conditions and variables.
                processed = ProcessForeachBlocks(processed, dataModel, itemOverrides);
                processed = ProcessIfBlocks(processed, dataModel, itemOverrides);
                processed = SubstituteVariablesWithOverrides(processed, dataModel, itemOverrides);
                sb.Append(processed);
            }

            result = result.Substring(0, foreachIndex) + sb + result.Substring(endforIndex + 7);
        }

        return result;
    }

    private static int FindMatchingEndFor(string template, int startForEach)
    {
        var depth = 0;
        for (var i = startForEach; i < template.Length; i++)
            if (i + 8 < template.Length && template.Substring(i, 9) == "$foreach(")
            {
                depth++;
            }
            else if (i + 6 < template.Length && template.Substring(i, 7) == "$endfor")
            {
                depth--;
                if (depth == 0) return i;
            }

        return -1;
    }

    private static string SubstituteVariablesWithOverrides(string template, object dataModel,
        Dictionary<string, object>? overrides)
    {
        if (dataModel == null && (overrides == null || overrides.Count == 0))
            return template;

        var dt = dataModel?.GetType();

        if (dt != null && (dt == typeof(string) || dt == typeof(int) || dt == typeof(double) ||
                           dt == typeof(float) || dt == typeof(bool) || dt == typeof(decimal)))
            return template.Replace("${dataModel}", EncodeValue(dataModel));

        return ReplaceVariableCore(template, dataModel, overrides);
    }

    private static string ReplaceVariableCore(string template, object? dataModel, Dictionary<string, object>? overrides)
    {
        var dt = dataModel?.GetType();
        var regex = new Regex(@"\$\{([^}]+)\}");
        var matches = regex.Matches(template);

        if (matches.Count == 0) return template;

        var result = new StringBuilder();
        var lastIndex = 0;

        foreach (Match match in matches)
        {
            result.Append(template, lastIndex, match.Index - lastIndex);

            var inner = match.Groups[1].Value.Trim();
            var parts = inner.Split('.');

            object root;
            int startIndex;

            if (overrides != null && overrides.TryGetValue(parts[0], out var ov))
            {
                root = ov;
                startIndex = 1;
            }
            else
            {
                if (parts.Length == 1)
                {
                    var prop = dt?.GetProperty(parts[0]);
                    result.Append(prop != null ? EncodeValue(prop.GetValue(dataModel)) : "");
                    lastIndex = match.Index + match.Length;
                    continue;
                }

                var firstProp = dt?.GetProperty(parts[0]);
                if (firstProp != null)
                    root = firstProp.GetValue(dataModel)!;
                else
                    root = dataModel!;
                startIndex = 1;
            }

            var current = root;
            var value = "";
            var found = true;
            for (var i = startIndex; i < parts.Length; i++)
            {
                if (current == null)
                {
                    value = "";
                    found = false;
                    break;
                }

                var prop = current.GetType().GetProperty(parts[i].Trim());
                if (prop == null)
                {
                    value = "";
                    found = false;
                    break;
                }

                current = prop.GetValue(current);
            }

            if (found && current != null) value = current.ToString() ?? "";
            result.Append(found ? EncodeValue(current) : value);

            lastIndex = match.Index + match.Length;
        }

        result.Append(template, lastIndex, template.Length - lastIndex);
        return result.ToString();
    }

    /// <summary>
    ///     Обычные значения автоматически экранируются для HTML.
    ///     Только явно помеченный HtmlSafeString вставляется как доверенная разметка.
    /// </summary>
    private static string EncodeValue(object? value)
    {
        if (value == null) return string.Empty;
        if (value is HtmlSafeString safe)
            return safe.Value.Replace("$", DollarPlaceholder, StringComparison.Ordinal);

        // Encode HTML normally, but temporarily shield dollar signs from the
        // remaining template passes. They are restored in RenderFromString.
        return WebUtility.HtmlEncode(Convert.ToString(value, CultureInfo.InvariantCulture) ?? string.Empty)
            .Replace("$", DollarPlaceholder, StringComparison.Ordinal);
    }

    #endregion
}