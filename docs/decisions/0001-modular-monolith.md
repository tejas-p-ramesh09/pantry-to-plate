# 0001: Modular monolith with FastAPI and HTMX

**Status:** Accepted

## Context

Two developers are building and running the whole product on a small budget, with a proposed target of $0-5 a month. Recipe pages should be readable by search engines.

## Decision

Build one FastAPI application, split into modules by domain (recipes, ingredients, pantry, accounts). Render pages on the server with Jinja2 and use HTMX for interactive parts. How background work runs is not decided here. A separate worker process from the same codebase and image is the proposed option.

## Consequences

- There is one codebase to test, deploy and roll back.
- Public recipe pages arrive as complete HTML.
- Module boundaries are a convention, so reviews have to protect them.
- Very interactive screens are harder than they would be in a single-page app.
