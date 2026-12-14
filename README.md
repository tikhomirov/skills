# Agent Skills Collection ⚡

[Кратко по-русски](README.ru.md)

A thematic collection of **Agent Skills** for AI coding assistants (**Claude Code**, **Codex**, **OpenCode**, **Pi**, **Cursor**, etc.).

Designed for modern **PHP 8.3+**, **Laravel 11/12/13**, **MoonShine Admin**, **Pest PHP**, **APIs & Webhooks**, **UI/UX Engineering**, and clean **OOP WordPress**.

---

## Experimental status: skills in development

Skills under `skills/in-dev/` are experiments, not the default workflow for this collection.

Do not activate them, rely on their instructions or install them by default. Work on them only when explicitly requested. The installer excludes `in-dev` entirely, including explicitly named skills. Existing external links are not removed automatically.

## Start here: install the shared skill collection

### 1. Install once

You need **Node.js 20+** and Git. Obsidian is not required.

```bash
git clone https://github.com/tikhomirov/skills.git
cd skills
./install.sh --dry-run
./install.sh
```

`install.sh` installs the skill collection globally and links it to the detected agents.

Memory, history and automatic skill syncing are provided by a separate project — **[tikhomirov/aks](https://github.com/tikhomirov/aks)** (Agent Knowledge System). Install it separately:

```bash
git clone https://github.com/tikhomirov/aks.git
cd aks
./install.sh
```

Installing AKS also syncs this collection as a skill source, so you usually do not need to run both installers.

Already cloned? Start with `cd skills`. If linking fails due to permissions, use a user-owned Node.js installation rather than running the whole setup with sudo.

### 2. Project setup

AKS adds the project layer. Inside a project, after installing AKS:

```bash
aks project init
aks doctor --project
```

This creates `AGENTS.md`, `.ai/`, registers the project and links project skills. Agents get a short bootstrap (`~/.config/aks/policy/bootstrap.md`); deeper memory is loaded only on demand with `aks recall` or `aks history`.

## 📦 Included Skills and Frameworks

Verify recommendations and actual diffs before and after changes. Do not use the experimental `code-improvement` skill as a required review process.

| Skill | Description | Location |
|---|---|---|
| **`seo-getting-started`** | First conversation with a site owner: sites, goals, access and working rules; no audit or recurring checks without consent. | `skills/seo/seo-getting-started` |
| **`obsidian`** | Precise instructions for Obsidian tools and formats: Markdown, Properties/YAML, wiki links, Bases, Canvas and the application's CLI. | `skills/tools/obsidian` |
| **`code-improvement`** | **In development.** Experimental improvement instructions; not a required workflow. | `skills/in-dev/code-improvement` |
| **`moonshine`** | Comprehensive toolkit for building, configuring, and extending Laravel **MoonShine** admin panels (MoonShine 4.x & 3.x). Deep-dive references for ModelResources, CRUD pages, relationships, FormBuilder, TableBuilder, and Blade components. | `skills/code/moonshine` |
| **`laraway`** | Core philosophy, conventions, and pragmatic architecture of **The Laravel Way** (laraway.github.io, Laracasts, community practices). Anti-pattern prevention (no cargo-cult repositories, no N+1, lean controllers, native PHP vs magic balance). | `skills/code/laraway` |
| **`laravel-strict`** | Strict model enforcement (`nunomaduro/essentials`), auto eager loading, immutable dates, HTTP client fakes, Livewire security patterns, and 28 actionable recipes. | `skills/code/laravel-strict` |
| **`pest-testing`** | Pest PHP v3/v4 testing guide for Laravel: Feature/Unit tests, Architecture tests (`arch()`), datasets, and mocking external services (`Http::fake()`, `Queue::fake()`, `Event::fake()`). | `skills/code/pest-testing` |
| **`api-integrations`** | Resilient external API integrations & webhook receivers: HMAC signature validation, idempotency keys, automatic retry backoff, sensitive data masking, and deduplication. | `skills/code/api-integrations` |
| **`wordpress-clean-plugin`** | Modern OOP WordPress development: archetypes (Micro, Combine, Super-plugins), PSR-11 DI container, `wp-queue` background processing, wp-kama performance snippets, mandatory 2FA, restricted REST API, and full project security audit. | `skills/code/wordpress-clean-plugin` |
| **`dandy-style`** | Dandy Code philosophy and 22 structured recipes for clean, idiomatic, readable PHP/Laravel code without unnecessary boilerplate. | `skills/code/dandy-style` |
| **`dandy-design`** | Concise MUST / SHOULD / NEVER rules for building accessible, responsive, fast, and delightful user interfaces. | `skills/ui-ux/dandy-design` |
| **`dandy-commit`** | Pre-commit git diff inspector to eliminate style drift, duplicate abstractions, and noisy AI-generated code smells before pushing. | `skills/engineering/dandy-commit` |

---

## 🚀 One-Line Installation

### Install Globally (All projects & agents)
```bash
curl -sSL https://raw.githubusercontent.com/tikhomirov/skills/main/install.sh | bash -s -- --global
```

### Install With AKS Memory (recommended)
```bash
git clone https://github.com/tikhomirov/aks.git
cd aks
./install.sh
```

AKS installs itself and syncs this skills collection as a source.

### Install Into Current Project Only
```bash
git clone https://github.com/tikhomirov/skills.git
cd skills
./bin/skills-install
```

`install.sh` installs globally. For selective skills use the CLI after cloning: `./bin/skills-install --global obsidian laraway`.

---

## 🛠 CLI tools (Node.js 20+)

If you cloned the repository:

```bash
git clone https://github.com/tikhomirov/skills.git
cd skills
```

```bash
# Show available skills and options
./bin/skills-install --help

# Install globally or in the current working directory
./bin/skills-install --global
./bin/skills-install

# Install specific skills
./bin/skills-install --global moonshine pest-testing

# Register package commands in PATH
npm link
skills-install --help
```

Supported agent paths:
* **Global:** `~/.agents/skills/`, `~/.config/opencode/skills/`, `~/.claude/skills/`, `~/.pi/skills/`
* **Local:** `.agents/skills/`, `.opencode/skills/`, `.claude/skills/`, `.pi/skills/`

---

## The AKS layer

AKS lives in a separate repository: [tikhomirov/aks](https://github.com/tikhomirov/aks). It provides local memory, history search, project scopes, skills curation and background jobs, and can sync this collection as a skill source.

```bash
aks remember "Предпочитаю Pest" --scope global --type preference --key testing.framework
aks recall "какой тест-раннер?" --brief
aks history "что решили по деплою" --brief
aks project init
aks skills sync
```

See the [AKS guide](https://github.com/tikhomirov/aks/blob/main/docs/aks.md).

Thematic storage, category tree and safe multi-agent symlinks: [docs/skills-storage.md](docs/skills-storage.md).

Experimental entries live under `skills/in-dev/` and are excluded from discovery and installation.

## 📁 Repository Structure

```text
skills/
├── skills/                      # Main skills directory
│   ├── engineering/             # Workflow, Obsidian, reviews
│   ├── code/                    # PHP, Laravel, WordPress
│   ├── in-dev/                  # Experiments; never installed
│   ├── seo/                     # One directory + SKILL.md per skill
│   ├── tools/                   # Search and skill discovery
│   └── ui-ux/                   # Design and frontend
├── Memory/                      # Versioned shared knowledge (MEMORY.md + facts)
├── bin/                         # Executable entry points only
│   └── skills-install
├── src/
│   └── skills-install/          # Multi-agent skills installer
├── docs/
│   └── skills-storage.md
├── tests/
│   ├── check.mjs                # Syntax checker, invoked by npm run check / make check
│   └── skills-install/          # Installer tests
├── Makefile                     # Developer shortcuts
├── install.sh                   # Remote one-line curl installer
├── skill.sh                     # Compatibility wrapper for skills-install
└── README.md
```

---

## Development

```bash
make help            # List developer commands (default target)
make check           # Check JavaScript syntax
make test            # Run CLI and workflow tests
make install-local   # Install skills in this repository
make install-global  # Install skills globally
```

`make check` / `npm run check` executes `tests/check.mjs`: it checks JavaScript syntax in the executable entry points, source files and tests via `node --check`. It does not execute the application or replace `make test`. Tests use temporary directories, never a user's working project.

## 📄 License

MIT © [Aleksei Tikhomirov](https://github.com/tikhomirov)
