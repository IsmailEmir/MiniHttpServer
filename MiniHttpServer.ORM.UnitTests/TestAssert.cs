internal static class TestAssert
{
    public static TException ThrowsException<TException>(Action action)
        where TException : Exception
    {
        try
        {
            action();
        }
        catch (TException exception)
        {
            return exception;
        }

        throw new AssertFailedException($"Ожидалось исключение {typeof(TException).Name}.");
    }

    public static async Task<TException> ThrowsExceptionAsync<TException>(Func<Task> action)
        where TException : Exception
    {
        try
        {
            await action();
        }
        catch (TException exception)
        {
            return exception;
        }

        throw new AssertFailedException($"Ожидалось исключение {typeof(TException).Name}.");
    }
}