using MiniHttpServer.Configuration;
using MiniHttpServer.Controllers;
using MyFirstHttp.Framework;
using MyFirstHttp.Framework.Handlers;
using MyFirstHttp.Framework.Http;
using MyFirstHttp.Framework.Registry;
using ORM;
using Templater;

var settings = new ServerSettings().Server;
var registry = new ControllerRegistry();
registry.RegisterFactory(typeof(Auth), () => new Auth());
var cardRepository = new CardRepository(new OrmContext(settings.ConnectionString));
registry.RegisterFactory(typeof(CardController), () => new CardController(cardRepository));
var expansionRepository = new ExpansionRepository(new OrmContext(settings.ConnectionString));
registry.RegisterFactory(typeof(ExpansionController), () => new ExpansionController(expansionRepository));
registry.RegisterFactory(typeof(AdminController), () => new AdminController());

ControllerBase.Renderer = new TemplatingViewRenderer(new HtmlTemplate());
registry.Build(typeof(Auth).Assembly);

var notFoundHandler = new NotFoundHandler();
var controllerHandler = new ControllerHandler(registry, notFoundHandler, "cards", "index");
var fileHandler = new StaticFileHandler(controllerHandler);

using var server = new HttpServer(fileHandler, FabricUri.CreateUri(settings.Host, settings.Port));
server.Run();