
# Stack: App (Next.js web + Expo iOS/Android monorepo)

- Layout: `apps/web` (Next.js), `apps/mobile` (Expo), `packages/shared` (types, validation, API client).
- Follow Apple Human Interface Guidelines for spacing, type, touch targets (44pt minimum) and navigation patterns.
- Mobile animation target is 60fps, 120fps where the device supports it.
  Animate only transform and opacity, and avoid work on the JS thread during gestures.
- Web must be responsive from 320px up and meet WCAG AA contrast, keyboard navigation and visible focus.
- Share logic through `packages/shared`.
  Do not duplicate validation between web and mobile.
- Previews: each pull request should produce a web URL and a mobile QR code (see `.github/workflows/preview.yml`, requires `VERCEL_TOKEN` and `EXPO_TOKEN` repository secrets).
