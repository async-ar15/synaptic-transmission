# Engine

> The knowledge layer of [Synaptic Transmission](../README.md).

The engine contains a **master orchestrator**, **7 domain skills**, and a **wiki of 1,000+ concept pages** extracted from canonical software engineering texts. It provides the structured knowledge that the Synaptic Transmission workflow draws from during the BUILD loop.

---

## Skills

| Skill | Category | Description |
|---|---|---|
| `agentic-swe-master` | Orchestrator | 20-phase production lifecycle, diagnostic routing, cross-domain rules, anti-patterns |
| `engineering-mindset` | SWE Foundations | Quality decisions, trade-offs, pragmatic thinking, estimation |
| `modular-architecture` | SWE Foundations | Boundaries, dependency direction, SOLID principles, clean layers |
| `production-readiness` | SWE Foundations | Stability patterns, timeouts, circuit breakers, operability |
| `distributed-systems` | SWE Foundations | Consistency models, fault tolerance, naming, coordination |
| `security-engineering` | SWE Foundations | Threat modeling, cryptography, access control, privacy by design |
| `data-systems-engineering` | SWE Foundations | Storage engines, replication, partitioning, transactions, streaming |
| `llmops-ai-agents` | MLOps | Agent architecture, RAG pipelines, evaluation, observability, guardrails |

---

## Wiki

The wiki contains concept pages organized into 7 knowledge domains. Each page is a full extraction — definition, mechanism, when to use, trade-offs, and worked examples.

| Domain | Source Text | Pages |
|---|---|---|
| `clean-architecture` | *Clean Architecture* by Robert C. Martin | 174 |
| `pragmatic-programmer` | *The Pragmatic Programmer* by Hunt & Thomas | 222 |
| `release-it` | *Release It!* by Michael Nygard | 119 |
| `designing-data-intensive-applications` | *Designing Data-Intensive Applications* by Martin Kleppmann | 90 |
| `distributed-systems` | *Distributed Systems* by Maarten van Steen & Andrew Tanenbaum | 76 |
| `security-engineering` | *Security Engineering* by Ross Anderson | 178 |
| `llmops-ai-agents` | LLMOps and AI agent engineering corpus | 143 |

Wiki pages are referenced by skills using the `$SYNAPTIC_WIKI_ROOT` environment variable, which is set automatically by `install.sh`.

---

## Installation

The engine is installed automatically by the root [`install.sh`](../install.sh). You do not need to install it separately.

What the installer does:
1. Copies all 8 skills into your agent's skill directories (`~/.hermes/skills/`, `~/.claude/skills/`, `~/.codex/skills/`)
2. Copies the wiki to `~/.synaptic/wiki/`
3. Sets `SYNAPTIC_WIKI_ROOT` in your shell configuration

See the [main README](../README.md) for the full quick start guide.

---

## Skill Template

See [`SKILL_TEMPLATE.md`](SKILL_TEMPLATE.md) for the canonical format when creating new domain skills.
