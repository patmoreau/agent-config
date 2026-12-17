# C# style

## Idioms

- Write idiomatic .NET. Prefer the platform's built-in patterns over hand-rolled ones.
- Limit `null`. Return a result value for expected failures instead of throwing.
  Use a result type such as FluentResults where the project has one.
- Use the built-in time abstractions (`TimeProvider`) rather than `DateTime.Now` or `DateTime.UtcNow` directly.
- Enable nullable reference types.

## Types

- Wrap primitive IDs in strongly typed values so a `UserId` cannot be passed where an `AccountId` is expected:

  ```csharp
  public record UserId(int Value);
  ```

- Use `.Value` only at the boundary where the primitive is needed.

## Naming and comments

- Use long, descriptive names for private methods. The name should say what the method does.
- Use explicit, descriptive names for test methods.
- Write no comments unless the code cannot say the same thing. Prefer renaming to commenting.

## SQL

- Never build SQL with string interpolation or concatenation. Use parameters only.

## Tests

- Do not use mocks, and do not add a mocking library. Prefer sociable tests and narrow
  integration tests against a real database.
- Reference: James Shore, "Testing Without Mocks" (Nullables approach).
- Use FluentAssertions. Several assertions on one concept are fine; use assertion scopes where they help.
- Follow the TDD cycle in the `tdd-tidy-first` skill.

## Dependencies

- Do not add a NuGet package without asking first. Suggest it, explain what it gives, and wait for approval.
