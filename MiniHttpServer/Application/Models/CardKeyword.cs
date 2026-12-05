using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("CardKeywords")]
public class CardKeyword
{
    public int CardId { get; set; }

    [NotMapped] public virtual Card Card { get; set; } = null!;

    public int KeywordId { get; set; }

    [NotMapped] public virtual Keyword Keyword { get; set; } = null!;
}