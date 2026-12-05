using MyFirstHttp.Framework.Registry;

namespace MyFirstHttp.Framework.Abstractions;

public interface IControllerRegistry
{
    bool HasRoute(string route);
    bool HasAction(string route, string[] actionSegments);

    bool TryResolve(
        string route,
        string[] actionSegments,
        string verb,
        out ActionDescriptor descriptor,
        out IReadOnlyDictionary<string, string> routeValues);
}