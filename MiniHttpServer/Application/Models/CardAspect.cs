using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("CardAspects")]
public class CardAspect
{
    public int CardId { get; set; }

    [NotMapped] public virtual Card Card { get; set; } = null!;

    public int AspectId { get; set; }

    [NotMapped] public virtual Aspect Aspect { get; set; } = null!;
}