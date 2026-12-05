namespace MyFirstHttp.Framework.Attributes;

public abstract class HttpMethodAttribute : Attribute
{
    protected HttpMethodAttribute(string verb, string method)
    {
        Verb = verb;
        Method = method;
    }

    public string Method { get; }
    public string Verb { get; }
}