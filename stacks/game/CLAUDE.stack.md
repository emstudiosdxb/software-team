
# Stack: Game (mobile, web, 3D)

- Fixed time-step game loop; render at the display rate with a 60fps budget of 16ms per frame.
- No allocations in the hot loop; pool frequently created objects.
- Save state on every scene change and on app background, so a closed app never loses progress.
- Ads, if any, appear only at natural pauses, never during active play, and never cover controls.
- Keep touch controls inside safe areas and at least 44pt.
