---
name: local-clone-workflow
description: Use for any code, documentation or configuration change in a The Little Hackers repository. Work directly in the developer's local clone, on an issue-specific branch, and leave changes uncommitted for review.
---

# Local Clone Workflow

## Where to Make Changes

- Make all code, documentation and configuration changes directly in the developer's local repository clone.
- Never work exclusively in a cloud environment or deliver patches or bundles for manual application.
- Cloud environments may be used for temporary builds or testing, but all changes must be transferred to the local clone before being reported as complete.
- If the local clone is unavailable, request access to the appropriate repository location and wait. Do not silently fall back to cloud-based development.

## Branch and Review

- Create branches in the local clone, following Conventional Branch naming conventions (e.g. `feature/issue-<number>-<short-description>`, `bugfix/...`).
- Use one branch per GitHub issue.
- Never use `claude/...` as a branch prefix.
- Leave all changes uncommitted for review in the developer's IDE.
- Only commit, push or open a pull request (`Closes #<issue>`) when explicitly authorized by the user.

## Housekeeping

- Remove temporary files created during development.
- Do not leave Git lock files or other unnecessary artifacts.
- Never include references to the AI agent, AI assistant, or its involvement in commit messages, pull requests, issues, comments, or any other project-related content.
- Do not add AI-generated-by attribution, co-author references, signatures, or similar metadata.
