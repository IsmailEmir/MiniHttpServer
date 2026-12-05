using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Expansions")]
public class Expansion
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string Code { get; set; } = string.Empty;
    public DateTime? ReleasedAt { get; set; }
    public string? Description { get; set; }

    [NotMapped] public virtual ICollection<Card> Cards { get; set; } = new List<Card>();
}