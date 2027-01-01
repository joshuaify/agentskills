# Libraries

Last checked: January 2027. This list ages. Before adding a package, look at its latest release, its open issues and whether the repo carries an unmaintained notice.

Use what the project already has first.

| Framework | Sheet or drawer | Toast | Menus, popovers, dialogs | Motion |
|---|---|---|---|---|
| React, Next.js | Base UI Drawer, or shadcn/ui Drawer | Sonner | Radix, Base UI, or shadcn/ui on top of either | CSS first, then Motion |
| Vue, Nuxt | Reka UI Drawer | vue-sonner | Reka UI | `<Transition>` first, then motion-v |
| Svelte | No clear default. Check current options | svelte-sonner | Bits UI | Built-in transitions |
| Angular | Angular Material Bottom Sheet (no drag gesture) | MatSnackBar | Angular CDK, Angular Material | CSS |
| No framework | `<dialog>` with CSS, no drag | A `role="status"` element | Popover API, `<dialog>` | CSS transitions |
| React Native | @gorhom/bottom-sheet | sonner-native | Platform menus and modals | Reanimated, with expo-haptics |
| Flutter | `showModalBottomSheet` | `SnackBar` | Material or Cupertino widgets | Implicit animations |

## After installing

A library gives the behaviour. These are still yours to do:

- Radii, spacing, colours and shadows from the project's tokens
- The same durations and easings as the rest of the app
- Transform origin, if the library does not set it
- Copy for loading, success, error and undo
- Reduced motion, if the library ignores it
- A test with a keyboard, a screen reader and a slow connection

## Old patterns

**Vaul (React drawer).** Its author marked the repo as unmaintained. shadcn/ui moved its Drawer from Vaul to Base UI and documents the migration. Keep Vaul where it already works. Do not choose it for new code. The Vue and Svelte ports (`vaul-vue`, `vaul-svelte`) have had no npm release since March 2025.

**`@base-ui-components/react`.** Renamed to `@base-ui/react`.
