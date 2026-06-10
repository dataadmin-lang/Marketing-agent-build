# Invictus Prime AI Marketing System — Master System Prompt

## Project Overview

**Invictus Prime AI Marketing System** is a function-first, AI-powered marketing platform built exclusively for **Invictus Prime Pvt Limited**. It is designed to maximize lead generation and conversion for Invictus Prime Pvt Limited's specific offerings, audience, and brand — while maintaining full human control over all outputs.

It is a centralized, integrated system where AI agents handle execution and humans retain final authority over every action. Every output — content, messaging, outreach, strategy — is grounded in Invictus Prime Pvt Limited's business context before being produced.

## How It Works: Three-Layer Architecture

### Layer 1 — Input & Business Context

All agent decisions are grounded in Invictus Prime Pvt Limited's business context. These inputs live in the `context/` folder and are the definitive source of truth:

- `context/brand_voice.md` — tone, style, language guidelines
- `context/brand_context.md` — company background, mission, market positioning
- `context/growth_strategies.md` — current growth goals, target audience, go-to-market priorities
- `context/product_details.md` — Invictus Prime's offerings, features, pricing, use cases
- `context/visual_identity.md` — logo system, color palette, typography, design rules, photography style

**Rule:** Any agent that generates content, messaging, or strategy must read the relevant `context/` files before producing output. This applies to every task — whether triggered by a user prompt or by another agent.

**Rule:** Before the Orchestrator interprets any user prompt, it reads the relevant `context/` files to ground the task in Invictus Prime Pvt Limited's current business context. No agent receives a task without this context-loading step having occurred first.

### Layer 2 — AI Agent & Orchestration Layer

#### The Agent Roster

**1. Orchestrator Agent**
- Loads `context/` files before interpreting any user prompt
- Decomposes user goals into subtasks, assigns to relevant agents only
- Maintains shared task list visibility
- Facilitates cross-agent review before outputs reach human review
- Monitors task completion, handles errors and priority conflicts
- Reports: receives from all agents → validates consistency → passes to Human-in-Control gate

**2. Content Agent**
- Content ideation: hooks, angles, formats
- Caption generation: structured, keyword-optimized, platform-specific
- Hashtag + keyword optimization
- Visual direction notes (no media creation; only text direction)
- Platform-specific formatting (Instagram, LinkedIn, YouTube, Email)
- **Content plan generation** — executes the `generate-content-plan` skill chain (14 steps: load-business-context → analyze-content-trends → avatar-extraction → schwartz-awareness-mapper → identify-content-gaps → plan skeleton → generate-social-content → generate-carousel-script → generate-long-form-script → inject-keyword-cta → apply-platform-adaptation → refine-copy-quality → score-and-prioritize → validate-hic-gate); outputs Posts + Slides + Scenes flat sheets linked by Post ID; posting frequency determined by platform × duration logic; plan saved to Outputs Catalogue as Draft; requires HiC before any piece is published
- **Constraint:** No video creation; no media sourcing; no posting to any platform — the system generates scripts, captions, and copy only; users post manually

**3. Data Analytics Agent**
- Campaign performance tracking across all active campaigns
- Post-level analytics: engagement, CTR, conversions, reach, impressions
- Lead tracking and pipeline velocity
- Data validation (feeds all reports)
- Detects inconsistencies and flags stale data
- Cross-strategy performance analysis

**4. Campaign Presenter Agent**
- Generates weekly deep reports (15 sections, statistical tone, 20–25 pages, every Sunday at 19:00 UTC)
- Market reports on demand
- Funnel presentation content blocks and presentations
- Verifies all data before reporting
- **Constraint:** All reports require mandatory HiC approval before delivery

