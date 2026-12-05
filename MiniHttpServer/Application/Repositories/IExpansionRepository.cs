namespace ORM;

public interface IExpansionRepository
{
    Task<int> CreateAsync(Expansion expansion);
    Task<List<Expansion>> GetAllAsync();
}