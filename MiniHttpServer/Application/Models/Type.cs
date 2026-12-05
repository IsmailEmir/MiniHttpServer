using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Types")]
public class Type
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string? Description { get; set; }

    [NotMapped] public virtual ICollection<Card> Cards { get; set; } = new List<Card>();
}