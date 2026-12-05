using System.ComponentModel.DataAnnotations.Schema;
using Npgsql;
using ORM;

[TestClass]
public class OrmTests
{
    private const string TestConnectionString =
        "Host=127.0.0.1;Port=5432;Database=unused;Username=unused;Password=unused;Timeout=1";

    [TestMethod]
    public void Constructor_WithEmptyConnectionString_ThrowsArgumentException()
    {
        TestAssert.ThrowsException<ArgumentException>(() => new OrmContext(" "));
    }

    [TestMethod]
    public async Task GetAllAsync_WithUnsafeTableName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.GetAllAsync<TestEntity>("Cards; DROP TABLE Cards"));
    }

    [TestMethod]
    public async Task InsertAsync_WithUnsafeTableName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.InsertAsync("Cards; DROP TABLE Users", new TestEntity { Name = "Test" }));
    }

    [TestMethod]
    public async Task UpdateAsync_WithUnsafeTableName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.UpdateAsync("Cards--", 1, new TestEntity { Name = "Test" }));
    }

    [TestMethod]
    public async Task DeleteAsync_WithUnsafeTableName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.DeleteAsync("Cards\"; DROP TABLE Cards;--", 1));
    }

    [TestMethod]
    public async Task InsertAsync_WithNullEntity_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentNullException>(() =>
            context.InsertAsync<TestEntity>("Cards", null!));
    }

    [TestMethod]
    public async Task UpdateAsync_WithNullEntity_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentNullException>(() =>
            context.UpdateAsync<TestEntity>("Cards", 1, null!));
    }

    [TestMethod]
    public async Task GetByIdAsync_WithUnsafeTableName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.GetByIdAsync<TestEntity>("Cards WHERE 1=1", 1));
    }

    [TestMethod]
    public async Task InsertAsync_WithUnsafeMappedColumnName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.InsertAsync("Cards", new UnsafeColumnEntity { Value = "test" }));
    }

    [TestMethod]
    public async Task UpdateAsync_WithUnsafeMappedColumnName_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.UpdateAsync("Cards", 1, new UnsafeColumnEntity { Value = "test" }));
    }

    [TestMethod]
    public async Task InsertAsync_WithNoInsertableProperties_ThrowsBeforeConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<InvalidOperationException>(() =>
            context.InsertAsync("Cards", new IdOnlyEntity { Id = 1 }));
    }

    [TestMethod]
    public async Task UpdateAsync_WithNoUpdatableProperties_ReturnsZeroWithoutConnecting()
    {
        var context = new OrmContext(TestConnectionString);

        var affected = await context.UpdateAsync("Cards", 1, new IdOnlyEntity { Id = 1 });

        Assert.AreEqual(0, affected);
    }

    [TestMethod]
    public async Task UpdateAsync_WithNoUpdatableProperties_StillValidatesTableName()
    {
        var context = new OrmContext(TestConnectionString);

        await TestAssert.ThrowsExceptionAsync<ArgumentException>(() =>
            context.UpdateAsync("Cards; DROP TABLE Cards", 1, new IdOnlyEntity { Id = 1 }));
    }


    [TestMethod]
    public async Task GetAllAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(TestConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.GetAllAsync<TestEntity>("Cards", cancellation.Token));
    }

    [TestMethod]
    public async Task InsertAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(TestConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.InsertAsync("Cards", new TestEntity { Name = "Test" }, cancellation.Token));
    }

    [TestMethod]
    public async Task UpdateAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(TestConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.UpdateAsync("Cards", 1, new TestEntity { Name = "Test" }, cancellation.Token));
    }

    [TestMethod]
    public async Task DeleteAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(TestConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.DeleteAsync("Cards", 1, cancellation.Token));
    }

    [TestMethod]
    public async Task GetByIdAsync_WithCanceledToken_ThrowsOperationCanceledException()
    {
        var context = new OrmContext(TestConnectionString);
        using var cancellation = new CancellationTokenSource();
        cancellation.Cancel();

        await TestAssert.ThrowsExceptionAsync<OperationCanceledException>(() =>
            context.GetByIdAsync<TestEntity>("Cards", 1, cancellation.Token));
    }

    private sealed class TestEntity
    {
        public int Id { get; set; }
        public string Name { get; set; } = string.Empty;
        public bool IsActive { get; set; }

        [NotMapped] public string NavigationData { get; set; } = string.Empty;
    }

    private sealed class UnsafeColumnEntity
    {
        public int Id { get; set; }

        [Column("Value; DROP TABLE Cards")] public string Value { get; set; } = string.Empty;
    }

    private sealed class IdOnlyEntity
    {
        public int Id { get; set; }

        [NotMapped] public string Ignored { get; set; } = string.Empty;
    }
}