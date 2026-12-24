# Lab 02: Repository Guardrails

This lab adds repository-level checks for merge conflict markers, private keys, oversized files, whitespace, Terraform formatting and validation, and secret exposure.

## Ignore rules

The `.gitignore` excludes Terraform runtime and state artifacts, variable files, plans, crash logs, and local overrides.

The `.gitignore` also excludes `.squad/templates/`, `.squad/.first-run`, `.github/skills/`, `.copilot/`, and `.vscode/` as generated tool files recreated by the Squad CLI.

## Pre-commit hooks

Pre-commit 4.7.0 is used by the guardrails workflow, and the repository configuration pins `pre-commit-hooks` to `3e8a8703264a2f4a69428a0aa4dcb512790b2c8c` with the frozen `v6.0.0` label and Gitleaks to `83d9cd684c87d95d656c1458ef04895a7f1cbd8e` with the frozen `v8.30.1` label.

The configured hooks cover merge conflict markers, private-key files, large added files, final newlines, trailing whitespace, Gitleaks secret patterns, and Terraform formatting.

## Guardrails workflow

The `Guardrails` workflow runs on every pull request and on pushes to `main`, with read-only contents permission and a 15-minute timeout on `ubuntu-24.04`.

The workflow:

1. Checks out the full Git history with pinned `actions/checkout` and disables persisted credentials.
2. Configures pinned Terraform 1.17.3 with `hashicorp/setup-terraform`.
3. Installs pre-commit 4.7.0 and runs all configured hooks against all files.
4. Initializes the `infra/bootstrap` configuration without a backend and validates it.
5. Downloads Gitleaks 8.30.1, verifies the archive checksum, and extracts the binary.
6. Scans the full Git history for secrets.

SHA pins for GitHub Actions and the Gitleaks release make the exact third-party code or artifact used by the workflow reproducible.

Checksum verification compares the downloaded Gitleaks archive with the expected SHA-256 value `551f6fc83ea457d62a0d98237cbad105af8d557003051f41f3e7ca7b3f2470eb` before extraction.

The `--redact` Gitleaks option redacts detected secret values from scan output while still reporting the finding.

## Local setup

Run the following from the repository root:

```powershell
pipx install pre-commit==4.7.0
pre-commit install
pre-commit run --all-files --show-diff-on-failure
terraform -chdir=infra/bootstrap init -backend=false -input=false
terraform -chdir=infra/bootstrap validate
```

Pre-commit 4.7.0 should be available on `PATH` before running the hooks.
