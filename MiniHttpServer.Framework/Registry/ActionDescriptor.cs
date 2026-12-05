using System.Reflection;

namespace MyFirstHttp.Framework.Registry;

public class ActionDescriptor
{
    public ActionDescriptor(MethodInfo method, string verb, object controller, string routePattern)
    {
        Method = method;
        Verb = verb;
        RoutePattern = routePattern;
        Controller = controller;
        Parameters = method.GetParameters();
    }

    public MethodInfo Method { get; }
    public string Verb { get; }
    public string RoutePattern { get; }
    public ParameterInfo[] Parameters { get; }
    public object Controller { get; }
}