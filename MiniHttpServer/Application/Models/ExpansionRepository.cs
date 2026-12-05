namespace ORM;

public class ExpansionRepository : IExpansionRepository
{
    private readonly IOrmContext _db;

    public ExpansionRepository(IOrmContext db)
    {
        _db = db;
    }

    public async Task<int> CreateAsync(Expansion expansion)
    {
        return await _db.InsertAsync<Expansion>("Expansions", expansion);
    }

    public async Task<List<Expansion>> GetAllAsync()
    {
        return (await _db.GetAllAsync<Expansion>("Expansions")).ToList();
    }
}