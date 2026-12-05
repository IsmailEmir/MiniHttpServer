namespace ORM;

public class CardApiDto
{
    public int Id { get; set; }
    public int CardNumber { get; set; }
    public string Title { get; set; } = string.Empty;
    public string? Subtitle { get; set; }
    public string Artist { get; set; } = string.Empty;
    public int? Cost { get; set; }
    public int? Hp { get; set; }
    public int? Power { get; set; }
    public bool Unique { get; set; }
    public bool Hyperspace { get; set; }
    public bool Showcase { get; set; }
    public string CardUid { get; set; } = string.Empty;
    public string SerialCode { get; set; } = string.Empty;
    public bool HasFoil { get; set; }
    public int CardCount { get; set; }
    public string? Text { get; set; }
    public string? TextStyled { get; set; }
    public string? DeployBox { get; set; }
    public string? DeployBoxStyled { get; set; }
    public string? EpicAction { get; set; }
    public string? EpicActionStyled { get; set; }
    public string? Rarity { get; set; }
    public string? Arena { get; set; }
    public int? UpgradePower { get; set; }
    public int? UpgradeHp { get; set; }
    public string? Locale { get; set; }
    public DateTime? PublishedAt { get; set; }
    public string? FrontText { get; set; }
    public string? BackText { get; set; }
    public string? CardImageUrl { get; set; }
    public string? CardBackImageUrl { get; set; }
    public string[] Types { get; set; } = Array.Empty<string>();
    public string[] Aspects { get; set; } = Array.Empty<string>();
    public string[] Keywords { get; set; } = Array.Empty<string>();
    public string[] Traits { get; set; } = Array.Empty<string>();
    public string? Set { get; set; }
    public string? SetCode { get; set; }
    public int SetTotal { get; set; }
}