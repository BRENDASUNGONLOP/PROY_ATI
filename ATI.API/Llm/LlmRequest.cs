namespace ATI.API.Llm;

public record LlmRequest(
    string Question,
    string? Context,
    string? StudentId
);