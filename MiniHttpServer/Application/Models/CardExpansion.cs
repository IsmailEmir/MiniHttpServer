using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("CardExpansions")]
public class CardExpansion
{
    public int CardId { get; set; }

    [NotMapped] public virtual Card Card { get; set; } = null!;

    public int ExpansionId { get; set; }

    [NotMapped] public virtual Expansion Expansion { get; set; } = null!;
}