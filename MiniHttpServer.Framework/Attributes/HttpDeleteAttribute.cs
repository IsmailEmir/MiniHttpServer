namespace MyFirstHttp.Framework.Attributes;

[AttributeUsage(AttributeTargets.Method)]
public class HttpDeleteAttribute : HttpMethodAttribute
{
    public HttpDeleteAttribute(string route = "") : base("DELETE", route)
    {
    }
}