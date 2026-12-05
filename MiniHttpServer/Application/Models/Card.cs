using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Cards")]
public class Card
{
    public int Id { get; set; }

    public int CardNumber { get; set; }

    [Required(ErrorMessage = "Title is required")]
    [MaxLength(200, ErrorMessage = "Title cannot exceed 200 characters")]
    public string Title { get; set; } = string.Empty;

    [MaxLength(200, ErrorMessage = "Subtitle cannot exceed 200 characters")]
    public string? Subtitle { get; set; }

    [Required(ErrorMessage = "Artist is required")]
    [MaxLength(100, ErrorMessage = "Artist cannot exceed 100 characters")]
    public string Artist { get; set; } = string.Empty;

    [Range(0, int.MaxValue, ErrorMessage = "Cost must be non-negative")]
    public int? Cost { get; set; }

    [Range(0, int.MaxValue, ErrorMessage = "Hp must be non-negative")]
    public int? Hp { get; set; }

    [Range(0, int.MaxValue, ErrorMessage = "Power must be non-negative")]
    public int? Power { get; set; }

    public bool Unique { get; set; }

    public bool Hyperspace { get; set; }

    public bool Showcase { get; set; }

    [Required(ErrorMessage = "CardUid is required")]
    [MaxLength(50, ErrorMessage = "CardUid cannot exceed 50 characters")]
    public string CardUid { get; set; } = string.Empty;

    [MaxLength(20, ErrorMessage = "SerialCode cannot exceed 20 characters")]
    public string SerialCode { get; set; } = string.Empty;

    public bool HasFoil { get; set; }

    [Range(1, int.MaxValue, ErrorMessage = "CardCount must be at least 1")]
    public int CardCount { get; set; }

    public string? Text { get; set; }

    public string? TextStyled { get; set; }

    public string? DeployBox { get; set; }

    public string? DeployBoxStyled { get; set; }

    public string? EpicAction { get; set; }

    public string? EpicActionStyled { get; set; }

    [MaxLength(60, ErrorMessage = "Rarity cannot exceed 60 characters")]
    public string? Rarity { get; set; }

    [MaxLength(60, ErrorMessage = "Arena cannot exceed 60 characters")]
    public string? Arena { get; set; }

    [Range(0, int.MaxValue, ErrorMessage = "UpgradePower must be non-negative")]
    public int? UpgradePower { get; set; }

    [Range(0, int.MaxValue, ErrorMessage = "UpgradeHp must be non-negative")]
    public int? UpgradeHp { get; set; }

    // Navigation properties for ORM relationships
    [NotMapped] public int? TypeId { get; set; }

    [NotMapped] public virtual Type? TypeNavigation { get; set; }

    [NotMapped] public int? Type2Id { get; set; }

    [NotMapped] public virtual Type? Type2Navigation { get; set; }

    [NotMapped] public int? ExpansionId { get; set; }

    [NotMapped] public virtual Expansion? ExpansionNavigation { get; set; }

    [NotMapped] public int? VariantOfId { get; set; }

    [NotMapped] public virtual Card? VariantOfNavigation { get; set; }

    [MaxLength(10, ErrorMessage = "Locale cannot exceed 10 characters")]
    public string? Locale { get; set; }

    [DatabaseGenerated(DatabaseGeneratedOption.Computed)]
    public DateTime CreatedAt { get; set; }

    [DatabaseGenerated(DatabaseGeneratedOption.Computed)]
    public DateTime UpdatedAt { get; set; }

    public DateTime? PublishedAt { get; set; }

    public string? CardImageUrl { get; set; }

    public string? CardBackImageUrl { get; set; }

    [NotMapped] public virtual ICollection<CardType> CardTypes { get; set; } = new List<CardType>();

    [NotMapped] public virtual ICollection<CardExpansion> CardExpansions { get; set; } = new List<CardExpansion>();

    [NotMapped] public virtual ICollection<CardAspect> CardAspects { get; set; } = new List<CardAspect>();

    [NotMapped] public virtual ICollection<CardKeyword> CardKeywords { get; set; } = new List<CardKeyword>();

    [NotMapped] public virtual ICollection<CardTrait> CardTraits { get; set; } = new List<CardTrait>();
}