

import os
import ollama


def obtener_cliente_llm():
    return ollama.Client(
        host=os.getenv(
            "OLLAMA_HOST",
            "http://localhost:11434"
        ),
        timeout=600
    )
