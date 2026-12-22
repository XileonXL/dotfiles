---
description: Coding standards enforcement for source code
---

# Coding Standards

## Error Handling
- NEVER swallow errors silently. Explicit typed error handling
- Handle ALL promise rejections — no unhandled promises

## Comments & Code Hygiene
- Match the surrounding code: comment density, naming and idiom of the file you are editing.
- Comment only the WHY when it is not evident: a non-obvious constraint, a rejected alternative, or a link explaining a workaround. Never restate what the code does.
- If the code needs explaining, rename the thing before adding a comment.
- NEVER leave console.log, debugger, or commented-out code
