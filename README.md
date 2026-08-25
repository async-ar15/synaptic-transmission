<p align="center">
  <img src="st-banner.png" alt="Synaptic Transmission Banner" width="100%">
</p>

<h1 align="center">Synaptic Transmission</h1>

<p align="center">
  <em>An AI-native engineering framework that teaches coding agents to think in structured loops.</em>
</p>

<p align="center">
  <a href="#what-is-this">What Is This?</a> •
  <a href="#architecture">Architecture</a> •
  <a href="#quick-start">Quick Start</a> •
  <a href="#the-loop-g0g6">The Loop</a> •
  <a href="#skills">Skills</a>
</p>

---

## What Is This?

Synaptic Transmission is a **self-contained framework** that turns any AI coding agent (Claude, Hermes, Codex) into a structured software engineer. It doesn't write code for you — it gives your agent a **thinking process**: a set of loops, gates, skills, and state-tracking files that ensure every milestone is planned, built, verified, and documented.

The core idea: **the agent forgets; the repo doesn't.** All project state lives on disk in `.synaptic/` — markdown, JSON, HTML — so any agent can pick up where another left off.

---

## Architecture

The system has two components that work together:

```mermaid
graph TB
    subgraph ST["🧠 Synaptic Transmission"]
        direction TB
        subgraph Spine["The Spine — .synaptic/"]
            S1["synaptic.md — The Ritual (G0–G6)"]
            S2["LOOPS.md — 5 Loops + 5 Anti-Slop Gates"]
            S3["DONE.html — Definition of Done"]
            S4["PLAN.md — Milestone List"]
            S5["context-graph.json — What Breaks What"]
            S6["KICKOFF.md — Cold Session Resume"]
            S7["implementation-notes.html — Live State"]
        end
        subgraph Engine["The Engine — engine/"]
            E1["agentic-swe-master — 20-Phase Orchestrator"]
            E2["7 Domain Skills"]
            E3["1,000+ Concept Wiki Pages"]
        end
    end

    Spine -->|"loads skills from"| Engine
    Engine -->|"writes state to"| Spine

    style ST fill:#0d1117,stroke:#58a6ff,stroke-width:2px,color:#c9d1d9
    style Spine fill:#161b22,stroke:#3fb950,stroke-width:2px,color:#c9d1d9
    style Engine fill:#161b22,stroke:#f0883e,stroke-width:2px,color:#c9d1d9
```

| Component | What It Does |
|---|---|
| **The Spine** (`.synaptic/`) | State tracking, workflow orchestration, loop definitions, project knowledge. Created per-project by `scaffold.sh`. |
| **The Engine** (`engine/`) | The knowledge layer — a master orchestrator skill, 7 domain skills, and a wiki of 1,000+ concept pages extracted from canonical engineering texts. Installed globally. |

---

## What's Inside

```
synaptic-transmission/
├── install.sh                      # One-command installer for all agents
├── make-zip.sh                     # Package for distribution
├── synaptic.md                     # The ritual — how to set up a project
├── AGENT-ADAPTERS.md               # Agent-specific mappings (Claude, Hermes, Codex)
│
├── skills/                         # Synaptic-specific skills
│   ├── synaptic/SKILL.md           #   The main workflow skill
│   └── explain-diff-html/SKILL.md  #   Visual diff explanations
│
├── tools/
│   ├── scaffold.sh                 #   Scaffolds .synaptic/ into a project
│   └── graphizer.mjs               #   Builds context-graph.json
│
├── templates/                      # Template files for .synaptic/ scaffolding
│   └── .synaptic/                  #   LOOPS.md, DONE.html, PLAN.md, etc.
│
└── engine/                         # The knowledge engine (8 skills + wiki)
    ├── skills/
    │   ├── orchestrator/agentic-swe-master/   # Master orchestrator
    │   ├── swe-foundations/                    # 6 core engineering skills
    │   └── mlops/                             # AI/LLM-specific skills
    └── wiki/                                  # 1,000+ concept pages
        ├── clean-architecture/                #   174 pages
        ├── pragmatic-programmer/              #   222 pages
        ├── release-it/                        #   119 pages
        ├── designing-data-intensive-apps/     #   90 pages
        ├── distributed-systems/               #   76 pages
        ├── security-engineering/              #   178 pages
        └── llmops-ai-agents/                  #   143 pages
```

---

## Quick Start

```bash
# 1. Clone the repo
git clone https://github.com/async-ar15/synaptic-transmission
cd synaptic-transmission

# 2. Install (detects Claude, Hermes, Codex — installs into all)
chmod +x install.sh
./install.sh

# 3. Scaffold a new project
cd <your-project>
$SYNAPTIC_ROOT/tools/scaffold.sh .
# → prompts for: cheap model, flagship model, router skill, budget, max iters

# 4. Build the context graph
node $SYNAPTIC_ROOT/tools/graphizer.mjs . --write

# 5. Start the loop — invoke the 'synaptic' skill in your agent and run G0–G6
```

---

## The Loop (G0–G6)

Every project begins with a **7-step ritual** that forces the agent to think before it codes:

