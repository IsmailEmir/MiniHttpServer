using System.Globalization;
using System.Net;
using System.Text.RegularExpressions;
using ORM;

namespace MiniHttpServer.Controllers;

/// <summary>
///     Плитка карточки для серверного рендеринга wwwroot/index.html.
///     Правила имени, alt и CSS-класса повторяют renderGrid (wwwroot/js/views.js).
///     Свойства содержат обычный текст. HtmlTemplate экранирует их при подстановке в HTML.
/// </summary>
public sealed class CardTileViewModel
{
    public string Id { get; init; } = string.Empty;
    public string Name { get; init; } = string.Empty;
    public string Alt { get; init; } = string.Empty;
    public string ImageUrl { get; init; } = string.Empty;
    public string ImageClass { get; init; } = "card__image";

    public static CardTileViewModel From(CardApiDto card)
    {
        ArgumentNullException.ThrowIfNull(card);

        var name = PlainText(card.Title);
        var alt = string.IsNullOrEmpty(card.Subtitle) ? name : $"{name} - {card.Subtitle}";

        return new CardTileViewModel
        {
            Id = card.Id.ToString(CultureInfo.InvariantCulture),
            Name = name,
            Alt = alt,
            ImageUrl = SafeImageUrl(card.CardImageUrl),
            ImageClass = IsPortrait(card.Types) ? "card__image card__image--portrait" : "card__image"
        };
    }

    // Как categoryOf() в catalog.js: все, что не Leader и не Base, считается портретной карточкой.
    private static bool IsPortrait(string[]? types)
    {
        foreach (var type in types ?? Array.Empty<string>())
        {
            var normalized = (type ?? string.Empty).Trim().ToLowerInvariant();
            if (normalized is "leader" or "leaders" or "base" or "bases")
                return false;
        }

        return true;
    }

    // Название может содержать разрешённый HTML (titleHtml), для alt и aria-label нужен чистый текст.
    private static string PlainText(string? html)
    {
        var withoutTags = Regex.Replace(html ?? string.Empty, "<[^>]*>", string.Empty);
        return WebUtility.HtmlDecode(withoutTags).Trim();
    }

    private static string SafeImageUrl(string? value)
    {
        if (!Uri.TryCreate(value, UriKind.Absolute, out var uri))
            return string.Empty;

        return uri.Scheme is "http" or "https" ? uri.AbsoluteUri : string.Empty;
    }
}