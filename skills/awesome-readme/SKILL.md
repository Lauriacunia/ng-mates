---
name: awesome-readme
description: Writes and redesigns project READMEs in a distinctive style - professional, friendly and enjoyable to read, with a strong cover, live demo link, a useful diagram and the author's LinkedIn. Use when creating, improving or restyling a README.
---

# Awesome README

A README is the project's landing page. In ten seconds a visitor should know what it is, why it matters and how to try it. In two minutes they should want to.

## 1. Learn the project first

Read the code, `package.json`, scripts, config, docs and the current README. Then collect:

- **The story:** who has the problem, what it feels like, how this project solves it.
- **What is special:** one to three things a similar project wouldn't have.
- **Live app:** the current README, `homepage` in `package.json`, or `gh repo view --json homepageUrl`. Open it with `curl -sI` to check that it responds.
- **Author's LinkedIn:** the current README or the project's `CLAUDE.md`, then the public profile of the repo owner: `gh api users/<owner> --jq '.name, .blog'` and `gh api users/<owner>/social_accounts`. Sign with the person's name, not the username. LinkedIn blocks automated checks (status 999), so that response doesn't mean the link is broken.
- **Images:** existing screenshots or a logo in the repo.

**Never invent.** Every feature, command, number, badge and link must be real and checked. If something is missing, leave it out and list it in your report. Don't write "coming soon" or leave placeholders. Never publish secrets, private URLs or personal data.

If there is already a README, keep every fact that is still true. Restyling must not lose information, but say each thing once: when a table and a list repeat each other, keep the better one.

## 2. Structure

Use this order. Skip what doesn't apply: a small project needs a short README.

1. **Cover**, centered: logo or one emoji, name, a one-line promise in bold, 3 to 5 badges, and the live app link when there is one.
2. **Opening:** two short paragraphs. First the problem, in a way the reader recognizes. Then how the project solves it.
3. **Screenshot or GIF**, if one exists.
4. **What you get:** 3 to 6 benefits. Bold the idea, then explain it in one sentence. Only what works today: unfinished parts go in a short status note.
5. **How it works:** the diagram, with a sentence before it saying what to look at.
6. **Getting started:** requirements, install, run. Commands ready to copy, checked against the project's scripts.
7. **Under the hood:** stack and the decisions worth explaining, with the reason for each. This is what a fellow developer or a recruiter looks for.
8. **Project structure, roadmap, contributing, license:** only if they are real and useful.
9. **Closing**, centered: a short line with personality and the LinkedIn link.

Put long or secondary details inside `<details>`.

### Cover

```html
<div align="center">

# 🎸 project-name

**The promise in one line: what it does and why you'd care.**

[![Angular 22](https://img.shields.io/badge/Angular-22-dd0031?logo=angular&logoColor=white)](https://angular.dev)

### [🚀 Try it live](https://example.com)

</div>
```

### Closing

```html
---

<div align="center">

**Made with 🎸 by [Author Name](https://www.linkedin.com/in/author)**

Questions, ideas or feedback? [Let's connect on LinkedIn](https://www.linkedin.com/in/author) 👋

</div>
```

Without a LinkedIn link, link to the author's GitHub profile and mention it in your report.

## 3. The diagram

Include one when something is easier to see than to read: a user flow, the architecture, how data moves, how agents or services talk to each other. If the project is too simple for that, skip it.

- Use Mermaid, which GitHub draws natively. One idea per diagram, 10 nodes at most.
- Name real parts of the project. Label the arrows when the relation isn't obvious.
- Quote labels that contain special characters: `A["load(id)"]`. Break lines with `<br/>`.
- Don't set colors: they break in dark mode.

## 4. Voice

Friendly and professional: a colleague who is good at their job and proud of this project, showing it to you over a coffee.

- Talk to the reader as "you". Short sentences, active verbs, concrete details.
- A light joke is welcome in the opening, a heading or the closing. Never inside instructions, and never at someone's expense.
- Show instead of praising. "Works offline and loads in one request" beats "blazing fast and powerful".
- Avoid filler: "seamless", "cutting-edge", "robust", "leverage", "in today's world".
- At most one emoji per heading, and none inside paragraphs. A more serious project gets fewer.
- Explain a term the first time if a newcomer wouldn't know it.
- Write in the language of the project's docs, English by default.

Each project has its own personality. Find a theme in what it does (guitar, school, coffee) and let it color the promise and the closing. Don't reuse the same jokes across projects.

## 5. Check before you finish

- Every relative link and image exists; every external link responds.
- Every command exists in the project and works as written.
- Images have alt text, headings don't skip levels, and the page can be scanned by reading only headings and bold text.
- Read it once as a visitor who has never heard of the project. Cut whatever they would skip.
- Report what you couldn't find (live link, LinkedIn, screenshots) and suggest what would improve it most, such as a screenshot of the main page.
