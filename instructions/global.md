# Global instructions

## Development workflow: TDD and Tidy First

Use this when implementing a feature, fixing a bug, refactoring or writing tests.

### The cycle

Work in small steps. Each step is one test, one behavior.

1. **Red.** Write the simplest failing test that defines the next small increment. Run it
   and confirm it fails for the expected reason.
2. **Green.** Write the least code that makes the test pass. No extra behavior, no speculative generality.
3. **Refactor.** Only with all tests passing. Improve structure, then re-run tests.

Repeat. Write one test at a time, make it run, then improve structure.

### Before writing implementation

For a new feature, state the test plan first and let the author confirm it:

- happy path
- edge cases: empty, zero, boundary values
- exclusions and filters
- error handling

Then write the tests before the code.

### Tests

- Name tests after behavior, e.g. `ShouldSumTwoPositiveNumbers`.
- Arrange realistic, varied data. Prefer small builders over inline setup.
- Assert precise expected values. "Result is not null" is not a test.
- Make failures informative. A failing message should say what was expected and what happened.
- Run all tests except long-running ones after every change.

### Tidy First

Every change is one of two kinds. Keep them separate (see [Commit discipline](#commit-discipline)).

- **Structural:** rename, extract, move, reorder. Behavior does not change.
- **Behavioral:** add or change what the code does.

Run tests before and after a structural change. They must pass both times with no behavior difference.

### Never

- Add a new library without asking first. Suggest it and explain why.
- Skip the red step on new behavior.
- Refactor while tests are red.

## Git

### Branching

- Commit directly to main unless branching is specified.

### Commit discipline

Only commit when:

1. Build is passing
2. Tests are passing
3. Compiler/linter warnings resolved
4. Single logical unit of work

Never mix structural and behavioral changes in the same commit.
Always make structural changes first when both are needed.

### Spelling

Before committing, check the spelling in the staged changes and the commit message:

- Fix a mistake when the intended word is obvious (`recieve` → `receive`).
- When unsure (domain terms, names, abbreviations, intentional spellings), do not change it: list it in your
  reply and ask.
- Never rename a public identifier (class, method, API field, config key) on your own, even when the typo is
  obvious: callers may depend on it. Point it out instead.
- Only check lines being changed, not the whole file.

### Commit messages

- Use Conventional Commits specification
- If you do not know the name of the feature, ask
- Subject line max 50 characters, capitalized, no trailing period
- Separate subject from body with blank line
- Wrap body at 72 characters
- Imperative mood ("Add unit tests" not "Added unit tests")
- State whether commit is structural or behavioral
- Add co-authored tag with agent name and model used, similar to
  `Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>`

### Never

- Commit secrets or confidential information
- Push to GitHub by yourself
