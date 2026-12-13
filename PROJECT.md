# Project: Mobile page, visual pane and tests

Project id: grill-mobile-page
Repo: /Users/james/git/grill-with-ui

## Objective

On a branch from `fc0de40` in one worktree, the grill page is usable at
390×664, 320×568, 393×727, 844×390 landscape and 768×1024 portrait in WebKit
and Chromium. Below 1200px wide or 500px tall it is one column: a two-row
header with a More sheet, a sticky question switcher with a full list sheet, a
one-row action bar with a 44px Send and a visible Finish, 16px inputs and
24px secondary links. Long tokens, URLs, messages and code wrap instead of
widening the page. The layout uses `viewport-fit=cover`, `100dvh` with a
`100vh` fallback, safe-area padding, and hides the action bar while a textarea
has focus. `visual-brief.md` requires phone-width prototypes; the visual pane
uses the dynamic viewport with a wrapping strip. The desktop 1440×900 layout
and the existing suite are unchanged. Nothing is pushed.

## Definition of done

- [ ] C1: `node --test test/*.test.mjs` and `node test/page.e2e.mjs` exit 0, and the existing 1440×900 check still sees three columns with the footer at the bottom (evidence: `logs/unit.txt`, `logs/page-e2e.txt`)
- [ ] C2: `node test/mobile.e2e.mjs` exits 0 in WebKit and Chromium at iPhone 13, iPhone SE, Pixel 5, 844×390 landscape and iPad Mini, asserting no horizontal overflow, a one-column body, 16px textareas, 44px primary and 24px secondary targets, the question switcher, long-token containment and the visual strip, with screenshots saved (evidence: `logs/mobile-e2e.txt`, `logs/mobile/`)
- [ ] C3: `git diff --check` exits 0 and `git diff --stat` shows changes only in `page.html`, `visual-brief.md`, `test/mobile.e2e.mjs`, `.github/workflows/e2e.yml` and `README.md`, with no `server.mjs` change and no dependency added (evidence: `logs/diff-check.txt`, `logs/diff-stat.txt`)

A criterion is done only with its evidence.

## Operator decisions

- None for this slice. The design decisions are settled in `DESIGN.md`; do not
  push, open a PR or merge. Slice 02 owns that external step.

## Non-goals

- No `server.mjs` behavior change, no new runtime dependency, no build step.
- No desktop redesign; the 1440×900 layout and its test stay as they are.
- No change to the Orca access path, no PWA, no native app.
- No push, PR, merge, tag or release; no writes outside `/Users/james/orca/workspaces/grill-with-ui/grill-mobile-page`.
- No visual redesign; only the visual pane and the brief's phone-width rule.

## Constraints

- Budget: $10 cumulative for this project; the portfolio weekly cap is separate.
- Time: up to 8 hours of agent wall clock per run.
- Paths: only this worktree (`/Users/james/orca/workspaces/grill-with-ui/grill-mobile-page`).
- Do not publish, spend or merge without approval.
- Plain Node 20+, system fonts, no runtime network; keep a `100vh` fallback
  before `100dvh`.
- Browser floor: current and previous major Safari iOS and Chrome Android,
  current Samsung Internet. `light-dark()` already requires iOS 17.5 / Chrome
  123; add no polyfill.
- Use the repo's Playwright pattern (`PLAYWRIGHT_PKG` or `@playwright/test`);
  install `@playwright/test@1` with `--no-save` and both Chromium and WebKit
  for the evidence, and do not add them to a manifest.
- Follow the CSS comment style in `page.html`; explain non-obvious rules.
- Do not change the desktop three-column layout or re-pin existing test
  assertions.

## Current phase

Phase 1: vertical slice.

## Stop condition

Stop when C1-C3 have their evidence, or write the blocker to STATE.md and stop.
