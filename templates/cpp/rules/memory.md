---
description: C++ memory safety and error handling — RAII, smart pointers, std::expected, no uninitialised reads.
---

## Memory & Safety

- RAII for all resources: allocations, file handles, mutexes, network connections.
- No raw `new`/`delete` — use `std::make_unique` / `std::make_shared`.
- Prefer `std::unique_ptr` over `std::shared_ptr` — shared ownership is usually the wrong model.
- Non-owning raw pointers are acceptable for non-owning references with a clear, bounded lifetime.
- Explicitly delete copy/move when a class owns non-copyable resources.
- `std::array` over C arrays; `std::span` over pointer+size pairs.
- No `reinterpret_cast` without a comment explaining why it is safe.

## Error Handling

- `std::expected<T, E>` for all recoverable errors. Propagate with early returns.
- Exceptions only for truly exceptional conditions (e.g. `std::bad_variant_access` on type mismatch). Not for control flow.
- Always check return values from OS/library calls.
