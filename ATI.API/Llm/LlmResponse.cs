namespace ATI.API.Llm;

public record LlmResponse(
    string Answer,
    DateTime GeneratedAt
);