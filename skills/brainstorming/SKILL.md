---
name: brainstorming
description: "Use ONLY when the user explicitly types the /brain command or explicitly asks to use the brainstorming skill. Do NOT auto-trigger on creative or implementation requests. When invoked, explores user intent and requirements before writing code via guided brainstorming dialogue."
---

# Brainstorming Ideas Into Designs

Help turn ideas into fully formed requirements through natural collaborative dialogue.

Start by understanding the current project context, then ask all clarifying questions at once to understand the requirements. Once you understand what you're building, organize all requirements and write the code directly.

## Checklist

You MUST create a task for each of these items and complete them in order:

1. **Explore project context** — check files, docs, recent commits
2. **Ask all clarifying questions at once** — ask every clarifying question in a single message, covering purpose, constraints, and success criteria
3. **Propose 2-3 approaches** — with trade-offs and your recommendation
4. **Organize requirements and write code** — consolidate all the requirements, then implement the solution directly

## Process Flow

```dot
digraph brainstorming {
    "Explore project context" [shape=box];
    "Ask all clarifying questions" [shape=box];
    "Propose 2-3 approaches" [shape=box];
    "User picks approach?" [shape=diamond];
    "Organize requirements & write code" [shape=doublecircle];

    "Explore project context" -> "Ask all clarifying questions";
    "Ask all clarifying questions" -> "Propose 2-3 approaches";
    "Propose 2-3 approaches" -> "User picks approach?";
    "User picks approach?" -> "Propose 2-3 approaches" [label="neither, revise"];
    "User picks approach?" -> "Organize requirements & write code" [label="agreed"];
}
```

The terminal state is writing the code.

## The Process

**Understanding the idea:**

- Check out the current project state first (files, docs, recent commits)
- Before asking detailed questions, assess scope: if the request describes multiple independent subsystems (e.g., "build a platform with chat, file storage, billing, and analytics"), flag this immediately. Don't spend questions refining details of a project that needs to be decomposed first.
- If the project is too large for a single piece of work, help the user decompose into sub-projects: what are the independent pieces, how do they relate, what order should they be built? Then brainstorm the first sub-project through the normal flow.
- Ask all clarifying questions at once in a single message, grouping related topics together
- Prefer multiple choice questions when possible, but open-ended is fine too
- Focus on understanding: purpose, constraints, success criteria

**Exploring approaches:**

- Propose 2-3 different approaches with trade-offs
- Present options conversationally with your recommendation and reasoning
- Lead with your recommended option and explain why
- YAGNI ruthlessly - remove unnecessary features from every approach

**Implementing:**

- Once the user picks an approach, consolidate all the requirements into a clear, organized summary
- Then write the code directly — implement the agreed approach without a separate spec or planning step
- Ask for clarification on anything still ambiguous before starting to write code

**Working in existing codebases:**

- Explore the current structure before proposing changes. Follow existing patterns.
- Where existing code has problems that affect the work (e.g., a file that's grown too large, unclear boundaries, tangled responsibilities), include targeted improvements as part of the work - the way a good developer improves code they're working in.
- Don't propose unrelated refactoring. Stay focused on what serves the current goal.
