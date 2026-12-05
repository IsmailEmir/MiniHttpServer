using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Aspects")]
public class Aspect
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;

    [NotMapped] public virtual ICollection<CardAspect> CardAspects { get; set; } = new List<CardAspect>();
}