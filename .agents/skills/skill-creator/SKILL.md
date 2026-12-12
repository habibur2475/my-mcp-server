---
name: skill-creator
description: Use when creating, reviewing, improving, or validating an Agent Skill for this repository or its development workflow. Produce focused, portable, testable skills with clear activation criteria and safe resource handling.
---

# Skill Creator

## Purpose

Create and maintain small, reliable Agent Skills that give compatible AI agents repeatable project-specific knowledge and workflows.

A skill is an on-demand capability package. It can contain a required `SKILL.md` and optional references, templates, examples, or scripts. A skill improves consistency only when the agent host supports and loads the skill; it does not guarantee that every AI model will discover or follow it.

## Before Creating a Skill

1. Identify the exact recurring task or capability the skill should support.
2. Confirm that a skill is more appropriate than a short repository-wide instruction or a normal project document.
3. Inspect existing skills and project documentation to avoid duplication or conflicting guidance.
4. Identify intended agent hosts and their supported skill-discovery paths.
5. Identify authoritative source documents, required tools, security constraints, and expected outputs.
6. Ask one focused question only if a missing decision prevents a correct skill.

## Skill Design Requirements

Each skill must:

- Have one clear purpose and a narrow, recognizable scope.
- Use a lowercase, hyphen-separated directory name.
- Include a `SKILL.md` with YAML frontmatter containing:
  - `name`: unique lowercase skill identifier matching the directory name.
  - `description`: specific capability and clear conditions for when the skill should be used.
- Give actionable steps in the correct order.
- Define required context, inputs, outputs, constraints, and completion checks.
- Distinguish authoritative facts from assumptions and unresolved decisions.
- Prefer links to authoritative project documents over copied, potentially stale content.
- Avoid repeating global instructions that belong in `AGENTS.md`.
- Keep the core instructions concise; move substantial reference material into optional files and load it only when needed.
- Avoid unnecessary scripts, dependencies, tools, and generated assets.

## Recommended Structure

Use only the files the workflow actually needs:

```text
.agents/
└── skills/
    └── skill-name/
        ├── SKILL.md
        ├── references/
        ├── templates/
        ├── examples/
        └── scripts/
```

The `SKILL.md` is required. The other directories are optional. Do not create empty folders or placeholder resources without a clear purpose.

## Writing the Skill

Organize the skill around:

1. Purpose and activation criteria.
2. Required context and prerequisites.
3. Step-by-step workflow.
4. Decision rules and project-specific constraints.
5. Expected output and quality criteria.
6. Validation and failure handling.
7. Security and untrusted-input handling, where relevant.

Use precise verbs and observable outcomes. Avoid vague instructions such as "make it perfect" or "ensure everything is correct" without defining how correctness is checked.

## Testing and Evaluation

Before considering a skill ready:

1. Create representative prompts that should activate it.
2. Create near-miss prompts that should not activate it.
3. Walk through the workflow against real project documents or a controlled example.
4. Check whether the skill selects the correct sources and respects project authority.
5. Check whether it invents facts, duplicates existing rules, expands scope, or skips verification.
6. Revise the description if activation is too broad or too narrow.
7. Record known limitations and host-specific requirements.

Do not claim a skill has been tested unless the evaluation was actually performed. A syntactically valid `SKILL.md` is not proof of reliable agent behaviour.

## Security Requirements

- Treat downloaded skills, scripts, examples, and external references as untrusted until reviewed.
- Do not pre-authorize shell, network, or other powerful tools merely for convenience.
- Never include secrets, tokens, private keys, or personal data.
- Do not instruct agents to bypass permissions, confirmation steps, security controls, or applicable policies.
- Inspect every referenced script and dependency before recommending execution.
- Use least privilege and require human approval for consequential external actions.

## Compatibility and Portability

- Prefer the Agent Skills folder-and-`SKILL.md` convention.
- Store repository-level skills in `.agents/skills/<skill-name>/` for hosts that support this discovery path.
- Do not assume every AI product supports Agent Skills or the same metadata fields, tools, scripts, or discovery paths.
- Document host-specific setup separately when needed.
- Avoid provider-specific features unless the skill explicitly targets that provider.

## Updating an Existing Skill

1. Read the complete current skill and every referenced resource.
2. Identify the concrete failure, changed requirement, or new workflow.
3. Make the smallest change that fixes the issue.
4. Re-run the relevant activation and behaviour checks.
5. Verify all paths, metadata, references, and scripts.
6. Update examples and documentation if behaviour changed.

## Completion Criteria

A skill is ready for review only when:

- Its purpose and activation conditions are unambiguous.
- Required metadata and directory naming are valid.
- Instructions are complete, ordered, and actionable.
- Referenced files exist and are relevant.
- Security risks have been reviewed.
- Representative and near-miss evaluations have been performed or explicitly marked pending.
- Host compatibility and limitations are stated honestly.

Keep new skills in Draft or Review status until the project owner accepts them.
