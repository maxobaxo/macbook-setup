# AGENTS.md

> Drop a copy of this file at the root of any project to give Cursor (and
> Claude Code) shared context about how *this* repo expects work to be done.
> Tailor it per project — these are sensible defaults, not commandments.

## Project context

- Brief one-line description of what this project is.
- Primary stack: e.g. TypeScript + Next.js + Postgres.
- Package manager: `pnpm` (or whichever — be explicit so the agent doesn't
  guess and run `npm install`).
- Node version: pinned in `.nvmrc`.

## Conventions

- TypeScript strict mode is on. Prefer named exports over default exports.
- Run `pnpm lint` and `pnpm test` before claiming a task is done.
- Use 2-space indentation. Don't reformat unrelated code.
- Don't introduce new dependencies without flagging it explicitly.
- Use absolute imports rooted at `@/` (configured in `tsconfig.json`).

## How to work in this repo

1. Read related files before editing — don't pattern-match blindly.
2. Make small, focused changes. Avoid drive-by refactors.
3. Prefer editing existing files over creating new ones.
4. When adding a feature, update or add a test next to it.
5. Don't commit on the user's behalf unless they ask.

## Things that will waste time

- Creating Markdown summary files in the repo root unprompted.
- Writing comments that just narrate what the code already says.
- Reaching for new abstractions when an inline change works.
- Running long-running commands in the foreground (`pnpm dev`, watchers,
  etc.) — start them in the background or hand them back to the user.

## Useful commands

```bash
pnpm install
pnpm dev          # local dev server
pnpm test         # unit tests
pnpm lint         # eslint + typecheck
pnpm build        # production build
```

## Secrets

Secrets live in `.env.local` (gitignored). Never echo, paste, or write
secret values into chat or committed files.
