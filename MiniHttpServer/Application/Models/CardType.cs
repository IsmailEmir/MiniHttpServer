using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("CardTypes")]
public class CardType
{
    public int CardId { get; set; }

    [NotMapped] public virtual Card Card { get; set; } = null!;

    public int TypeId { get; set; }

    [NotMapped] public virtual Type Type { get; set; } = null!;
}