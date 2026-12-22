# Agent Guide

## Project

- Angular 21 standalone application with server-side rendering and static output.
- Main page is assembled in `src/app/app.html`; routing is currently minimal.
- Styling is SCSS. Components use separate `.ts`, `.html`, and `.scss` files.
- Tests use Angular's Vitest unit-test builder.
- The Web3Forms access key belongs in untracked `src/config.ts`, using `src/config.example.ts` as the template.
- Local SSH deployment settings, including destination and key path, are kept in gitignored `config/deploy.config`, with a tracked template at `config/deploy.config.example`; run `npm run deploy` to build and publish the site.
- The site presents Simon Barbara, a Hungarian psychologist, coach, and HR professional.
- It offers coaching for workplace, career, leadership, decision-making, confidence, and professional growth challenges.
- Sessions can take place in Budapest or online. The typical coaching process is 10-12, 60-minute sessions.
- Preserve the site's Hungarian language, professional tone, and existing service/process information.

## Working Rules

- Make the smallest complete change that satisfies the request.
- Follow existing standalone-component patterns and Angular dependency injection.
- Prefer Angular CLI schematics for new components, directives, or services.
- Keep TypeScript strict and avoid `any`, unsafe casts, and silent fallbacks.
- Preserve accessibility, responsive behavior, SSR compatibility, and Hungarian user-facing copy.
- Do not commit `src/config.ts`, API keys, credentials, generated build output, or personal information.
- Do not rename or move assets unless the change explicitly requires it.
- Read nearby code and tests before editing, and keep changes consistent with existing formatting.

## Essential Commands

```bash
npm install
npm start
npm test
npm run lint
npm run build
npm run format
```

Use targeted tests or lint when practical, then run the build for final verification. The production build can be run with `npm run build`.

## Validation Expectations

- Update or add focused unit tests when behavior changes.
- Run the smallest relevant test and lint command before the full build.
- After template or SCSS changes, verify desktop and mobile layouts when browser tooling is available.
- Report any command that could not run and its reason.

## Change Conventions

- Components: `src/app/components/<component>/`
- Shared directives: `src/app/directives/`
- Global styles: `src/styles.scss`
- Routes: `src/app/app.routes.ts`
- Browser configuration: `src/app/app.config.ts`
- Server configuration: `src/app/app.config.server.ts`
- Public static files: `public/`
- Source assets: `src/assets/`

Before finishing, inspect `git diff` and ensure only intended files changed.
