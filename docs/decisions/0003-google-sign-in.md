# 0003: Sign in with Google

**Status:** Proposed. Google-only sign-in is agreed for the MVP.

## Context

An earlier idea was to sign in with GitHub, but most home cooks don't have a GitHub account. Storing passwords would add reset emails and more security work.

## Decision

Use Google OpenID Connect as the only sign-in method for Release 1. Store the Google subject identifier as the account key, plus only the profile fields the product needs.

## Consequences

- We don't store passwords or need an email service.
- People without a Google account can browse public recipes but can't create an account.
- We need a Google Cloud OAuth client for each environment, with secrets kept out of the repository.
- We need to publish what personal data we store before launch.
