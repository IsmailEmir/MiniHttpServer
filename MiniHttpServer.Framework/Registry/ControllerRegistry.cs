using System.Reflection;
using MyFirstHttp.Framework.Abstractions;
using MyFirstHttp.Framework.Attributes;
using MyFirstHttp.Framework.Utilities;

namespace MyFirstHttp.Framework.Registry;

public class ControllerRegistry : IControllerRegistry
{
    private readonly Dictionary<string, Dictionary<string, ActionDescriptor>> _actions =
        new(StringComparer.OrdinalIgnoreCase);

    private readonly Dictionary<Type, Func<object>> _factories = new();

    public bool HasRoute(string route)
    {
        return !string.IsNullOrEmpty(route) && _actions.ContainsKey(route);
    }

    public bool HasAction(string route, string[] actionSegments)
    {
        if (string.IsNullOrEmpty(route) || !_actions.TryGetValue(route, out var actions))
            return false;

        return actions.Values.Any(action => MatchesPath(action.RoutePattern, actionSegments));
    }

    public bool TryResolve(
        string route,
        string[] actionSegments,
        string verb,
        out ActionDescriptor descriptor,
        out IReadOnlyDictionary<string, string> routeValues)
    {
        descriptor = null!;
        routeValues = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);

        if (string.IsNullOrEmpty(route) || string.IsNullOrEmpty(verb) ||
            !_actions.TryGetValue(route, out var actions))
            return false;

        foreach (var action in actions.Values)
        {
            if (!action.Verb.Equals(verb, StringComparison.OrdinalIgnoreCase))
                continue;

            var patternSegments = action.RoutePattern.Trim('/').Split('/', StringSplitOptions.RemoveEmptyEntries);
            if (patternSegments.Length != actionSegments.Length)
                continue;

            var candidateValues = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
            var matches = true;
            for (var i = 0; i < patternSegments.Length; i++)
            {
                var pattern = patternSegments[i];
                var actual = actionSegments[i];

                if (pattern.StartsWith("{", StringComparison.Ordinal) &&
                    pattern.EndsWith("}", StringComparison.Ordinal))
                {
                    var parameterName = pattern[1..^1];
                    if (string.IsNullOrWhiteSpace(parameterName) ||
                        !candidateValues.TryAdd(parameterName, Uri.UnescapeDataString(actual)))
                    {
                        matches = false;
                        break;
                    }
                }
                else if (!pattern.Equals(actual, StringComparison.OrdinalIgnoreCase))
                {
                    matches = false;
                    break;
                }
            }

            if (!matches) continue;
            descriptor = action;
            routeValues = candidateValues;
            return true;
        }

        return false;
    }

    public void RegisterFactory(Type controllerType, Func<object> factory)
    {
        _factories[controllerType] = factory;
    }

    public void Build(params Assembly[] controllerAssemblies)
    {
        if (controllerAssemblies is null || controllerAssemblies.Length == 0)
            throw new ArgumentException("At least one application assembly must be supplied.",
                nameof(controllerAssemblies));

        var controllerTypes = controllerAssemblies
            .Where(a => a is not null)
            .Distinct()
            .SelectMany(a => a.GetTypes())
            .Where(t => t.GetCustomAttribute<ControllerAttribute>() is not null)
            .Distinct()
            .ToList();

        foreach (var controllerType in controllerTypes)
        {
            var route = controllerType.GetCustomAttribute<ControllerAttribute>()!.Route.Trim().Trim('/');

            if (string.IsNullOrEmpty(route))
                throw new InvalidOperationException(
                    $"Контроллер {controllerType.Name} должен иметь непустой маршрут в атрибуте [Controller]");

            if (_actions.ContainsKey(route))
                throw new InvalidOperationException($"Маршрут '{route}' используется больше одного контроллера");

            var controller = CreateController(controllerType);

            var methods = controllerType.GetMethods(BindingFlags.Public | BindingFlags.Instance)
                .Where(m => !m.IsSpecialName)
                .Select(m => new { Method = m, Attribute = m.GetCustomAttribute<HttpMethodAttribute>() })
                .Where(m => m.Attribute is not null)
                .ToList();

            if (methods.Count == 0)
                throw new InvalidOperationException(
                    $"Контроллер {controllerType.Name} не содержит действий с атрибутами [HttpGet] или [HttpPost]");

            var actions = new Dictionary<string, ActionDescriptor>(StringComparer.OrdinalIgnoreCase);

            foreach (var item in methods)
            {
                var actionRoute = item.Attribute!.Method.Trim().Trim('/');
                var key = $"{item.Attribute!.Verb}:{actionRoute}";

                if (!actions.TryAdd(key,
                        new ActionDescriptor(item.Method, item.Attribute.Verb, controller, actionRoute)))
                    throw new InvalidOperationException(
                        $"Контроллер {controllerType.Name} содержит повторяющееся действие '{item.Method.Name}' с методом {item.Attribute.Verb}");
            }

            _actions[route] = actions;
            LogMessage.PrintLog($"Контроллер {controllerType.Name}: маршрут '{route}', действий: {actions.Count}");
        }

        LogMessage.PrintLog(
            $"Реестр контроллеров построен: контроллеров - {controllerTypes.Count}, действий - {_actions.Values.Sum(a => a.Count)}");
    }

    private static bool MatchesPath(string routePattern, string[] actionSegments)
    {
        var patternSegments = routePattern.Trim('/').Split('/', StringSplitOptions.RemoveEmptyEntries);
        if (patternSegments.Length != actionSegments.Length)
            return false;

        for (var i = 0; i < patternSegments.Length; i++)
        {
            var pattern = patternSegments[i];
            var actual = actionSegments[i];
            if (pattern.StartsWith("{", StringComparison.Ordinal) && pattern.EndsWith("}", StringComparison.Ordinal))
            {
                if (string.IsNullOrWhiteSpace(pattern[1..^1])) return false;
            }
            else if (!pattern.Equals(actual, StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }
        }

        return true;
    }

    private object CreateController(Type controllerType)
    {
        if (_factories.TryGetValue(controllerType, out var factory)) return factory();

        if (controllerType.GetConstructor(Type.EmptyTypes) is null)
            throw new InvalidOperationException(
                $"Контроллер {controllerType.Name} должен иметь публичный конструктор без параметров или зарегистрированную фабрику");

        return Activator.CreateInstance(controllerType)!;
    }
}