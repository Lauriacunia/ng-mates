---
name: angular-testing
description: How to write reliable Vitest unit tests in Angular (v22+) - mocks, fake timers, HTTP, signals, coverage and what to test. Use when writing, fixing or reviewing Angular tests.
---

# Testing Angular with Vitest

The Angular CLI runs Vitest through its own builder, so some general Vitest advice doesn't apply. This skill covers those differences. For the basics, read `testing-fundamentals.md`, `component-harnesses.md` and `router-testing.md` in the official `angular-developer` skill. For the Vitest API, use the official docs at https://vitest.dev (index: https://vitest.dev/llms.txt).

If the project uses Jest or Karma, keep it and apply only the parts that don't depend on Vitest.

## Running

- `ng test --watch=false` for a single run. Don't call `vitest` directly: it skips the Angular build.
- Narrow with `--include src/app/cart/cart.spec.ts` (file or folder) or `--filter '^Cart'` (test names).
- `--coverage` needs `@vitest/coverage-v8`. If it isn't installed, say so instead of adding it.
- Configure through the `test` target in `angular.json`, not a `vitest.config.ts`.

## Mocks

- Replace dependencies through DI: `providers: [{provide: CartStore, useValue: fake}]`. **`vi.mock()` with a relative path throws** in the Angular runner.
- Mock only the boundaries: HTTP, time, storage, browser APIs. Use the real pipes, child components and services when they are cheap.
- Spies on shared objects **leak into the next test**. Add `afterEach(() => vi.restoreAllMocks())` when you use `vi.spyOn()`.

## Waiting

Act, `await fixture.whenStable()`, assert. Two cases where `whenStable()` never resolves:

**Fake timers are on.** Advance them instead:

```ts
afterEach(() => vi.useRealTimers());

it('shows the message after the delay', async () => {
  const fixture = TestBed.createComponent(Notice);
  await fixture.whenStable();
  vi.useFakeTimers();

  fixture.componentInstance.start();
  await vi.advanceTimersByTimeAsync(1000);
  await vi.runAllTimersAsync(); // lets Angular render

  expect(fixture.nativeElement.textContent).toContain('Saved');
});
```

With a repeating timer, `runAllTimersAsync()` doesn't finish: advance by a small amount instead.

**An `httpResource()` or `HttpClient` request is pending.** Flush it first:

```ts
TestBed.configureTestingModule({providers: [provideHttpClientTesting()]});
const http = TestBed.inject(HttpTestingController);
const fixture = TestBed.createComponent(UserCard);
fixture.componentRef.setInput('id', 1);

TestBed.tick(); // sends the request
http.expectOne('/api/users/1').flush({name: 'Ana'});
await fixture.whenStable();
```

Since v21 `HttpClient` is available by default, so `provideHttpClientTesting()` is enough on its own. Add `provideHttpClient(...)` only to test features such as interceptors, and put it first.

Test the failure too: `.flush('error', {status: 500, statusText: 'Server Error'})`.

## What to test

Test behaviour a user or a caller can observe: rendered text, roles, emitted outputs, public signals. Look for:

- Empty, one, many; first and last page; zero, negative and very large numbers
- Missing or `null` data, blank or padded text, accents and upper/lower case
- Loading, error and empty states; retry after an error
- Double clicks, repeated submits, inputs that change while a request is in flight
- Keyboard use and accessible names. jsdom doesn't turn Enter or Space into a click on native controls, so for those check that the element is a real `button` or `a[href]` and call `.click()`. Dispatch key events only for custom key handlers

Skip tests that only repeat the implementation, check that a component "is truthy", or test Angular itself.

## Quality

- One behaviour per test, named after that behaviour.
- A test must be able to fail for the right reason. If it passes on the first run, check that it would catch the bug it is meant for.
- Independent tests: no shared mutable state, no dependence on order, real time or the network.
- Don't use snapshots for whole templates.
- Coverage shows what is untested. It doesn't show that something is well tested.
