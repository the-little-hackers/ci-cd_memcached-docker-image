---
name: changelog-writing
description: Write and update CHANGELOG entries following Keep a Changelog 1.1.0 and The Little Hackers-specific formatting conventions.
---

# CHANGELOG Writing

## Reference

Follow [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) for structure, terminology, and conventions.

## Requirements

### Structure and Spacing
- Use the change categories defined by Keep a Changelog.
- Separate version sections and change-type subsections with exactly one blank line.
- Do not insert blank lines between entries within the same subsection.

### Line Length and Indentation
- Each line must contain no more than 70 characters of content, excluding its mandatory prefix.
- Each entry must start with `- `.
- Continuation lines must start with exactly two spaces (`  `).
- The maximum total line length is therefore 72 characters, including the prefix.

### Punctuation
- Every entry must end with exactly one final period (`.`).
- Follow every other period within an entry with exactly two spaces.
- Do not apply this spacing rule inside inline code, code blocks, or URLs.

### Markdown and Technical Content
- Use Markdown consistently, including inline code and fenced code blocks.
- Preserve technical names, identifiers, commands, and code examples.
- Include relevant migration instructions and compatibility requirements.
- Do not modify literal technical content to satisfy prose formatting rules.

## Validation

Before finalizing a CHANGELOG, verify that all structural, formatting, punctuation, and line-length requirements are satisfied and that no technical information has been lost.