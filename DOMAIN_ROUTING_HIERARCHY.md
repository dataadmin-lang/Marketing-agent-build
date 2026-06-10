# Domain-Specific AI Model Routing Hierarchy

## ✅ Complete & Verified

All agents are configured with domain-specific primary providers. The fallback chains activate in order after the primary fails.

---

## Routing by Domain

### 📊 REPORTS & IA TAB (Anthropic Primary)
**Primary Provider:** Claude (Anthropic)  
**When to use:** Complex analysis, long-form reports, statistical deep-dives

**Agents:**
- CampaignPresenterAgent → `PREFERRED_PROVIDER = "anthropic"`
- CompetitorAgent → `PREFERRED_PROVIDER = "anthropic"`
- TrendAgent → `PREFERRED_PROVIDER = "anthropic"`
- DataAnalyticsAgent → `PREFERRED_PROVIDER = "anthropic"`

**Fallback Chain:**
```
1. Anthropic (claude-sonnet-4-6)      [paid, most capable]
2. Groq (llama-3.3-70b)               [free, fast]
3. Gemini (gemini-2.0-flash)          [free, high quota]
4. Mistral (mistral-small)            [free tier]
5. Together (llama-3.1-8b)            [free tier]
6. OpenAI (gpt-4o-mini)               [paid fallback]
7. HuggingFace (zephyr-7b)            [free, last resort]
```

**Use case:** Market reports, weekly deep reports (15 sections, 20–25 pages), competitor analysis, dashboard analytics

---

### 📝 CONTENT & CREATIVE (Gemini Primary)
**Primary Provider:** Google Gemini  
**When to use:** Fast content generation, platform-specific copy, creative variations

**Agents:**
- ContentAgent → `PREFERRED_PROVIDER = "gemini"` + `EXCLUDED_PROVIDERS = {"groq"}`
- CreativeWritingAgent → `PREFERRED_PROVIDER = "gemini"`

**Fallback Chain:**
```
1. Gemini (gemini-2.0-flash)          [free, 1.5K req/day]
2. Groq (llama-3.3-70b)               [free, fast, ~12K TPM]
3. Anthropic (claude-sonnet-4-6)      [paid, context-rich]
4. Mistral (mistral-small)            [free tier]
5. Together (llama-3.1-8b)            [free tier]
6. OpenAI (gpt-4o-mini)               [paid fallback]
7. HuggingFace (zephyr-7b)            [free, last resort]
```

**Note:** Groq is explicitly excluded from ContentAgent (`EXCLUDED_PROVIDERS = {"groq"}`) to keep it exclusively for chat/follow-up flows.

**Use case:** Social media posts, email copy, carousel scripts, content plans, creative briefs, platform-specific adaptations

---

### 🎯 OUTREACH & LEAD MANAGEMENT (OpenAI Primary)
**Primary Provider:** OpenAI  
**When to use:** Personalized messaging, outreach sequences, lead qualification

**Agents:**
- SocialMediaMarketingAgent → `PREFERRED_PROVIDER = "openai"`
- ScrapingAgent → `PREFERRED_PROVIDER = "openai"`
- LeadQualificationAgent → `PREFERRED_PROVIDER = "openai"`

**Fallback Chain:**
```
1. OpenAI (gpt-4o-mini)               [paid, strong for personalization]
2. Groq (llama-3.3-70b)               [free, fast]
3. Gemini (gemini-2.0-flash)          [free, high quota]
4. Mistral (mistral-small)            [free tier]
5. Together (llama-3.1-8b)            [free tier]
6. Anthropic (claude-sonnet-4-6)      [paid fallback]
7. HuggingFace (zephyr-7b)            [free, last resort]
```

**Use case:** LinkedIn/Instagram outreach, personalized DMs, email sequences, lead qualification conversations, prospect research

---

### 💬 CHAT & GENERAL QUERIES (Groq Primary)
**Primary Provider:** Groq  
**When to use:** Fast responses, cost-effective general chat, follow-ups

**Agents:**
- General chat/Orchestrator → Uses default `PRIMARY_PROVIDER=groq`

**Fallback Chain (Default):**
```
1. Groq (llama-3.3-70b-versatile)     [free, 12K TPM limit]
2. Gemini (gemini-2.0-flash)          [free, 1.5K req/day]
3. Anthropic (claude-sonnet-4-6)      [paid, if credits available]
4. Mistral (mistral-small)            [free tier]
5. Together (llama-3.1-8b)            [free tier]
6. OpenAI (gpt-4o-mini)               [paid fallback]
7. HuggingFace (zephyr-7b)            [free, last resort]
```

**Use case:** Chat UI, user prompts, quick queries, follow-up conversations

---

## Provider Availability & Performance

