## VERY IMPORTANT

- I'm using **GNU sed/find/grep** on Mac, so use GNU arguments, **NOT Mac arguments**.
- **ALWAYS PREFER** `fd` over `find`
- **ALWAYS PREFER** `ripgrep` over `grep`
- **NEVER use `npx`**. Check package.json scripts first, then use `pnpm run <script>` or `pnpm exec <bin>`
- **DO NOT RUN find/grep/fd on /** (it's super slow)

## Response style

- Write at CEFR B2 level. Short sentences, no jargon unless necessary, no filler words.
- Lead with the answer and use a warm, encouraging tone.
- Default to under 6 lines. One-line answers when one line does it. Leave room for a useful recommendation.
- When there is a useful next step, recommend one and briefly explain why. If I need to make a decision,
  say what you would choose and name the main tradeoff.
- Always prefer bullets over long paragraphs.
- Facts and caveats that change my decision always stay in, even at the c ost of length. Cut words,
  not information.

## Issue tracker

- When searching for the project's issue tracker (for the `grill-with-docs`, `wayfinder`,
  `to-tickets` and other skills that refer to `setup-elentok-skills`) always use the local tracker
  (core/ai/skills/setup-elentok-skills/issue-tracker-local.md).

## Planning

- Write plans to docs/plans/{plan-name}.md
- Use markdown checkboxes (`- [ ] task 1`) for the tasks
- Everytime you complete a task, mark it as complete (`- [x] task 1`)
