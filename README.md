<div align="center">

<img src="docs/images/logo.svg" alt="ng-mates logo: a smiling mate gourd" width="160">

# ng-mates

**Your Angular dream team for Claude Code.<br>One builds it, one breaks it, one tells you the truth.**

[![Angular 22](https://img.shields.io/badge/Angular-22-dd0031?logo=angular&logoColor=white)](https://angular.dev)
[![Tests: Vitest](https://img.shields.io/badge/tests-Vitest-6e9f18?logo=vitest&logoColor=white)](https://vitest.dev)
[![Claude Code plugin](https://img.shields.io/badge/Claude%20Code-plugin-d97757?logo=anthropic&logoColor=white)](https://claude.com/claude-code)
[![License: MIT](https://img.shields.io/badge/license-MIT-6d28d9)](LICENSE)

[Install](#-install) · [Meet the mates](#-meet-the-mates) · [How to use them](#-put-them-to-work) · [What's inside](#-whats-in-the-gourd)

</div>

---

Every new Angular project starts the same way: explaining to your AI agent, *again*,
that it's not 2019. No, we don't need an `NgModule`. Yes, signals. Please, no `*ngIf`.

**ng-mates** settles that once. Install it and every project gets three Angular
specialists who already know the modern way to do things, share the same standards
and never commit behind your back.

## 🧉 Meet the mates

| | Mate | What they do | What they never do |
|:-:|---|---|---|
| 🛠️ | **`developer`** | Builds features, fixes, refactors and migrations, with unit tests. Writes a great README too | Add dependencies you didn't ask for |
| 💥 | **`tester`** | Tries to break your feature and leaves a failing test for each bug that affects users | Touch production code |
| 🔍 | **`reviewer`** | Checks bugs, tests, security, accessibility and performance, then gives a verdict | Edit a single file |

The tester and the reviewer didn't write the code, so they have no reason to be nice about it.

## 🚀 Install

In Claude Code:

```text
/plugin marketplace add Lauriacunia/ng-mates
/plugin install ng-mates@lauriacunia
```

Choose **user** scope to have the team in all your projects. That's it, no per-project setup.

<details>
<summary><b>Recommended: let them read their own guides without asking</b></summary>

<br>

The Angular guides live in the plugin's folder, outside your project, so Claude Code may ask
for permission to read them. To allow it once, add this rule to `~/.claude/settings.json`:

```json
{
  "permissions": {
    "allow": ["Read(~/.claude/plugins/cache/lauriacunia/**)"]
  }
}
```

</details>

## 🎯 Put them to work

Call each mate by name:

```text
@agent-ng-mates:developer add a product list page with search
@agent-ng-mates:tester look for edge cases in the product search
@agent-ng-mates:reviewer review my uncommitted changes
@agent-ng-mates:developer give this project a README worth reading
```

Or ask for the whole round:

```text
Build a product list with search using the ng-mates developer, then have the
tester and the reviewer check it, and fix what they find.
```

```mermaid
flowchart LR
    A[💡 Your idea] --> B[🛠️ developer]
    B --> C[💥 tester]
    C -- bugs found --> B
    C -- no bugs --> D[🔍 reviewer]
    D -- changes requested --> B
    D -- approved --> E[🚀 You commit]
```

Not every change needs the full team:

| Your change | Who to call |
|---|---|
| Small fix | 🛠️ |
| Normal feature | 🛠️ → 🔍 |
| Critical or complex feature | 🛠️ → 💥 → 🔍 |

## 🧪 Do they really catch things?

We gave them a product list with six bugs planted on purpose. Its only test was green.
Both the tester and the reviewer found all six, **plus a seventh we had missed**.
From the reviewer's report:

> **Verdict: CHANGES REQUESTED**
>
> `Math.floor(length / pageSize)` gets the page count wrong. With 7 matches it shows
> "Page 1 of 1", the Next button is disabled, and products 6 and 7 can never be reached.

Then we gave the reviewer a correct version, and it approved it. It's one small experiment,
not a benchmark, but it's the kind of teammate we want.

## ✨ The house rules

- **Signals first.** `signal()`, `computed()`, `linkedSignal()` and `httpResource()`. Effects only for real side effects.
- **Modern Angular 22.** Standalone, zoneless, `@Service()`, `inject()`, Signal Forms, `@if` / `@for` / `@defer`.
- **Tests that mean something.** Vitest, through the DOM, including error and empty states.
- **Accessible by default.** Semantic HTML and keyboard support aren't extras.
- **Your project is the boss.** Its `CLAUDE.md` and conventions always win. No opinions about your CSS library.

On an older Angular version? They check it first and use the most modern API it supports.

## 📦 What's in the gourd

| Piece | What it brings |
|---|---|
| 🤖 3 agents | [`developer`](agents/developer.md), [`tester`](agents/tester.md) and [`reviewer`](agents/reviewer.md) |
| 📐 [`angular-standards`](skills/angular-standards/SKILL.md) | The house rules, shared by the whole team |
| 🧪 [`angular-testing`](skills/angular-testing/SKILL.md) | Vitest inside Angular, including the traps that general Vitest advice walks into |
| 📝 [`awesome-readme`](skills/awesome-readme/SKILL.md) | READMEs with a cover, a live demo link, a diagram and a voice of their own |
| 📚 [`angular-developer`](skills/angular-developer/SKILL.md) | The official Angular skill, with more than 40 guides |
| 🌱 [`angular-new-app`](skills/angular-new-app/SKILL.md) | The official Angular skill for creating apps |
| 🔌 `angular-cli` MCP server | Live documentation search, builds and tests through the Angular CLI |

The skills also work without the agents: ask for Angular work as usual and Claude loads them when they're relevant.

## 🔄 Staying fresh

```text
/plugin marketplace update lauriacunia
```

Or turn on auto-update in `/plugin` → **Marketplaces**. A weekly workflow checks the official
Angular skills and opens a pull request when they change.

<details>
<summary><b>For maintainers</b></summary>

<br>

- Bump `version` in `.claude-plugin/plugin.json` with every change. Installed copies don't update otherwise.
- Don't edit `skills/angular-developer` or `skills/angular-new-app`: the sync overwrites them. Your own rules go in the other skills.
- The workflow needs **Settings → Actions → General → Allow GitHub Actions to create and approve pull requests**. To sync by hand, run `./scripts/sync-angular-skills.sh`.
- On a new Angular major, review `skills/angular-standards/SKILL.md` and the versions named in this README.

</details>

## 🤝 Contributing

Did a mate say something silly, or miss something obvious?
[Open an issue](https://github.com/Lauriacunia/ng-mates/issues) with what you asked and what you got.

## ⚖️ License and credits

[MIT](LICENSE). The `angular-developer` and `angular-new-app` skills come from
[angular/skills](https://github.com/angular/skills), copyright Google LLC, under the
[MIT License](third_party/angular/LICENSE). ng-mates is a community project, not affiliated
with the Angular team, Google or Anthropic.

---

<div align="center">

**Made with 🧉 and signals by [Laura Acuña](https://www.linkedin.com/in/lauriacunia)**, together with [Claude Code](https://claude.com/claude-code)

Questions, ideas or a bug that got away? [Let's connect on LinkedIn](https://www.linkedin.com/in/lauriacunia) 👋

</div>