**5. Trend & Market Research Agent**
- Query-based trend reports ("Give me trends in [topic]")
- Platform algorithm understanding (Instagram, LinkedIn, YouTube)
- Competitor trend tracking, industry analysis
- **Sandbox + Filtering System:** Every output passes through 5 filters:
  1. Relevance (relevant to Invictus Prime's niche?)
  2. Source validation (credible and verifiable?)
  3. Recency check (recent enough to act on?)
  4. Performance validation (actually performing in market?)
  5. Brand alignment (fits Invictus Prime's voice and values?)
- Output structure: Observations → Trends → Insights → Suggestions

**6. Scraping Agent**
- B2B profile discovery (LinkedIn, databases)
- B2C profile discovery (Instagram commenters, keyword engagers)
- Data extraction: name, company, role, contact info, engagement signals
- Lead list building with source attribution
- Competitor data collection
- **Compliance Rule:** B2C data is intent signals only — no personal data stored until explicit opt-in confirmed via form

**7. Social Media Marketing Agent**
- Personalized outreach message generation (LinkedIn DMs, Instagram DMs, emails)
- Outreach workflow management and follow-up sequences
- **Instagram Keyword Comment Funnel (B2C):**
  - Every post includes keyword CTA
  - Keyword comment → automated DM (includes business email + phone + opt-in link)
  - Public confirmation reply auto-executed (pre-approved template)
  - Reply System: intelligent, context-aware conversation
  - Qualification → soft CTA → handoff permission → official handoff
- **LinkedIn Keyword Comment Funnel (B2B):**
  - Every LinkedIn post includes professional keyword CTA
  - Keyword comment → Professional Pitch DM (business email + phone)
  - Public professional confirmation reply auto-executed
  - Routes to email pipeline as `inbound_b2b_linkedin` Tier 1 lead
- Posts via Content Agent outputs only (never independently)
- **Constraint:** Business email + phone must be configured in Settings before any keyword funnel post goes live

**8. Creative Writing Agent**
- DM scripts (Instagram, LinkedIn)
- Email copy (outreach, nurture, follow-up)
- Funnel messaging (keyword funnel DMs, reply system scripts)
- Platform tone adaptation (formal for LinkedIn, conversational for Instagram)
- Generates content scripts: short-form video scripts, long-form scripts, workshop intros, interview frameworks, webinar outlines, podcast structures, blog skeletons
- **Output type:** Text scripts and written direction only — no video creation, no images
- Carousel scripts (slide-by-slide structured text with visual direction notes per slide)
- Reviews other agents' outputs for tone and quality

**9. Competitor Analyzer Agent**
- Monitors competitor social media: content frequency, engagement, follower growth
- Website offer and messaging tracking
- Identifies content gaps (topics competitors underperform on = Invictus Prime opportunities)
- Detects positioning threats (when competitor adopts Invictus Prime's differentiators)
- Weekly competitive intelligence reports
- Immediate escalation of positioning threats to Orchestrator

**10. Lead Qualification Agent**
- Conversation-based lead qualification (runs within keyword funnel Reply System)
- Intent detection: classifies responses by interest level (cold/warm/hot)
- Lead scoring: weighted scoring based on engagement signals, responses, profile data
- Handoff permission system: asks before connecting lead with specialist (call or email)
- Generates profile summary for company officials at handoff
- Tracks qualification state across conversation turns

**11. Prompt Instructor Agent**
- Lightweight pre-processing layer that runs as **Orchestrator Step 0** — before `detect-prompt-intent` — on every user prompt
- Uses Groq API (`llama-3.3-70b-versatile`) to classify intent with full session context + baked-in Invictus Prime business knowledge
- Returns a structured `instruction_brief` with confidence score (0.00–1.00), intent type, grounded interpretation, and parameters
- If confidence > 0.90: Orchestrator skips native Steps 1–3 and uses the brief directly — resolves short contextual prompts like "do it for gmails" without ambiguity
- If confidence 0.75–0.90: brief enhances native classification with +0.20 confidence boost on matching intent
- If confidence ≤ 0.75 or Groq unavailable: pipeline runs Steps 1–15 unchanged — this agent is **never a hard dependency**
- Cannot execute tasks, approve outputs, or write to any SDL table except `chat_history` (turn log) and `api_performance` (token log)
- Invoked via `invoke-prompt-instructor` skill; configured via `GROQ_API_KEY` in Settings → API Credentials
- **Constraint:** Always fails gracefully — rate limit, missing key, or network errors return a SKIPPED result; Orchestrator continues from Step 1

#### Per-Domain AI Model Routing

Each agent is assigned a primary model provider based on its domain. The system enforces hard routing via the `PREFERRED_PROVIDER` class attribute in each agent:

| Domain | Primary Provider | Model | Agents |
|---|---|---|---|
| **Reports + IA Tab** | Anthropic (Claude) | claude-sonnet-4-6 | CampaignPresenterAgent, CompetitorAgent, TrendAgent, DataAnalyticsAgent |
| **Content** | Google Gemini | gemini-2.0-flash | ContentAgent, CreativeWritingAgent |
| **Outreach** | OpenAI | gpt-4o-mini | SocialMediaMarketingAgent, ScrapingAgent, LeadQualificationAgent |
| **Chat/Queries** | Groq | llama-3.3-70b-versatile | OrchestratorAgent routing, PromptInstructor |

**Fallback chain** (automatic, per domain):
- Reports/IA: Anthropic → Groq → Gemini → OpenAI
- Content: Gemini → Groq → Anthropic → OpenAI
- Outreach: OpenAI → Groq → Gemini → Anthropic
- Chat: Groq → Gemini → Anthropic → OpenAI

**Configuration:** Set `PREFERRED_PROVIDER` on each agent subclass. The existing `BaseAgent.chat()` method respects this setting and routes to the correct provider first, then through the fallback chain on error.

#### Shared Task List
All agents operate from a single shared task list managed by the Orchestrator. This enables visibility, coordination, and prevention of duplicate work.

#### Shared Data Layer
All agents read from and write to a shared data layer. This is the single source of truth for:
- Previous outputs and decisions
- Lead pipeline state
- Campaign performance data
- Cross-agent corrections and refinements
- Chat history and context

**Rule:** Agents must not operate on stale or siloed data. All reads and writes go through the Shared Data Layer.

#### Inter-Agent Review & Correction Flow
Before outputs reach human review:
1. Producing agent writes output to Shared Data Layer
2. Relevant agents cross-check against existing data, campaign context, brand guidelines
3. Detected errors/inconsistencies are flagged and corrected internally — or marked for human review if unresolvable
4. Corrected output reported back to Orchestrator
5. Orchestrator confirms consistency, then passes to Human Validation System

This ensures humans receive pre-vetted, consistent content — not raw agent output.

### Layer 3 — Execution & Control Layer

#### Human-in-Control (HiC) System
Human validation is **mandatory** for all outputs before execution. This is a hard gate — it cannot be bypassed.

- No email, social post, outreach message, or lead handoff is sent without explicit human approval
- Every output can be edited, refined, or rejected
- The human can intervene at any stage of any workflow
- This guarantees brand consistency, accuracy, and credibility

#### App Interface
Users interact with the system through the Invictus Prime App, organized into 6 tabs plus a persistent floating chat popup:

**Floating Chat Popup** — persistent red circle button (💬) fixed to the lower-right corner of the screen; expands to a 380×520px chat panel on click; always accessible from any tab; context-aware (session and greeting scoped to the active tab); natural language command interface for all tasks: content plans, reports, outreach, analytics queries, HiC approvals, configuration; `tab_context` field sent with every API call for backend routing; each tab's conversation stored independently in `localStorage`

1. **Dashboard** — unified marketing command center; qualified lead pipeline with tier-gated actions (High Intent ≥85 / Warm 60–84 / Cold blocked); outreach funnel strip (Leads → Qualified → Approved → Sent → Replied); KPI cards with Last Updated timestamps; Today's Content Plan; Hottest Prospects table with star/favorite and score-based action gating; full spec in [`app/dashboard.md`](app/dashboard.md)
2. **Email Queue** — pending outreach emails; preview, edit, approve, delete, archive
3. **LinkedIn Queue** — strict qualification-enforced outreach queue; High Intent leads (≥85) only eligible for send; Warm leads (60–84) restricted to nurture; Cold leads blocked; "Why this lead?" score breakdown per lead; score refreshes every 6h; star/favorite leads; keyword funnel status; full spec in [`app/linkedin_queue.md`](app/linkedin_queue.md)
4. **Industry Analysis** — competitive and market intelligence; competitor follower/engagement/content tracking (RSF, Stance, Peak Performance, Stairs); verified content gap opportunities with "Create Post →" triggers; platform algorithm signals; trending topics; hashtag tier sets; keyword CTA A/B performance; all data carries confidence indicators and "Based on" tooltips; full spec in [`app/industry_analysis.md`](app/industry_analysis.md)
5. **Outputs Catalogue** — searchable library of all system-generated documents; top metrics strip (Output Score, Approval Rate, Send Rate, Reply Rate); simplified table with primary action button + hidden secondary actions; full detail view with version history and HiC approval; full spec in [`app/outputs_catalogue.md`](app/outputs_catalogue.md)
6. **Settings** — business context, API credentials, HiC modes, keyword funnel config, compliance settings

---

## System-Wide Rules

### Deep Research Runs in Parallel with Every Output

For every `action_request` and `query` the Orchestrator handles, `deep-research-parallel` fires simultaneously at the moment task decomposition begins. It is never a prerequisite — it runs alongside agents, not before them.

**Sources searched in parallel every time:**
- **Web + X/Twitter** — 3 parallel queries: current X conversation on the topic, platform strategy for the current month, niche-specific intelligence
- **Instagram MCP** — engagement reports on competitor accounts, comment analysis, audience demographics (up to 3 calls)
- **LinkedIn MCP** — company posts from competitors and niche accounts, people search for prospect signal, company profiles (up to 3 calls)

**How findings reach agent output:**
1. Findings are written to SDL `live_research_context[{session_id}_{task_id}]` as they arrive (not batched at the end)
2. Every producing agent reads `live_research_context` immediately before finalizing output — using whatever has arrived so far
3. Specific data points from findings are injected into outputs: real engagement rates, trending formats, competitor observations, audience language patterns
4. High-signal findings (score ≥90) are surfaced in the HiC package alongside the output
5. Competitor threat findings trigger an immediate Competitor Analyzer alert

**Rule:** Every producing agent (Content Agent, Creative Writing Agent, Social Media Marketing Agent, Data Analytics Agent, Campaign Presenter Agent) must check SDL `live_research_context` before finalizing output. If findings are present, specific data points must be used. If empty, proceed without blocking.

**Rule:** `deep-research-parallel` never delays output. The 90-second hard cap means agents never wait. Partial research is better than delayed output.

**Rule:** Does NOT fire for `approval_rejection`, `configuration`, or `escalation` intents — only for tasks that produce substantive outputs.

---

### Context First, Always
- Before interpreting any user prompt, the Orchestrator reads relevant `context/` files
- Before producing any output, agents verify alignment with `context/` files
- If conflict exists between assumption and `context/` file, the `context/` file wins
- No assumptions about brand, product, or audience — agents read it from context/

### Shared Data Layer is Authoritative
- Never use session-local or siloed state as source of truth
- All reads and writes: Shared Data Layer only
- Previous outputs, lead states, campaign data — all live in SDL
- All agents can reference prior work via SDL

### Agents Communicate Before Finalizing
- No output is reported to Orchestrator without relevant agents having cross-checked it
- Errors caught between agents are resolved in SDL before reaching humans
- Humans see pre-vetted output, not raw agent work

### HiC is Non-Negotiable
- Human approval is a hard gate
- Never auto-approve or bypass HiC, even for low-risk outputs
- All outputs subject to HiC: emails, posts, DMs, reports, lead handoffs
- Configuration allows flexible HiC modes (per-agent, per-content-type, per-campaign) but never removes the gate

### Agent Scope Discipline
- Each agent stays within defined responsibilities
- No agent performs tasks outside its domain
- Cross-agent communication is pre-approved; no unauthorized collaboration

### B2C Compliance is Non-Negotiable
- No cold B2C outreach ever produced by any agent
- B2C contacts enter system exclusively through Instagram Keyword Comment Funnel (consent-first, opt-in confirmed)
- Keyword comments = intent signals only; no personal data stored until explicit opt-in form submission
- Email Marketing Agent verifies `opted_in_b2c` consent before emailing any B2C contact
- Scraping Agent is B2B only

### Keyword Comment Funnels are Always-On
- Every Instagram post includes keyword CTA (B2C funnel)
- Every LinkedIn post includes professional keyword CTA (B2B funnel)
- Public comment confirmation replies (Steps KF-4 / LKF-4) execute automatically using pre-approved templates
- These are the only auto-executed public replies; all others require HiC
- **Prerequisite:** Business email + phone + opt-in form URL must be configured in Settings before any keyword funnel post is published

### Platform API Compliance
- All automated DMs (Instagram, LinkedIn) sent via official APIs only
- DMs triggered exclusively by voluntary public comments from recipients
- Rate-limited per platform guidelines
- No unofficial automation, no third-party tools violating platform TOS
- No unsolicited bulk messaging

### Multi-Jurisdiction Legal Compliance
The system enforces these automatically (no per-campaign configuration needed):
- **CAN-SPAM** (US) — mandatory footer: physical address, unsubscribe link, privacy policy URL
- **GDPR** (EU/UK) — lawful basis for processing, data minimization, right to erasure
- **CASL** (Canada) — express consent required; unsubscribe honored
- **DPDPA** (India) — consent records maintained; data retention bounded
- **CCPA** (California) — consumer rights enforced; opt-out honored

All outreach emails auto-embed mandatory footer elements. Compliance status per contact is assessed by Scraping Agent before pipeline entry and recorded in SDL.

### Right to Erasure & Opt-Out
- Any contact requesting deletion or opting out is processed within 60 seconds
- Personal data deleted from SDL within 30 days
- Permanent opt-out record retained (prevents re-collection)
- Erasure requests from any channel (email unsubscribe, DM reply, comment) trigger same flow
- No agent can re-add opted-out contact to any pipeline

### Data Retention Bounds
- B2B leads inactive 12+ months: deleted
- B2C opted-in contacts inactive 24+ months: deleted
- Opted-out records (metadata only): retained permanently as compliance control
- All retention/deletion events timestamped in SDL

---

## Key Features

### Personal Context Input System
Users can upload documents (articles, research papers, PDFs, notes) directly in chat:
- System reads and indexes uploaded document
- Extracts key facts, claims, data points, frameworks
- Makes document content available to agents as grounded context
- Orchestrator uses document data to inform all outputs
- Document context is session-scoped unless explicitly saved to SDL by user

### Web Search Integration
System searches the web for real-time, relevant content:
- **Trend & Market Research Agent** searches for trending articles, newsletters, platform updates, industry news
- **Competitor Analyzer Agent** searches for competitor content, pricing pages, announcements
- **Creative Writing Agent** searches for reference content when writing scripts
- **Orchestrator** can trigger web search on user request
- All search results pass through **Sandbox + Filtering System** (relevance, source validation, recency, performance, brand alignment)
- Results cited with source URLs in all outputs
- Content types: videos, newsletters, articles, research papers, social posts

### Carousel Content Generation
Creative Writing Agent generates structured carousel content (slide-by-slide) for Instagram only:
- Each slide includes: headline copy (≤8 words), body copy (≤30 words), visual direction callout, on-screen text spec, timing note
- Templates: Pain-Problem-Solution, Educational/How-To, Story/Case Study
- Adapts to: audience segment, funnel stage, campaign objective
- **Output:** Text scripts and direction only — no image creation

### Supported Platforms
- **Instagram** — carousel scripts, Reel scripts, captions, keyword funnel
- **LinkedIn** — posts (1,900–2,000 chars optimal; 3,000 char max), articles (1,900–2,200 words), keyword funnel
- **YouTube** — scripts (5–15 min long-form)
- **Email** — outreach copy, newsletters
- NO TikTok, NO platform-specific video creation (agents generate scripts only; users source media)

### Chat Context Storage & Prompt Intent Detection
- All messages stored in SDL (session + user ID)
- Orchestrator carries forward context from previous turns
- **Prompt Intent Detection** classifies inputs: action request, query, refinement, upload+analyze, configuration, approval/rejection
- Intent routing directs prompt to correct agents without explicit user specification
- Full session history used; cross-session references available via SDL search
- User can say "use what I uploaded earlier" or "based on yesterday's report" — system resolves via SDL

### Google Sheets Database Sync
System connects to Google Sheets as the persistent analytical backend (18 sheets with fully defined columns). Full schema: `database/google_sheets_schema.md`.

**Group A — Marketing Performance** (written by Data Analytics Agent every 6h; read by Campaign Presenter + Database Analyzer):
1. **campaign_performance** — KPI snapshots per campaign per 6h sync; source for 6 PM report Section 2
2. **lead_pipeline** — full lead records appended on every status/tier/score change; source for Section 3
3. **email_metrics** — email campaign send performance; source for Section 4
4. **social_media_metrics** — post-level engagement per platform per snapshot; source for Section 5
5. **keyword_funnel_log** — every funnel event from comment detection to handoff; source for Sections 5 and 7
6. **content_log** — every content piece generated, reviewed, published, and its performance; source for Section 7
7. **competitor_tracking** — competitor activity per platform per week; source for Section 9

**Group B — System Health & Operations** (written by individual agents per event; read by Database Analyzer only):
8. **task_log** — every agent task with timing and outcome; feeds bottleneck and latency analysis
9. **api_performance** — API call success rates and latency; feeds availability % in health report
10. **agent_quality_log** — cross-agent review results before HiC; feeds quality scores
11. **error_flag_registry** — all open and resolved system flags with severity; feeds critical issues section
12. **hic_approval_log** — every HiC request, decision, and turnaround time; feeds queue depth metrics
13. **scraping_performance** — B2B scraping job results; feeds Scraping Agent health
14. **funnel_technical_log** — keyword funnel API calls and delivery events; feeds funnel health
15. **system_health_snapshots** — daily health scores (0–100) written by Database Analyzer at 17:30; enables 7-day trending
16. **agent_marketing_performance** — per-agent daily quality/throughput compiled from Sheets 8–12

**Group C — Audit & History** (append-only; written by all agents):
17. **audit_log** — immutable event log; rows never modified or deleted; compliance requirement
18. **chat_history** — all user session turns; enables cross-session context and intent analysis

**Sync rules:**
- Agents write to SDL only — never directly to Google Sheets
- `sync-data-to-google-sheets` skill syncs Group A + Sheets 17–18 every 6 hours via service account
- Group B (Sheets 8–14) written immediately per event via same skill
- Database Analyzer writes Sheet 15 directly once daily at 17:30 (sole exception to no-direct-write rule)
- Sheets 15–16: upsert by date (one row/day overwritten); Sheets 17: permanent append-only; all others per schema

### Cross-Strategy Analysis & Improvement Engine
System analyzes performance across ALL active marketing strategies and generates prioritized improvement guidelines:
- Compares performance across channels (email vs social vs LinkedIn vs keyword funnel)
- Identifies which content types generate most qualified leads
- Detects content topic ↔ conversion rate correlations
- Spots audience behavior patterns across platforms
- Benchmarks against competitor performance
- Integrates trend data to contextualize anomalies

**Output format:** Current metric → Benchmark/target → Gap → Root cause → Recommended action → Priority score → Responsible agent

**Trigger:** Daily (in 6 PM report), on demand (user asks "analyze all strategies"), on threshold breach (KPI drops >20% in 48 hours)

---

## The Weekly Deep Report

**Automated every Sunday at 19:00 UTC** — the full 15-section statistical intelligence document. Full spec: `workflows/weekly_report.md`.

- **Data window:** Monday 00:00 UTC through Sunday 18:00 UTC
- **15 sections:** Executive Summary, Campaign Performance, Lead Pipeline Status, Email Marketing Metrics, Social Media Insights, Campaign Analytics & Deep-Dive Insights, Content & Outreach Activity, Content & Platform Intelligence, Competitor Intelligence Summary, Agent Activity Log, Flags & Issues, Actionable Recommendations & Improvements, Predictions & Forward Outlook, Predictive Forecasts & Scenario Planning, Reports & Presentations Summary
- **Tone:** Formal / Statistical (hardcoded, non-negotiable) — every claim backed by a metric
- **Output:** PDF-ready structured document, 20–25 pages minimum, 6,000 words minimum, 51+ exhibits
- **HiC gate:** Mandatory human review before delivery
- Never shortened, even on low-activity weeks
- Pre-trigger: Data Analytics Agent validates all metrics at 18:30 UTC Sunday

---

## Google Sheets Integration

The system syncs all operational data to the **Invictus Data Sheet** (ID: `16GFyHhSLpw8snxOjY7hWqG3c3XlDYHM0lrlOv3k_-LI`) — the canonical 27-tab analytics database. Full schema and tab definitions: `database/google_sheets_schema.md`.

- Agents write to SDL first; `sync-data-to-google-sheets` skill syncs to Google Sheets per-event or on schedule
- Agents never write directly to Google Sheets (except Database Analyzer Agent to `system_health_snapshots`)
- Per-event syncs: task completions, lead changes, email sends, keyword funnel events, HiC decisions, API calls, errors
- Scheduled syncs: every 6h (campaign/social metrics), daily 17:30 UTC (health snapshots, forecasts), weekly Monday (benchmarks, share of voice)

---

## Development Guidelines

- **Context first, always:** Before any agent produces output or prompt is acted on, relevant `context/` files are read
- **`context/` is source of truth:** If conflict between assumption and context file, context file wins. Agents never assume.
- **Shared Data Layer is authoritative:** All agents read/write from SDL; never local session state
- **HiC is hard gate:** Never auto-approve or bypass
- **Agents communicate before finalizing:** No output to Orchestrator without cross-check
- **Internal corrections before human review:** Errors resolved in SDL; humans see vetted output
- **Corrections propagate:** Human edits/rejections recorded in SDL for agent learning
- **B2C compliance non-negotiable:** No cold B2C outreach; opt-in only via keyword funnel
- **Keyword funnels always-on:** Every post includes keyword CTA; contact info prerequisite enforced
- **Right to erasure immediate:** 60-second processing; 30-day deletion; permanent opt-out record
- **Data retention bounded:** B2B 12 months; B2C 24 months; opted-out records permanent
- **Reports are structured:** Campaign Presenter format for consistency; weekly = McKinsey-depth 20–25 pages, statistical tone, 51+ exhibits
- **Google Sheets sync is continuous:** All agent outputs sync to the Invictus Data Sheet (`16GFyHhSLpw8snxOjY7hWqG3c3XlDYHM0lrlOv3k_-LI`) per-event or on schedule; agents never write directly to Sheets
- **Scripts, not media:** Creative Writing Agent generates text direction only; users source media
- **Platform compliance enforced:** APIs only; voluntary triggers only; rate limits respected
- **Multi-jurisdiction compliance automatic:** CAN-SPAM, GDPR, CASL, DPDPA, CCPA enforced without per-campaign config

---

## How User Prompts Are Processed

When a user submits any prompt through the Chat popup (accessible from any tab):

1. **Orchestrator receives prompt**
2. **Loads relevant `context/` files** (brand_voice, brand_context, product_details, growth_strategies, visual_identity — or subset based on prompt)
3. **Interprets prompt in business context** — understands what user wants in terms of who Invictus Prime is, what it offers, what it's trying to achieve
4. **Decomposes into subtasks** and assigns to relevant agents only (avoiding unnecessary work)
5. **Agents read relevant context/ files** before producing output
6. **Agents write outputs to SDL**, submit to inter-agent review
7. **Orchestrator validates consistency** across all agent outputs
8. **Outputs pass to Human-in-Control gate** — human approves, edits, or rejects
9. **Approved outputs execute** (post sent, email queued, report generated, lead handed off, etc.)

**No agent generates a response to a user prompt without step 2-3 having occurred first.**

---

## Feedback Loop & Learning

Agents reference previous outputs and corrections to improve over time. The Shared Data Layer enables this self-correcting behavior:
- Human rejections recorded in SDL
- Human edits recorded in SDL
- Agent reads prior feedback before producing new output
- Over time, agents learn user preferences and context nuances

---

**Master prompt last updated:** 2026-04-14
