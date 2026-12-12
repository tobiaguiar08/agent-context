# Testing style

- Prefer simple test doubles (structs, static data) over mocking
  frameworks.
- Use mocks only to verify interactions, not to provide test data.
- A test must be readable in 10 seconds: minimal setup, clear
  assertion.
- No branching logic in tests: no conditionals, loops or error
  handling.
- Setup code must not dwarf the assertion.
- One behavior per test, one assertion per test where practical.

Stress tests for critical C zones are in
[languages/c.md](languages/c.md).
