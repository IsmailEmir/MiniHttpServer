using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Cards")]
public sealed class Card
{
    public int Id { get; set; }
    public int CardNumber { get; set; }
    public string Title { get; set; } = string.Empty;
    public string? Subtitle { get; set; }
    public int? Cost { get; set; }
    public string? Arena { get; set; }
    public string? Rarity { get; set; }
    public bool Unique { get; set; }
    public DateTime? PublishedAt { get; set; }
    [NotMapped] public int TypeId { get; set; }
    [NotMapped] public ICollection<CardType> CardTypes { get; set; } = new List<CardType>();
}

[Table("CardAspects")]
public sealed class CardAspect
{
    public int Id { get; set; }
    public int CardId { get; set; }
    public int AspectId { get; set; }
}

[Table("Aspects")]
public sealed class Aspect
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    [NotMapped] public List<CardAspect> CardAspects { get; set; } = new();
}

[Table("CardTypes")]
public sealed class CardType
{
    public int Id { get; set; }
    public int CardId { get; set; }
    public int TypeId { get; set; }
}

[Table("CardExpansions")]
public sealed class CardExpansion
{
    public int Id { get; set; }
    public int CardId { get; set; }
    public int ExpansionId { get; set; }
}

[Table("Expansions")]
public sealed class Expansion
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
}

[Table("Types")]
public sealed class Type
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? Description { get; set; }
}