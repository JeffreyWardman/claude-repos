---
description: Scaffold tests for a Rust module or function. Use when the user asks to add tests, write tests, or increase test coverage for specific Rust code.
---

Add tests for a Rust module or function.

1. Determine the target function or struct — ask if not clear from context.
2. Add a `#[cfg(test)]` module at the bottom of the relevant source file if not present:
   ```rust
   #[cfg(test)]
   mod tests {
       use super::*;

       #[test]
       fn test_{scenario}() {
           // arrange

           // act
           let result = ...;

           // assert
           assert_eq!(result, expected);
       }
   }
   ```
3. For integration tests that need the public API, create `tests/{name}.rs` instead.
4. Use `#[should_panic(expected = "...")]` for expected-panic tests.
5. Run `cargo test {test_name}` to confirm it compiles and passes.
