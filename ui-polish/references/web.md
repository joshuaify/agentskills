# Web

Applies to plain HTML, React, Vue, Svelte, Angular and server-rendered pages. The CSS is the same in all of them.

Working code is in `assets/`. To see it, run `python3 -m http.server` in `assets/` and open `demo.html`. Adapt it to the project's tokens and component style. Do not paste it in beside an existing button component.

| File | Contains |
|---|---|
| `assets/polish.css` | Tokens, nested radius, both press styles, button states, popover, toast, reduced motion |
| `assets/action-button.js` | State handling with no framework: lock, success hold, error, announcement |

## Nested radius

```css
.card {
  --radius: 24px;
  --gap: 8px;
  border-radius: var(--radius);
  padding: var(--gap);
}
.card > .card__inner {
  border-radius: max(0px, calc(var(--radius) - var(--gap)));
}
```

Add the border width to the gap if the card has a border. In Tailwind: `rounded-[24px] p-2` outside, `rounded-[16px]` inside. Read the project's Tailwind theme before assuming what `rounded-xl` means.

## Press feedback and the lost click

A browser fires `click` only if the pointer goes down and up on the same element. If the button itself shrinks or moves, a press near its edge can end outside it, and nothing happens. Keep the `<button>` still and move a face inside it:

```html
<button class="btn" type="button">
  <span class="btn__face">Save</span>
</button>
```

```css
.btn:active .btn__face { transform: scale(0.97); }
```

If the markup cannot change, a 3% scale on a small button is a minor risk. Moving the button itself by several pixels is not.

- Put hover styles inside `@media (hover: hover)`, or they stick after a tap on touch screens.
- Use `touch-action: manipulation` on buttons to avoid the double-tap zoom delay.
- If `:active` does not show on iOS Safari, add an empty `touchstart` listener to the document.

## Button states

- Put every label in the same grid cell and toggle `visibility`. The button keeps the width of its longest label.
- While loading, use `aria-disabled="true"` and ignore presses in the handler. The `disabled` attribute can drop keyboard focus.
- Guard with a variable that changes synchronously. In React, state alone is too late for two clicks in one frame, so use a ref.
- Forms also submit with Enter. Put the guard in the submit handler, not only on the button.
- A client-side lock does not protect a payment. The server needs an idempotency key too.

React shape:

```tsx
type State = 'idle' | 'loading' | 'success' | 'error';

function useAction(action: () => Promise<void>, holdMs = 1500) {
  const [state, setState] = useState<State>('idle');
  const busy = useRef(false);
  const timer = useRef<ReturnType<typeof setTimeout>>(undefined);
  useEffect(() => () => clearTimeout(timer.current), []);

  const run = async () => {
    if (busy.current) return;
    busy.current = true;
    clearTimeout(timer.current);
    setState('loading');
    try {
      await action();
      setState('success');
      timer.current = setTimeout(() => setState('idle'), holdMs);
    } catch {
      setState('error');
    } finally {
      busy.current = false;
    }
  };
  return { state, run };
}
```

If the project uses TanStack Query, SWR, React Hook Form or Server Actions, use the pending and error state they already provide.

## Announcements

- Success and progress: an element with `role="status"`.
- Errors: `role="alert"` when the user must act now and focus stays where it is. The same `role="status"` element is enough for a retryable error.
- Render the empty container on page load and change its text later. A container added together with its text is often not read.
- Announce each outcome once. If a toast library already announces, do not add a second region.

## Popover origin

Headless libraries give the trigger position as a CSS variable, and it stays correct when the menu flips:

| Library | `transform-origin` value |
|---|---|
| Radix | `var(--radix-popover-content-transform-origin)` (the middle word changes per component) |
| Base UI | `var(--transform-origin)` |
| Reka UI (Vue) | `var(--reka-popover-content-transform-origin)` (same pattern) |

Without a library, set it by hand to the corner nearest the trigger, such as `top right`.

## Haptics

`navigator.vibrate()` is missing in some major browsers and needs a user gesture first. Treat it as optional:

```js
navigator.vibrate?.(10);
```

For an app in a native shell, use the shell's plugin, such as `@capacitor/haptics`.

## Reduced motion

```css
@media (prefers-reduced-motion: reduce) {
  .btn__face { transition: none; }
  .btn:active .btn__face { transform: none; filter: brightness(0.92); }
}
```

Do not switch off every transition on the page with `*`. Fades and colour changes are still useful, and code that waits for `transitionend` can hang.

JavaScript animation needs its own check. In Motion for React, wrap the app in `<MotionConfig reducedMotion="user">`.
