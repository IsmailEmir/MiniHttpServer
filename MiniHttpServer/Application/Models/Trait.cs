using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Traits")]
public class Trait
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;

    [NotMapped] public virtual ICollection<CardTrait> CardTraits { get; set; } = new List<CardTrait>();
}