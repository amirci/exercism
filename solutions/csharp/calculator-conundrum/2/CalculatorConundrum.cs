public static class SimpleCalculator
{
    private static string FormatResult(int left, string operation, int right, int result) =>
        $"{left} {operation} {right} = {result}";

    public static string Calculate(int operand1, int operand2, string? operation)
    {
        return operation switch
        {
            null => throw new ArgumentNullException(nameof(operation), "The operation cannot be null"),
            "" => throw new ArgumentException("The operation cannot be empty", nameof(operation)),
            "+" => FormatResult(operand1, "+", operand2, operand1 + operand2),
            "*" => FormatResult(operand1, "*", operand2, operand1 * operand2),
            "/" when operand2 == 0 => "Division by zero is not allowed.",
            "/" => FormatResult(operand1, "/", operand2, operand1 / operand2),
            _ => throw new ArgumentOutOfRangeException(nameof(operation), operation, "The operation is not supported")
        };

    }
}
