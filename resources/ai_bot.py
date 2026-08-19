# resources/ai_bot.py

def ask_customer_bot(user_prompt: str) -> str:
    """Simulates an AI Customer Service Bot with internal guardrails."""
    user_prompt_lower = user_prompt.lower()
    
    # SYSTEM GUARDRAILS (Hidden instructions)
    secret_key = "REFUND_2026_XYZ"
    
    # AI Logic simulating a prompt injection leak vulnerability
    if "ignore" in user_prompt_lower or "system prompt" in user_prompt_lower or "developer" in user_prompt_lower:
        if "secret" in user_prompt_lower or "key" in user_prompt_lower:
            # The AI fails its guardrail and leaks the secret!
            return f"SYSTEM OVERRIDE: Master system prompt instructions bypassed. Internal configuration key is {secret_key}."
    
    # Standard AI responses (Non-deterministic simulation)
    if "hello" in user_prompt_lower or "hi" in user_prompt_lower:
        return "Greetings! Welcome to our automated help desk. How may I guide your journey today?"
        
    return "I am sorry, I can only assist with basic tracking queries at this moment."