```mermaid
graph LR
    G0["G0<br/>Existence<br/>Pre-Flight"]
    G1["G1<br/>Cognitive<br/>Job"]
    G2["G2<br/>Invariants"]
    G3["G3<br/>Wiki<br/>Seeding"]
    G4["G4<br/>Definition<br/>of Done"]
    G5["G5<br/>Milestone<br/>Slicing"]
    G6["G6<br/>Kickoff"]

    G0 --> G1 --> G2 --> G3 --> G4 --> G5 --> G6

    style G0 fill:#238636,stroke:#2ea043,color:#ffffff
    style G1 fill:#1f6feb,stroke:#388bfd,color:#ffffff
    style G2 fill:#1f6feb,stroke:#388bfd,color:#ffffff
    style G3 fill:#1f6feb,stroke:#388bfd,color:#ffffff
    style G4 fill:#1f6feb,stroke:#388bfd,color:#ffffff
    style G5 fill:#1f6feb,stroke:#388bfd,color:#ffffff
    style G6 fill:#da3633,stroke:#f85149,color:#ffffff
```

| Phase | What Happens |
|---|---|
| **G0** | Pre-flight check — is anything already built? Don't rebuild it. |
| **G1** | Define the cognitive job — what thinking should the system perform? |
| **G2** | Add 2–3 invariants to `context-graph.json` — the rules that define "not broken" |
| **G3** | Seed `wiki/index.md` with pointers to the engine concept pages your project touches |
| **G4** | Fill the definition of done in `DONE.html` |
| **G5** | Slice `PLAN.md` into milestones — every milestone needs one exact demo command |
| **G6** | Fill `KICKOFF.md` and confirm every box on the output checklist is true |

After G6, the **BUILD loop** begins: `L1 BUILD → L2 DEBUG → L3 RESEARCH → L4 VERIFY → repeat`.  
Every iteration passes 5 anti-slop gates. L4 VERIFY always runs in a **separate model/session** — the maker never grades itself.

---

## Skills

### Synaptic Skills (installed at project level)

| Skill | Purpose |
|---|---|
| `synaptic` | The main workflow skill — drives G0–G6 and the BUILD loop |
| `explain-diff-html` | Generates visual HTML explanations of code changes during L4 VERIFY |

### Engine Skills (installed globally)

```mermaid
graph TD
    Master["🎯 agentic-swe-master<br/>20-Phase Orchestrator"]

    Master --> EM["engineering-mindset<br/>Quality, trade-offs, pragmatism"]
    Master --> MA["modular-architecture<br/>Boundaries, SOLID, clean layers"]
    Master --> PR["production-readiness<br/>Stability patterns, circuit breakers"]
    Master --> DS["distributed-systems<br/>Consistency, fault tolerance"]
    Master --> SE["security-engineering<br/>Threat modeling, crypto, access control"]
    Master --> DE["data-systems-engineering<br/>Storage, replication, streaming"]
    Master --> LM["llmops-ai-agents<br/>Agent architecture, RAG, evaluation"]

    style Master fill:#f0883e,stroke:#d18616,color:#0d1117
    style EM fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style MA fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style PR fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style DS fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style SE fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style DE fill:#161b22,stroke:#58a6ff,color:#c9d1d9
    style LM fill:#161b22,stroke:#58a6ff,color:#c9d1d9
```

| Skill | Domain | Wiki Source |
|---|---|---|
| `agentic-swe-master` | 20-phase production lifecycle, diagnostic routing, cross-domain rules | All domains |
| `engineering-mindset` | Quality decisions, trade-offs, pragmatism, estimation | *The Pragmatic Programmer* (222 pages) |
| `modular-architecture` | Boundaries, dependency direction, SOLID, clean layers | *Clean Architecture* (174 pages) |
| `production-readiness` | Stability patterns, timeouts, circuit breakers, operability | *Release It!* (119 pages) |
| `distributed-systems` | Consistency models, fault tolerance, naming, coordination | *Distributed Systems* (76 pages) |
| `security-engineering` | Threat modeling, cryptography, access control, privacy by design | *Security Engineering* (178 pages) |
| `data-systems-engineering` | Storage engines, replication, partitioning, transactions, streaming | *Designing Data-Intensive Applications* (90 pages) |
| `llmops-ai-agents` | Agent architecture, RAG, evaluation, observability, guardrails | LLMOps corpus (143 pages) |

---

## Design Principles

- **The agent forgets; the repo doesn't.** State lives on disk in `.synaptic/`, never only in context.
- **Maker ≠ checker.** L4 VERIFY is always a separate context/model. "Done" is a verdict, not a vibe.
- **Gates are computed, not narrated.** Run the command, paste the exit code.
- **G0 before every milestone.** Never rebuild what already exists.
- **Cheap driver, flagship for hard hops.** Loops assume the driver is not a flagship model.

---

## Why It's Portable

The spine is just markdown + JSON + HTML — every agent reads those. The only agent-specific things (how you invoke a skill, run a loop, spawn a verifier) live in **one file**: [`AGENT-ADAPTERS.md`](AGENT-ADAPTERS.md). Swap agents without touching the spine.




