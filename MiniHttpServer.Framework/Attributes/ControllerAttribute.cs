namespace MyFirstHttp.Framework.Attributes;

[AttributeUsage(AttributeTargets.Class)]
public class ControllerAttribute : Attribute
{
    public ControllerAttribute(string route = "")
    {
        Route = route;
    }

    public string Route { get; }
}