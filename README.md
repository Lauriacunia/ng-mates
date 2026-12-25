# Angular Developer

A Claude Code plugin that adds an expert Angular developer to any project. It targets **Angular 22** and follows the official Angular guidance.

## Install

Inside Claude Code:

```
/plugin marketplace add Lauriacunia/angular-developer-agent
/plugin install angular-developer@lauriacunia
```

Install it at user scope to have it in all your projects.

### Let it read its own guides

The official guides live in the plugin's folder, outside your project, so Claude Code may ask for permission to read them. To allow it once for every project, add this rule to `~/.claude/settings.json`:

```json
{
  "permissions": {
    "allow": ["Read(~/.claude/plugins/cache/lauriacunia/**)"]
  }
}
```

## What's inside

| Piece | Purpose |
| --- | --- |
| `developer` agent | Implements features, fixes, refactors and migrations, with tests |
| `angular-standards` skill | The rules this plugin always applies: signals, `@Service()`, Signal Forms, Vitest and more |
| `angular-developer` skill | Official Angular skill with detailed guides |
| `angular-new-app` skill | Official Angular skill for creating apps |
| `angular-cli` MCP server | Official documentation search, best practices, build and test tools |

## Use

Ask for Angular work as usual and the skills load when relevant. To delegate a whole task to the agent:

```
@agent-angular-developer:developer add a product list page with search
```

Keep project-specific rules (CSS library, design system, language, folders) in that project's `CLAUDE.md`. They take priority over the plugin.

## Update

Installed copies, from Claude Code:

```
/plugin marketplace update lauriacunia
```

Or turn on auto-update for the marketplace in `/plugin` → **Marketplaces**.

This repository:

- A weekly workflow opens a pull request when the official skills change. It needs **Settings → Actions → General → Allow GitHub Actions to create and approve pull requests**. You can also run `./scripts/sync-angular-skills.sh` by hand.
- On a new Angular major, review `skills/angular-standards/SKILL.md` and the version named in this README.
- Bump `version` in `.claude-plugin/plugin.json` with every change. Installed copies don't update otherwise.

Don't edit `skills/angular-developer` or `skills/angular-new-app`: the sync overwrites them. Put your own rules in `skills/angular-standards`.

## License and credits

This plugin is available under the [MIT License](LICENSE).

The `angular-developer` and `angular-new-app` skills come from [angular/skills](https://github.com/angular/skills), copyright Google LLC, under the [MIT License](third_party/angular/LICENSE). This project is not affiliated with the Angular team.
