# Copilot Repository Instructions

## Tech stack

- Angular 21, standalone components, TypeScript, RxJS 7, and SCSS
- Angular SSR/static output via `@angular/ssr`
- Vitest unit tests
- ESLint with Angular and TypeScript rules
- Prettier for formatting

## What the site is about

- This is the Hungarian-language coaching website of Simon Barbara, a psychologist, coach, and HR professional.
- Its audience is people facing workplace, career, leadership, decision-making, confidence, stagnation, or other professional growth challenges.
- The site explains the coach's approach, services, coaching process, session locations and format, and contact options.
- Coaching sessions are primarily offered in Budapest or online, with a typical process of 10-12 sessions lasting 60 minutes each.
- Keep copy professional, supportive, and accurate. Do not invent qualifications, prices, availability, or coaching outcomes.

## Implementation guidance

- Use the existing standalone component architecture; do not introduce NgModules.
- Prefer `inject()` and typed Angular APIs over constructor injection and legacy patterns.
- Use current Angular control flow and template syntax when editing templates.
- Keep component logic, template markup, and styles in their existing colocated files.
- Preserve the app's Hungarian content and accessibility attributes.
- Reuse `ScrollAnimationDirective` and existing component styles where appropriate.
- Treat `src/config.ts` as local secret configuration. It is gitignored; read `src/config.example.ts` for the shape.
- Never place real API keys or credentials in source, tests, logs, or documentation.

## Preferred workflow

1. Inspect relevant component, template, style, and test files.
2. Implement the smallest coherent change.
3. Format touched files with Prettier.
4. Run targeted tests and lint.
5. Run `npm run build` when the change affects application behavior or compilation.
6. Review the final diff and call out unrelated local changes.

## Commands

```bash
npm start
npm test
npm run lint
npm run build
npx prettier --write <files>
ng generate component components/<name>
```

Do not use destructive git commands. Do not modify or delete unrelated uncommitted files.
