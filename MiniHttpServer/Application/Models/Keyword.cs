using System.ComponentModel.DataAnnotations.Schema;

namespace ORM;

[Table("Keywords")]
public class Keyword
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;

    [NotMapped] public virtual ICollection<CardKeyword> CardKeywords { get; set; } = new List<CardKeyword>();
}