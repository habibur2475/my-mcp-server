# Project Knowledge — Start Here

> The entry point for understanding, navigating, and maintaining the project's documentation.

## 1. Purpose

This directory is the canonical knowledge base for the project. It keeps product decisions, requirements, architecture, implementation guidance, and project progress in one structured location.

Documentation must be clear enough for both developers and AI coding agents to understand the project without relying on undocumented assumptions.

## 2. How to Use This Directory

1. Read this file first.
2. Open [MASTER_INDEX.md](./MASTER_INDEX.md) to find the relevant documentation.
3. Check [PROJECT_STATUS.md](./PROJECT_STATUS.md) before starting work to understand what is confirmed, in progress, blocked, or not yet started.
4. Read the relevant specification before changing code.
5. Update the applicable documentation whenever an approved project decision or implementation status changes.

## 3. Documentation Rules

- Treat approved project documentation as the source of truth.
- Do not invent requirements, features, APIs, schemas, or implementation status.
- Clearly distinguish **Confirmed**, **Proposed**, **In Progress**, **Blocked**, and **Not Started**.
- Record important decisions, their rationale, and their impact.
- Keep documentation consistent across product, architecture, security, data, and implementation sections.
- Prefer focused documents with clear headings and cross-links.
- Update the master index when files are added, renamed, or removed.
- Never document secrets, credentials, private keys, or production tokens.

## 4. Project Principles

The current product direction is a unified digital ecosystem combining career development, learning, creator capabilities, and commerce.

The project should prioritize:

- A coherent, unified user experience.
- Secure identity, authorization, and data ownership.
- Reliable financial records and transparent earning workflows.
- Modular architecture with clear service boundaries.
- Accessibility, responsive design, and maintainability.
- Measurable performance, observability, and operational readiness.
- Incremental delivery with verification at each stage.

These principles are direction-setting context; detailed requirements must be defined in their respective specifications.

## 5. For Developers and AI Agents

Before making a change:

- Inspect the existing code and relevant documentation.
- Identify dependencies and affected modules.
- Follow established naming, formatting, and architectural conventions.
- Avoid duplicate implementations and unnecessary abstractions.
- Validate inputs and enforce authorization at trusted boundaries.
- Use parameterized database operations and secure secret handling.
- Add or update tests for behavior changes.
- Do not claim work is complete until it has been verified.

If documentation conflicts, do not silently choose one version. Identify the conflict and resolve it through an explicit project decision.

## 6. Maintenance

Keep this directory synchronized with the actual project. A document must never claim that a feature, test, deployment, or milestone is complete unless there is evidence in the repository or an approved project record.

**Next:** [Open the Master Index](./MASTER_INDEX.md).
