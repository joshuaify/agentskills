# Sources and changes

Maintainer notes. Agents do not need this file.

## Sources

| Date | Source | Used for |
|---|---|---|
| 2027-01 | [YouTube video on polishing a water-tracking app](https://www.youtube.com/watch?v=RT4EVCzqbpU), read through an AI-generated summary | The five rules, the radius formula, the 0.97 scale, the 5 px physical press, transform origin |
| 2027-01 | [WCAG 2.2, Status Messages](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html) | Announcing loading, success and error |
| 2027-01 | [shadcn/ui Drawer docs](https://ui.shadcn.com/docs/components/drawer), [Vaul repo](https://github.com/emilkowalski/vaul) | Library advice |
| 2027-01 | [Flutter snack bar change](https://docs.flutter.dev/release/breaking-changes/snackbar-with-action-behavior-update), [HapticFeedback](https://api.flutter.dev/flutter/services/HapticFeedback-class.html) | Flutter reference |

Added beyond the video: the limit on the radius formula, undo versus confirm, unknown payment outcomes, the still hit area, accessibility, and everything outside React.

## Adding something new

1. Decide which rule it belongs to. If it fits none, it may be a separate skill.
2. Put the principle in `SKILL.md` and the code in the platform file.
3. If it conflicts with an existing rule, settle it and keep one version.
4. Check claims about libraries and APIs against their docs.
5. Add a row above and a line below.

## Changes

- **1.0.0 (2027-01-01):** First version.
