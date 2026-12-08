# AGENTS

## Markdown and typography

- Write all Markdown files according to the [markdownlint_rules]
- Use the repository's markdownlint configuration
- If no configuration exists, use markdownlint defaults
- Use Russian and English letters, digits, and ASCII punctuation
  in newly written prose
- Use ordinary spaces, hyphens, straight quotes, and three dots
- In source code, comments, and UI strings, use straight ASCII quotes
  and ordinary ASCII punctuation as well
- Write comparison operators as `>=` and `<=`
- Do not introduce typographic dashes, smart quotes, or emoji
- Do not normalize unrelated existing text as part of another task

## Scope of changes

- Make focused changes that solve the requested problem
- Avoid unrelated refactoring, renaming, and formatting
- Follow existing architecture, naming, and code style
- Reuse existing helpers and dependencies when appropriate
- Add dependencies only when the task requires them
- Explain why any new dependency is needed
- Change dependency versions and lockfiles only when relevant
- Update documentation when behavior, configuration, or usage changes
- Regenerate generated files from their sources instead of editing
  generated output manually

## Git

- Never commit changes in Git
- Never amend existing commits
- Leave your changes uncommitted
- Do not push changes unless explicitly requested
- Do not discard existing changes or rewrite Git history without
  an explicit instruction to do so

## Verification

- Use the project's existing commands and tools
- Run checks relevant to the changed behavior
- Add or update tests when they meaningfully verify the change
- For bug fixes, add a regression test when practical
- Do not disable checks or weaken tests just to make them pass
- Review the final diff for accidental or unrelated changes
- Report which checks ran and whether they passed
- If a check could not run, explain why
- Never claim that a check passed unless it actually ran successfully

[markdownlint_rules]: https://github.com/DavidAnson/markdownlint/blob/main/doc/Rules.md
