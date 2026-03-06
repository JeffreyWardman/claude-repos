---
description: Testing conventions — independent tests, observable behavior, minimal mocking.
---

## Testing

- Tests must be independent — no shared mutable state, no order dependency between tests.
- Test observable behavior through the public interface, not implementation details.
- Mock only at real external boundaries: network calls, filesystem I/O, external services, time.
- Name tests descriptively: what input produces what output or behavior.
- One assertion per test where practical.
- A test that always passes is worse than no test — make sure each test can actually fail.
