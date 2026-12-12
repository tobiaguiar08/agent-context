# Python

Lineage: PEP 8, PEP 20, modern typed Python. Scope: judgment ruff and
mypy cannot make.

## Tooling owns the mechanics

`pyproject.toml` owns formatting (`ruff format`), lint (`ruff check`),
import order, line length, naming and type strictness (`mypy`, strict
where feasible). Do not argue what the tool decides. Repo config wins.

## Role

Python is the default language for tooling, glue, parsers, generators
and prototypes. It is the escape hatch when a shell script outgrows
[shell.md](shell.md). It is not used on the embedded target.

## Idiom

- Explicit over implicit. Flat over nested. Refuse to guess.
- EAFP (`try`/`except`) over LBYL where a race or double lookup is
  possible.
- Iterate items directly (`enumerate`, `zip`, `items()`), not index
  arithmetic.
- Comprehensions for simple map and filter. If it needs a comment or a
  second condition, write a loop.
- Generators for large or streamed data. Do not build lists you
  iterate once.
- f-strings, except in logging (`logger.info("x=%s", x)`).
- `pathlib.Path`, not `os.path` string surgery.
- `with` for every resource.
- `dataclasses` (`slots=True`, `frozen=True`) for internal records.
  Validate external boundaries explicitly. `Enum` over magic strings.
- No mutable default arguments.
- Stdlib first. Prefer `collections` and `itertools` over hand-rolled
  code.

## Types and interfaces

- Annotate every public signature and module constant.
- Modern syntax: `list[str]`, `X | None`.
- Accept abstract types (`Sequence`, `Iterable`, `Mapping`), return
  concrete ones.
- `Protocol` when duck typing is the real contract.
- `Any` needs a justification.

## Errors, logging, testing

- Raise specific exceptions. Never bare `except:`; never
  `except Exception: pass`. Catch the narrowest type you can handle.
- `raise ... from err`. Keep `try` blocks minimal.
- `logger = logging.getLogger(__name__)`. No `print` in library code.
  Never log secrets.
- `pytest` with plain `assert`, fixtures, `parametrize`; mock only at
  the boundary. A bug fix ships with a test that fails before and
  passes after.
- Entry points: `if __name__ == "__main__":`, kept thin.

## As a Unix tool

Scripts follow [unix-philosophy.md](../unix-philosophy.md): read stdin
or arguments, results to stdout, diagnostics to stderr, meaningful exit
codes, silent on success.
