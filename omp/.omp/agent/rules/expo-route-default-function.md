---
name: expo-route-default-function
description: "In expo-router route files, write `export default function` wrapping the screen instead of re-exporting the screen component"
condition: "export default [A-Z][A-Za-z0-9]*;"
scope: ["tool:write(**/src/app/**/*.tsx)", "tool:edit(**/src/app/**/*.tsx)"]
---

Route files under `src/app/` must declare their own default function component that renders the screen, never re-export the screen.

Wrong:
```tsx
import HomeScreen from '@/screens/home/HomeScreen';

export default HomeScreen;
```

Right (the project convention, e.g. `more/changePassword/index.tsx`):
```tsx
import HomeScreen from '@/screens/home/HomeScreen';

export default function HomeRoute() {
  return <HomeScreen />;
}
```