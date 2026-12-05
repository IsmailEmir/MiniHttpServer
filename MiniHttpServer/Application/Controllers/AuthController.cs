using System.Net;
using MiniHttpServer.Configuration;
using MiniHttpServer.Security;
using MyFirstHttp.Framework;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Attributes;

namespace MiniHttpServer.Controllers;

[Controller("auth")]
public class Auth : ControllerBase
{
    [HttpGet]
    public IActionResult LoginPage()
    {
        return Html("""
                    <!DOCTYPE html>
                    <html lang="ru">
                    <head>
                        <meta charset="UTF-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1">
                        <title>Вход администратора</title>
                        <style>
                            body {
                                background: #171923;
                                color: white;
                                font-family: Arial, sans-serif;
                                display: grid;
                                place-items: center;
                                min-height: 100vh;
                                margin: 0;
                            }
                            form {
                                background: #252a38;
                                padding: 32px;
                                border-radius: 12px;
                                width: min(340px, 85vw);
                            }
                            input, button {
                                box-sizing: border-box;
                                width: 100%;
                                padding: 12px;
                                margin-top: 12px;
                                border-radius: 6px;
                                border: 0;
                            }
                            button {
                                background: #3978dc;
                                color: white;
                                cursor: pointer;
                            }
                            a { color: #8db8ff; }
                        </style>
                    </head>
                    <body>
                        <form method="POST" action="/auth/login">
                            <h2>Вход администратора</h2>
                            <input name="email" type="email" placeholder="Email" required>
                            <input name="password" type="password" placeholder="Пароль" required>
                            <button type="submit">Войти</button>
                            <p><a href="/">Вернуться в каталог</a></p>
                        </form>
                    </body>
                    </html>
                    """);
    }

    [HttpPost("login")]
    public IActionResult Login(string email, string password)
    {
        var settings = new ServerSettings().Server;

        var configuredHash = settings.AdminHash;
        var configuredSalt = settings.AdminSalt;
        var iterations = settings.AdminPasswordIterations;

        if (string.IsNullOrWhiteSpace(settings.AdminEmail) ||
            configuredHash is null || configuredHash.Length == 0 ||
            configuredSalt is null || configuredSalt.Length == 0 ||
            iterations < 600000)
            return Text("Учётные данные администратора не настроены.", HttpStatusCode.InternalServerError);

        if (!string.Equals(email?.Trim(), settings.AdminEmail.Trim(), StringComparison.OrdinalIgnoreCase))
            return Text("Неверный email или пароль.", HttpStatusCode.Unauthorized);

        var salt = configuredSalt;
        var storedHash = configuredHash;

        if (salt.Length < 16 || storedHash.Length != 32)
            return Text("Учётные данные администратора не настроены.", HttpStatusCode.InternalServerError);

        var passwordValid = PasswordHasher.VerifyPassword(password, storedHash, salt, iterations);

        if (!passwordValid) return Text("Неверный email или пароль.", HttpStatusCode.Unauthorized);

        var token = AdminSession.Create();

        var secureCookie = Context.Request.IsSecureConnection ? "; Secure" : string.Empty;
        Context.Response.AppendHeader(
            "Set-Cookie",
            $"admin_session={token}; Path=/; HttpOnly; SameSite=Strict; Max-Age=28800{secureCookie}");

        return Html("""
                    <!DOCTYPE html>
                    <html lang="ru">
                    <head><meta charset="UTF-8"><title>Вход выполнен</title></head>
                    <body>
                        <h2>Вход выполнен успешно</h2>
                        <a href="/admin">Открыть панель администратора</a>
                    </body>
                    </html>
                    """);
    }

    [HttpPost("logout")]
    public IActionResult Logout()
    {
        AdminSession.Invalidate();

        var secureCookie = Context.Request.IsSecureConnection ? "; Secure" : string.Empty;
        Context.Response.AppendHeader(
            "Set-Cookie",
            $"admin_session=; Path=/; HttpOnly; SameSite=Strict; Max-Age=0{secureCookie}");

        return Html("""
                    <html lang="ru">
                    <meta charset="UTF-8">
                    <h2>Вы вышли из панели администратора</h2>
                    <a href="/">Вернуться в каталог</a>
                    """);
    }
}