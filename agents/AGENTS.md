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

Before you add an API or a type, try to improve one that exists. Find the
general concept that contains the new case, and make the existing item
represent that concept. For example, a caret is an empty selection, so one
function that returns the selected range replaces a function that returns
the caret only when no text is selected. Then the new case needs no new
branch. Add a new item only when no existing item can contain the case.

Use objects with a functional core. Let each object own its state, and put all
the state updates of the object in one place. Keep the logic that decides each
update pure. Make public only the items that callers need, because a small API
surface gives fewer paths for bugs. Hide complexity in low-level modules, and
give high-level modules a simple interface that shows only domain concepts.

## Documentation

Use ASD-STE100 (Simplified Technical English) when you write documentation or
comments.

Write only what the caller must know to use the item correctly. The name and
the types tell the rest. Write about these items:

- Behavior that the signature does not show, such as side effects, blocking,
  or stale data.
- Conditions that the caller must satisfy before the call.
- Edge cases that have a specific result.
- Errors, panics, and safety conditions.

Follow the style of the Rust standard library documentation:

- Start with a one-line summary of what the item does. If the summary tells
  all that the caller must know, stop there.
- Then write about the behavior that the caller must note.
- Use the standard sections where they apply: `# Errors`, `# Panics`, and
  `# Safety`. Add `# Examples` only when the correct use is not clear from
  the signature.
- Link to the types, functions, and external references that you mention.
  Use reference-style links, and put all the link definitions at the end of
  the doc comment.

Use comments in the code to tell why the code is as it is: a decision, a
workaround, or an invariant. Let the code tell what it does.

Start each document, docstring, or comment with the high-level meaning: what
the code does, why it exists, and how to use it. Write about implementation
details only when they change what the caller sees.

Example:

```rust
/// Returns the active [`Session`] for the user.
///
/// Returns `None` if the session has expired. The result can be up to
/// 5 minutes old, because sessions stay in the [`SessionCache`].
///
/// # Errors
///
/// Returns [`DbError`] if the database is not available.
///
/// [`Session`]: crate::session::Session
/// [`SessionCache`]: crate::session::SessionCache
/// [`DbError`]: crate::db::DbError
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

## Tools

- Search file contents with `rg` instead of `grep`
- Find files with `fd` instead of `find`

