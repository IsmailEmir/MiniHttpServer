using System.Net;
using System.Text.Json;
using Ganss.Xss;
using MiniHttpServer.Security;
using MyFirstHttp.Framework;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Attributes;
using ORM;

namespace MiniHttpServer.Controllers;

[Controller("expansions")]
public class ExpansionController : ControllerBase
{
    private readonly IExpansionRepository _repository;

    public ExpansionController(IExpansionRepository repository)
    {
        _repository = repository ?? throw new ArgumentNullException(nameof(repository));
    }

    /// <summary>
    ///     GET /expansions/api - JSON со списком всех экспансий
    /// </summary>
    [HttpGet("api")]
    public async Task<IActionResult> GetAllJson()
    {
        if (!IsAdmin())
            return Text("Требуется авторизация администратора.", HttpStatusCode.Unauthorized);

        var expansions = await _repository.GetAllAsync();
        return Json(expansions);
    }

    /// <summary>
    ///     POST /expansions/api - создать экспансию (тело JSON)
    /// </summary>
    [HttpPost("api")]
    public async Task<IActionResult> CreateJson(string body)
    {
        if (!IsAdmin())
            return Text("Требуется авторизация администратора.", HttpStatusCode.Unauthorized);

        Expansion? expansion;
        try
        {
            expansion = JsonSerializer.Deserialize<Expansion>(body, new JsonSerializerOptions
            {
                PropertyNameCaseInsensitive = true
            });
        }
        catch
        {
            return Text("Некорректные данные", HttpStatusCode.BadRequest);
        }

        if (expansion is null)
            return Text("Некорректные данные", HttpStatusCode.BadRequest);

        // Валидация: Name
        var validationErrors = new List<string>();

        if (string.IsNullOrWhiteSpace(expansion.Name))
            validationErrors.Add("Name: is required");
        else if (expansion.Name.Length > 100)
            validationErrors.Add("Name: cannot exceed 100 characters");

        // Валидация: Code
        if (string.IsNullOrWhiteSpace(expansion.Code))
            validationErrors.Add("Code: is required");
        else if (expansion.Code.Length > 20)
            validationErrors.Add("Code: cannot exceed 20 characters");

        if (validationErrors.Any())
            return Text(string.Join("; ", validationErrors), HttpStatusCode.BadRequest);

        // Сантизация Name
        var sanitizer = new HtmlSanitizer();
        sanitizer.AllowedTags.Clear();
        sanitizer.AllowedTags.UnionWith(new[] { "b", "strong", "i", "em", "br", "p", "span" });
        expansion.Name = sanitizer.Sanitize(expansion.Name);

        try
        {
            var rowsAffected = await _repository.CreateAsync(expansion);

            if (rowsAffected > 0)
                return Text("Экспансия создана", HttpStatusCode.Created);
            return Text("Не удалось создать экспансию", HttpStatusCode.BadRequest);
        }
        catch (Exception ex)
        {
            // Проверяем ошибку уникальности Code по сообщению
            var errorMessage = ex.Message;
            if (errorMessage != null && (errorMessage.Contains("unique") || errorMessage.Contains("Unique") ||
                                         errorMessage.Contains("already exists") ||
                                         errorMessage.Contains("duplicate")))
                return Text("Code уже используется. Пожалуйста, укажите уникальный код.", HttpStatusCode.Conflict);
            return Text($"Ошибка при создании: {ex.Message}", HttpStatusCode.InternalServerError);
        }
    }

    private bool IsAdmin()
    {
        return AdminSession.IsAuthenticated(
            Context.Request.Cookies["admin_session"]?.Value);
    }
}