---
description: C++ coding patterns — C++23, naming conventions, style, and modern idioms.
---

# C++ Patterns

## Standard & toolchain
- C++23. Use modern idioms (concepts, ranges, `std::expected`, coroutines, deducing `this`) when they clarify intent — not just to be modern.
- Build: CMake + Ninja — `cmake --build build/ --parallel`
- Formatter: clang-format. Run before committing.
- Linter: clang-tidy with `WarningsAsErrors: "*"`.

## Naming
- Types/classes: `PascalCase`
- Functions/methods: `camelCase()`
- Member variables: `m_camelCase`
- Static `constexpr` constants (class or file-scope): `s_camelCase`
- Non-`constexpr` static variables: `s_camelCase`
- Global `constexpr` (header-only): `g_camelCase`
- Non-typed constants (port numbers, magic values): `SCREAMING_SNAKE_CASE`
- Namespaces: `snake_case`, hierarchical — `core::print_settings`, `app::ui::rendering`
- Files: `snake_case.cpp` / `snake_case.h`

## Style
- `#pragma once` in every header — no `#ifndef` guards.
- `const` on every variable, member, and function that does not mutate.
- `enum class` universally. Plain `enum` only where interop forces it.
- `[[nodiscard]]` on functions returning important status or result values — not routine getters.
- `auto` for iterators, range-for variables, and structured bindings. Explicit types when clarity matters.
- No `using namespace std;` in headers.
- Initialise all variables at declaration. No uninitialised reads.

## Modern C++ in use
- **Concepts**: constrain templates with named concepts — no raw SFINAE. (`template <Numeric T>`)
- **`std::optional`**: use monadic operations (`.and_then`, `.transform`, `.or_else`) over manual checks.
- **`std::expected`**: default for recoverable errors. No bare error codes or output parameters.
- **`std::span`**: for non-owning views of contiguous data passed to functions.
- **`std::string_view`**: for read-only string parameters and compile-time string constants.
- **`std::ranges`**: prefer `std::ranges::find_if` etc. over raw loops where it aids clarity.
- **Structured bindings**: `const auto [value, status] = ...;` for multi-return types.
- **Designated initialisers**: `{.name = "Max", .size = {.x = 120.0f}}` for aggregate construction.
- **`constexpr`/`consteval`**: push computation to compile time when values are statically known.
- **Coroutines/`std::generator`**: for lazy sequences and async pipelines where appropriate.

## Logging
- Use `spdlog` for all logging.

## Out-of-scope findings
- If something needs attention but is outside the current task scope (bug, tech debt, missing test, design issue), append a brief note to `TODO.md` in the project root. Do not fix inline unless trivially safe. One line per item.
