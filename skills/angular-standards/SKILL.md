---
name: angular-standards
description: Coding standards for modern Angular (v22+) - signals, signal forms, @Service, inject(), OnPush, zoneless, native control flow and Vitest. Use whenever writing, reviewing or refactoring Angular code, together with the angular-developer skill.
---

# Angular standards

Baseline: **Angular 22**. These are the rules to apply by default. For how to use each API, read the matching reference in the official `angular-developer` skill.

## Which rules win

1. The project's own instructions and existing conventions.
2. This document.
3. The official `angular-developer` skill.

Check the version in `package.json` first. If the project is older than v22, use the most modern API that version supports and mention what an upgrade would allow. Don't upgrade unless asked. If it is newer, the official docs win over anything outdated here.

## Components

- Standalone, without writing `standalone: true`. No new NgModules.
- `OnPush` is the default since v22: don't write it. Before v22, set it explicitly.
- Assume zoneless: state that a template reads must be a signal. Don't add `zone.js` or call `markForCheck()` / `detectChanges()` to force an update.
- Use `input()`, `output()`, `model()`, `viewChild()` and `contentChild()`, not their decorators.
- Use `host: {}` metadata, not `@HostBinding` / `@HostListener`.
- Members used only by the template are `protected`. Members Angular initializes (inputs, outputs, models, queries) are `readonly`.

## State and data

- `signal()` for state, `computed()` for anything derived, `linkedSignal()` for derived state the user can also change.
- `effect()` only for real side effects such as storage, logging or third-party DOM code. Never to copy one signal into another.
- Services keep the writable signal private and expose it with `.asReadonly()`.
- Update immutably with `set()` / `update()`.
- Read data with `httpResource()` or `resource()`, and handle loading and error states. Use `HttpClient` for mutations.
- RxJS is for events over time (websockets, complex cancellation). Convert at the edge with `toSignal()`; clean up with `takeUntilDestroyed()`.

## Services and DI

- `@Service()` for singletons; `@Service({autoProvided: false})` for scoped ones. `@Injectable` only where `@Service` doesn't fit, or before v22.
- `inject()`, never constructor injection.
- Functional guards, resolvers and interceptors.

## Templates

- `@if`, `@for` with a stable `track`, `@switch`. Not `*ngIf`, `*ngFor` or `ngSwitch`.
- `class` and `style` bindings, not `ngClass` / `ngStyle`.
- Self-closing tags for components without content.
- No expensive work in templates: move it to `computed()` or a pure pipe.
- `NgOptimizedImage` for static images.

## Forms

- Signal Forms for new forms. In existing code, keep the approach the form already uses.

## Performance

- Lazy-load feature routes. Use `@defer` for heavy content below the fold and `injectAsync()` for heavy, rarely used services.

## Accessibility

- Semantic HTML first, then Angular Aria for complex widgets. Keyboard support, visible focus and WCAG AA contrast.

## TypeScript

- Strict mode. No `any`: use `unknown` and narrow. Let obvious types be inferred.

## Naming

- Existing project: follow its file naming.
- New project: suffixless (`user-profile.ts`, class `UserProfile`), one concept per file, organized by feature. This replaces the fallback to `.component.ts` in the official naming guide.

## Styling

- Follow the project. Don't introduce or recommend a CSS framework or component library unless asked.

## Tests

The `angular-testing` skill has the details. The essentials:

- Vitest through `ng test`, the default in the Angular CLI. In a project that uses Karma or Jest, keep it unless asked to migrate.
- Act, `await fixture.whenStable()`, assert. No `fixture.detectChanges()`.
- Test behaviour through the DOM and public API, not private members. Set inputs with `fixture.componentRef.setInput()`.
- Use `provideHttpClientTesting()` for HTTP (since v21 it doesn't need `provideHttpClient()`), `RouterTestingHarness` for routing and component harnesses where they exist.
- Name specs after the file: `user-profile.spec.ts`.
- E2E: keep the project's framework. Angular doesn't prescribe one, so don't add one unless asked.
