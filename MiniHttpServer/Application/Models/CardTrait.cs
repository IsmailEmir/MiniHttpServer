using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("CardTraits")]
public class CardTrait
{
    public int CardId { get; set; }

    [NotMapped] public virtual Card Card { get; set; } = null!;

    public int TraitId { get; set; }

    [NotMapped] public virtual Trait Trait { get; set; } = null!;
}