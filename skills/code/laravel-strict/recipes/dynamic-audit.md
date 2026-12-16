# Recipe: Dynamic Audit — Live Vulnerabilities and Improvement Paths

## Source

Static recipes in this skill are a curated snapshot. Advisories appear, versions change, best practices evolve. A dynamic audit checks the project against live sources instead of trusting the snapshot.

## Problem

An audit built only from the 16-point checklist and the recipe list can pass a project that depends on a vulnerable package or misses recent framework fixes. The checklist covers problems published in the skill text; the world does not stop there.

## Bad signs

- Audit findings come only from the checklist and recipes.
- `composer audit` never ran in the project.
- Installed versions are older than the latest security releases of `laravel/framework`, `livewire/livewire`, or major dependencies.

## How to fix

Run live checks in addition to the static checklist and tie every finding to the project's exact versions.

**1. Dependency advisories (local, no key needed):**

```bash
composer audit                 # friendsofphp/advisories against composer.lock
composer audit --format=json   # for processing
```

**2. Stack security advisories (GitHub):**

Check GitHub Security Advisories for `laravel/framework`, `livewire/livewire`, `nunomaduro/essentials`, `moonshine/moonshine`, and top-level dependencies from `composer.lock`:

```bash
gh api repos/laravel/framework/security-advisories --jq '.[].ghsa_id'
```

**3. Web search for current issues (the agent's built-in search — no API key needed):**

- `<package> <installed version> vulnerability advisory`
- `Laravel <major version> breaking changes and best practices`
- `<framework> security release <current year>`

Look for: known vulnerabilities affecting the installed versions, the fixed versions, and newly recommended practices relevant to the project code.

**4. Report:**

- Each finding: package + installed version → advisory reference → fixed version or action.
- Separate "affects this project" from "theoretical / different version".
- Merge with static findings; priority: known exploitable issues first, then checklist gaps, then style.

## When not to apply

- Trivial one-file fixes — a full dynamic audit is overkill.
- Air-gapped or offline environment — fall back to static recipes and state that live checks were skipped.

## Related recipes

- `quick-audit.md`
- `16-point-checklist.md`