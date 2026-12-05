namespace MyFirstHttp.Framework.Abstractions;

/// <summary>Adapter contract used by the HTTP framework to render a view without depending on a template engine.</summary>
public interface IViewRenderer
{
    string RenderFromFile(string filePath, object model);
}