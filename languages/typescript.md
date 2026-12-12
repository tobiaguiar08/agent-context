# TypeScript

Lineage: strict-mode TypeScript practice. Scope: judgment the compiler
and linter cannot make. Used for front-end graphics and tooling that
outgrows plain JavaScript (see [graphics.md](graphics.md)).

## Tooling owns the mechanics

`tsconfig.json` owns `"strict": true` plus `noUncheckedIndexedAccess`,
`exactOptionalPropertyTypes`, `noImplicitOverride`,
`noFallthroughCasesInSwitch`, `noUnusedLocals`, `noUnusedParameters`,
`useUnknownInCatchVariables` and `verbatimModuleSyntax`. `eslint`
(`@typescript-eslint`, type-aware) and `prettier` own lint and
formatting. Type errors are build failures. Never ship suppressed
errors. Never relax a strict flag to make code compile. Repo config
wins.

## Types

- Never `any`. Use `unknown` at boundaries and narrow explicitly.
- No `@ts-ignore`. If unavoidable, use `@ts-expect-error` with a
  comment saying what would remove it. No non-null `!`, and no `as`
  cast to silence the compiler; narrow with a type guard. `as const`
  and `satisfies` are fine.
- Let inference handle locals and simple returns. Annotate explicitly
  at exported and cross-module boundaries.
- `interface` for object shapes that may be extended; `type` for
  unions, intersections, mapped types, tuples and function types. Be
  consistent within a project.
- **Model states with discriminated unions** (a literal `kind` field)
  and add an exhaustiveness check in the default branch
  (`const _never: never = x`).
- **Model absence and failure in the type.** Use `Result<T, E>` or a
  discriminated union, not a nullable return plus an out-of-band error.
- `readonly` on properties, and `readonly T[]` on parameters you do not
  mutate. Prefer immutable updates.
- Union of string literals over `enum`. Use `const` objects with
  `as const` where a runtime value is needed. Use built-in utility
  types (`Pick`, `Omit`, `Partial`, `Record`, `ReturnType`).
- Generics need meaningful names and constraints. A generic used once
  should be concrete.

## Code, modules, async

- ESM, named exports by default. `import type { ... }` for type-only
  imports. Shared types live in dedicated modules.
- `const` by default, `let` only for real reassignment, never `var`.
- `===` and `!==` only. `??` for defaults, `?.` for optional access.
  Know that `??` fires only on `null` and `undefined`.
- Prefer pure functions and immutable data over class hierarchies where
  a function plus a type will do.
- `unknown` in catch clauses; narrow before use. Throw `Error`
  subclasses, never strings.
- **No floating promises.** Every rejection is handled or deliberately
  propagated (`await`, `void`, or `.catch()`). `Promise.all` for
  independent work. Never `await` in a loop for independent
  operations.
- **Validate all external data** (network, env, files, user input) at
  runtime with a schema validator. A TypeScript type is not a runtime
  guarantee.

## Verify

`tsc --noEmit` clean, eslint clean, and the code run. For diagrams and
pages, render and look, per [html.md](html.md).