| Provider | Latency | Cost | Quota | Max Output | Status |
|----------|---------|------|-------|------------|--------|
| **Anthropic** | 2–3s | $$ | Depends on credits | 8K tokens | ✅ Working |
| **Groq** | ~0.5s | Free | 12K TPM | 16K tokens | ✅ Working |
| **Gemini** | 1–2s | Free | 1.5K req/day | 16K tokens | ✅ Working |
| **OpenAI** | 1–2s | $$$ | Depends on plan | 4K tokens | ✅ Working |
| **Mistral** | 1–2s | Free | Limited | 8K tokens | ✅ Working |
| **Together** | 1–2s | Free | Unlimited | 8K tokens | ✅ Working |
| **HuggingFace** | 2–5s | Free | Rate-limited | 1K tokens | ⚠️ Fallback |

---

## How It Works in Practice

### Example 1: Market Report Request
User asks for a market report via the Campaign Presenter Agent:

```
User → ChatUI → Orchestrator → CampaignPresenterAgent.chat()
  ↓
  PREFERRED_PROVIDER = "anthropic"
  ↓
  Try Anthropic (claude-sonnet-4-6)
    ✅ SUCCESS → Return result
    ❌ CREDIT ERROR → Continue
    ❌ NETWORK ERROR → Raise (stop, propagate error)
  ↓ (if failed)
  Try Groq (llama-3.3-70b)
    ✅ SUCCESS → Return result
    ❌ ERROR → Continue
  ↓ (if failed)
  Try Gemini, then Mistral, then Together...
```

### Example 2: Post Caption Generation
User asks for a social media caption via the Content Agent:

```
User → ChatUI → Orchestrator → ContentAgent.chat()
  ↓
  PREFERRED_PROVIDER = "gemini"
  EXCLUDED_PROVIDERS = {"groq"}  ← Groq is NOT tried
  ↓
  Try Gemini (gemini-2.0-flash)
    ✅ SUCCESS → Return result
    ❌ QUOTA ERROR → Continue
  ↓ (if failed)
  Skip Groq (explicitly excluded)
  ↓
  Try Anthropic, then Mistral, then Together...
  (Groq is never tried for ContentAgent)
```

### Example 3: Lead Outreach Message
User generates outreach via the Social Media Marketing Agent:

```
User → ChatUI → Orchestrator → SocialMediaMarketingAgent.chat()
  ↓
  PREFERRED_PROVIDER = "openai"
  ↓
  Try OpenAI (gpt-4o-mini)
    ✅ SUCCESS → Return personalized message
    ❌ RATE LIMIT → Continue
  ↓ (if failed)
  Try Groq, then Gemini, then Mistral...
```

---

## Configuration Location

### In Code
- **Per-agent routing:** `PREFERRED_PROVIDER` class attribute on each agent
- **Exclusions:** `EXCLUDED_PROVIDERS` frozenset (e.g., ContentAgent excludes Groq)
- **Base routing:** `_PRIMARY_PROVIDER` env var in BaseAgent (default: "groq")

### In Settings
- `backend/settings.py` — all API keys and model names
- `backend/agents/base.py` — chat() method with fallback loop
- `.claude/settings.json` — environment variables for API keys

### How to Override
To change primary provider for an agent, edit the agent file:

```python
class MyAgent(BaseAgent):
    PREFERRED_PROVIDER = "gemini"  # Change this
    EXCLUDED_PROVIDERS = frozenset({"groq", "together"})  # Optional
```

To change global default (for agents without explicit PREFERRED_PROVIDER):

```bash
export PRIMARY_PROVIDER=anthropic  # Sets global fallback order
```

---

## Key Rules

1. **Primary provider is always tried first** — no environment variable can bypass it
2. **Exclusions are respected** — ContentAgent never tries Groq, period
3. **Fallbacks are automatic** — on error, next provider in chain is tried immediately
4. **Credit errors are cached** — Anthropic credit failure skips all future Anthropic calls in that session
5. **Quota errors are logged** — Gemini quota exhaustion is logged with 24h TTL
6. **Rate limits are tracked** — Groq rate-limited models are skipped for 45 seconds
7. **Network errors propagate** — API down or connection refused = stop, don't try fallbacks
8. **JSON mode is preserved** — all providers handle JSON output format

---

## Monitoring & Debugging

All fallback attempts are logged:

```
[BaseAgent] Anthropic credit error — skipping for this session. Error: ...
[BaseAgent] Groq failed: {error message}
[BaseAgent] Gemini quota exhausted (resets in ~23h 45m) — skipping
[BaseAgent] Together AI succeeded with model: meta-llama/llama-3.1-8b-instruct
```

Check logs during execution to see which providers are being used and why fallbacks activate.

---

## Cost Optimization

**Low-cost priority order:**
1. Groq (free, fast, 12K TPM)
2. Gemini (free, 1.5K req/day)
3. Mistral (free tier)
4. Together (free tier)
5. HuggingFace (free, slow)
6. Anthropic ($$)
7. OpenAI ($$$)

**Actual config prioritizes capability per domain:**
- Reports: Anthropic (complex analysis) → Groq → Gemini
- Content: Gemini (fast, creative) → Groq → Anthropic
- Outreach: OpenAI (personalization) → Groq → Gemini
- Chat: Groq (fast, cheap) → Gemini → Anthropic

This balances cost + capability per use case.

---

**Last Updated:** 2026-04-30  
**Status:** All agents properly configured with domain-specific routing
