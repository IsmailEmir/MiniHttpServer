using MyFirstHttp.Framework.Abstractions;
using Templater;

/// <summary>Connects the application-selected template engine to the framework view contract.</summary>
public sealed class TemplatingViewRenderer : IViewRenderer
{
    private readonly IHtmlTemplateRenderer _renderer;

    public TemplatingViewRenderer(IHtmlTemplateRenderer renderer)
    {
        _renderer = renderer ?? throw new ArgumentNullException(nameof(renderer));
    }

    public string RenderFromFile(string filePath, object model)
    {
        return _renderer.RenderFromFile(filePath, model);
    }
}