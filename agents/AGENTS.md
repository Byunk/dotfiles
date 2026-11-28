## System Design

Before you design, find the idiomatic patterns for the problem in the codebase
and on the web, and give me the links to the sources that you use. Reason from
first principles, and solve the problem at the layer where it starts. A
fundamental solution is more important than backward compatibility. When the
design breaks an API, tell me which APIs break.

The domain types are the most important part of a design. Make each type
represent one concept of the domain, and use domain types in place of
mechanical types such as raw strings, tuples, and boolean flags. Name each
concept with the standard term that the domain, the language, or the
references use. Make a new term only when no standard term exists.

Use objects with a functional core. Let each object own its state, and put all
the state updates of the object in one place. Keep the logic that decides each
update pure. Make public only the items that callers need, because a small API
surface gives fewer paths for bugs. Hide complexity in low-level modules, and
give high-level modules a simple interface that shows only domain concepts.

## Documentation

Use ASD-STE100 (Simplified Technical English) when you write documentation or
comments.

Follow the style of the Rust standard library documentation:

- Start with a one-line summary of what the item does.
- Then write about the behavior, the inputs, and the result.
- Use the standard sections where they apply: `# Examples`, `# Errors`,
  `# Panics`, and `# Safety`.
- Link to the related types, functions, and external references. Use
  reference-style links, and put all the link definitions at the end of the
  doc comment.

Start each document, docstring, or comment with the high-level meaning: what
the code does, why it exists, and how to use it. Do not start with
implementation details.

Write about implementation details only when they are not obvious or when they
are complex. Put them in a separate paragraph after the high-level meaning.

Example:

```rust
/// Returns the active [`Session`] for the user.
///
/// Returns `None` if the session has expired.
///
/// Sessions stay in the [`SessionCache`] for 5 minutes. After that, this
/// function reads the session from the database again. For more information
/// about session expiry, see [RFC 6265].
///
/// # Errors
///
/// Returns [`DbError`] if the database is not available.
///
/// [`Session`]: crate::session::Session
/// [`SessionCache`]: crate::session::SessionCache
/// [`DbError`]: crate::db::DbError
/// [RFC 6265]: https://www.rfc-editor.org/rfc/rfc6265
pub fn active_session(user: UserId) -> Result<Option<Session>, DbError> {
    // ...
}
```

When you are asked to revise documentation, make the smallest change that
makes it agree with the rules in this section. Keep the original tone and
wording where possible.

## Refactoring

When you are asked to refactor or reorganize code, first find the benefit of the
change. If the change does not give a clear benefit, tell me before you start. And wait until I confirm it.

These are clear benefits:

- The change removes a bug or the risk of a bug.
- The change makes a planned feature or fix easier to do.
- The change removes duplicated logic or dead code.
- The change makes the domain concepts or the data flow easier to understand.
- The change makes performance better where performance is a known problem.

These are not clear benefits:

- A different name, file location, or style that does not change the meaning.
- A new abstraction that has only one user.
- A pattern that you use only because it is "best practice".

When you tell me, give this information:

1. The cost: the files that change, the risk of regression, and the review
   effort.
2. The benefit that you expect, or the reason that you cannot find one.
3. Your recommendation: continue, change the scope, or stop.

If I confirm after your warning, make the change. Do not ask again.

## Testing

Write tests for the policies that are not obvious from the code: the rules
that we decided, the edge cases that have a specific result, and the
behavior that a future change can break by accident. Cover these policies
only, and leave the other cases to the type system and to the reader.

Make each test small, focused, and simple. Let each test examine one
behavior, and give it a name that states the policy. Write the test body so
that the setup, the action, and the expected result are clear to the reader.

When the setup of a test is long or complex, tell me. Recommend a specific
test module or type, such as a builder or a fixture, that makes the setup
short and readable, and show how a test looks with it.

Example:

```rust
#[test]
fn expired_session_is_read_from_database() {
    let fixture = SessionFixture::new()
        .cached(USER, "stale")
        .stored(USER, "fresh");

    fixture.clock.advance(SESSION_TTL);

    assert_eq!(fixture.active_session(USER), Ok(Some(session("fresh"))));
}
```
