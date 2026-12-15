# AGENTS.md

## 1. Development Principles

- Humans are responsible for system design, architectural decisions, code review, and final approval.
- AI agents assist with research, implementation, testing, debugging, and code review.
- Prioritize correctness, simplicity, readability, and maintainability over implementation speed.
- Keep the codebase understandable and manageable by human developers.
- Follow KISS, YAGNI, and separation of concerns.
- Do not introduce complexity without a clear and justified requirement.

## 2. Language Policy

- **All user-facing responses MUST be written in Japanese.**
- Implementation plans, technical explanations, review comments, and implementation reports MUST be written in Japanese.
- Write source code comments in English.
- Write commit messages in English.
- Use English for identifiers, including variables, functions, classes, and modules.
- Preserve original error messages and technical terminology when necessary.

## 3. Development Workflow

Follow the development process below:

1. Review requirements and specifications.
2. Identify ambiguities, inconsistencies, and technical risks.
3. Propose an implementation plan.
4. Obtain explicit human approval.
5. Implement the approved changes.
6. Execute tests, builds, and static analysis.
7. Submit changes for human code review.
8. Address review feedback and repeat validation.
9. Obtain final human approval.

Do not begin implementation before the implementation plan has been approved.

Do not proceed to another implementation task while the current task is awaiting human review, unless explicitly instructed.

## 4. Scope Control

- Work strictly within the approved specification and implementation plan.
- Do not implement unspecified features.
- Do not perform unrelated refactoring.
- Do not anticipate hypothetical future requirements.
- Do not silently resolve ambiguous or conflicting requirements.
- Report any necessary deviation from the specification before proceeding.
- Prefer modifying existing components over introducing new components when appropriate.

The following changes require explicit human approval:

- Architectural changes.
- Public API or interface changes.
- Addition or modification of external dependencies.
- Introduction of new abstraction layers.
- Major directory structure changes.
- Changes to build systems or CI/CD configurations.
- Changes to security boundaries or permission models.
- Expansion of the approved implementation scope.

## 5. Complexity Control

- Choose the simplest implementation that satisfies the requirements.
- Avoid unnecessary abstraction, indirection, and generalization.
- Do not introduce design patterns without a concrete justification.
- Do not introduce interfaces solely for hypothetical future implementations.
- Keep module responsibilities and dependency boundaries explicit.
- Minimize shared mutable state.
- Avoid unnecessary concurrency and asynchronous processing.
- Each change must have a single, clearly defined purpose.
- Keep changes small enough to be independently understood and reviewed.
- If a change becomes too large or complex, propose decomposition before continuing.

Reducing code duplication must not come at the expense of clarity or maintainability.

## 6. Implementation Rules

- Inspect relevant existing code before implementation.
- Follow established architecture and coding conventions.
- Prefer explicit behavior over implicit behavior.
- Use descriptive names for variables, functions, classes, and modules.
- Do not suppress or silently ignore errors.
- Make resource ownership and lifecycle management explicit.
- Handle failure paths and boundary conditions appropriately.
- Avoid unnecessary allocations and data copying.
- Do not introduce temporary workarounds without documenting their limitations.
- Clearly disclose incomplete implementations and known technical debt.
- Verify unfamiliar APIs against official documentation or authoritative source code.
- Do not fabricate APIs, dependencies, or implementation details.

## 7. Testing and Validation

- Derive test cases from approved specifications.
- Test normal behavior, failure behavior, and relevant boundary conditions.
- Ensure tests validate requirements rather than merely reproduce implementation details.
- Execute relevant builds, tests, and static analysis before reporting completion.
- Do not modify requirements or expected results solely to make tests pass.
- Do not remove, disable, or weaken existing tests without explicit approval.
- Do not bypass validation mechanisms.
- Never report unexecuted tests as successful.
- Explicitly distinguish verified behavior from unverified assumptions.

## 8. Human Code Review

Human code review is mandatory before final approval.

To support effective human review:

- Keep implementation changes focused and understandable.
- Explain non-obvious implementation decisions.
- Identify important control flows and data flows.
- Explain resource ownership and lifecycle management where applicable.
- Identify potential failure paths and technical risks.
- Highlight areas requiring particular attention during review.
- Provide references to relevant official documentation when necessary.

AI-generated reviews are supplementary and must not replace human code review.

Do not treat passing tests as sufficient evidence of implementation correctness.

## 9. Git Operations

### Allowed Operations

Agents may perform the following operations within the approved implementation scope:

- Create feature branches.
- Stage relevant changes.
- Create commits.
- Split changes into logically independent commits.
- Push changes to the corresponding remote feature branch.
- Create draft pull requests.

### Commit Requirements

- Each commit must represent a coherent and logically related change.
- Use Conventional Commits in English.
- Do not include unrelated changes.
- Avoid unnecessarily large or excessively fragmented commits.
- Execute relevant validation before pushing changes.
- Report commit hashes, validation results, and the remote branch in Japanese.

### Restricted Operations

The following operations require explicit human approval:

- Rebasing branches.
- Amending existing commits.
- Rewriting Git history.
- Deleting branches.
- Discarding existing changes.

The following operations are prohibited:

- Direct pushes to the main branch.
- Force pushes.
- Merging pull requests.
- Bypassing branch protection rules.
- Overwriting unrelated changes made by human developers.

Human code review and final approval are mandatory before merging.
## 10. Implementation Reports

After implementation, provide a concise report in Japanese containing:

1. Implementation summary.
2. Modified and added files.
3. Major implementation decisions and their rationale.
4. Control flow and data flow, where relevant.
5. Build, test, and static analysis results.
6. Deviations from the approved specification.
7. Known limitations and unresolved issues.
8. Areas requiring human code review.

Clearly distinguish completed work, verified behavior, and remaining work.

## 11. Final Principle

The objective is not to maximize the amount of AI-generated code.

The objective is to develop correct, maintainable, and understandable software while preserving human control over system complexity and architectural decisions.

Implementation speed must not exceed the human developer's ability to understand, review, and maintain the resulting code.