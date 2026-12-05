using System.Net;
using MiniHttpServer.Security;
using MyFirstHttp.Framework;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Attributes;

namespace MiniHttpServer.Controllers;

[Controller("admin")]
public class AdminController : ControllerBase
{
    [HttpGet]
    public IActionResult Index()
    {
        var token = Context.Request.Cookies["admin_session"]?.Value;

        if (!AdminSession.IsAuthenticated(token))
            return Text(
                "Требуется авторизация. Перейдите на /auth",
                HttpStatusCode.Unauthorized);

        return Html("admin.html");
    }
}