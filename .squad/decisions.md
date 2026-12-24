# Squad Decisions

## Active Decisions

#### 2026-12-24: Lab 02 repository guardrails scope
**By:** Lead
**What:** Keep the agreed draft scope limited to: Infrastructure owns `.gitignore`, `.pre-commit-config.yaml`, `.github/workflows/guardrails.yml`, and `.github/dependabot.yml`; Security owns `.github/CODEOWNERS` and `SECURITY.md` and reviews all files; Docs owns `docs/lab02-repo-guardrails/README.md`. Unknown refs, revisions, and Terraform version remain `REPLACE_ME`. The guardrails workflow performs `contents: read` permission and full-history Gitleaks. No additional workflow is requested. Do not run tests, commits, or pushes.
**Why:** This records the user-mandated constraints and approved file ownership without inventing implementations or versions.

## Governance

- All meaningful changes require team consensus
- Document architectural decisions here
- Keep history focused on work, decisions focused on direction
