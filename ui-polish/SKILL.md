---
name: ui-polish
description: >-
  Audits and improves the feel of an existing or new front end without a redesign
  or new features: nested corner radii, button states (idle, loading, success,
  error), undo and confirmation, press feedback, haptics, purposeful motion,
  popover origin and bottom sheets. Works with any framework, including React,
  Next.js, Vue, Nuxt, Svelte, Angular, plain HTML/CSS, React Native and Flutter.
  Use when the user asks to polish a UI, make an app feel better, premium, smooth,
  responsive or tactile, fix a screen that feels cheap, flat, basic or AI-generated,
  add micro-interactions, or improve buttons, toasts, menus, drawers or loading
  feedback. Also use when building a new screen with interactive controls.
---

# UI polish

Small details tell users that a product works and can be trusted. This skill finds the details that are missing and fixes them inside the existing design.

Polish does not rescue a product that solves no real problem, and it does not replace a working flow. If the screen has a broken flow or missing feature, report that first.

## Boundaries

- Keep the layout, colours, type, copy and features unless the user asks to change them. A polish pass that turns into a redesign is hard to review and often unwanted.
- Use the project's own tokens, components and libraries before adding anything.
- Match the product's tone. A habit tracker can be playful. A bank transfer should be calm.

## Workflow

1. **Read the project.** Find the framework, the design tokens, the shared button, card, toast and menu components, and any motion library already installed.
2. **Load the matching reference.**

   | Project | Read |
   |---|---|
   | Any web framework or plain HTML | [references/web.md](references/web.md) |
   | React Native, Expo | [references/react-native.md](references/react-native.md) |
   | Flutter | [references/flutter.md](references/flutter.md) |
   | Choosing or replacing a library | [references/libraries.md](references/libraries.md) |
   | Anything else (SwiftUI, Compose, desktop) | Apply the rules below with the platform's own controls. Check its current docs for API names. |

3. **Audit** against the five rules. For each finding give the file, the problem, the fix and a priority:
   - **High:** the user can lose work, act twice, or not know what happened.
   - **Medium:** the interface responds, but feels wrong or inconsistent.
   - **Low:** visual refinement.
4. **Agree the scope.** When the user asked for a review or named a whole screen or app, show the audit and wait. When they asked for a specific fix, or said to go ahead, make the change. When building something new, apply the rules as you write.
5. **Fix shared components first.** One change to the button component beats forty changes to pages.
6. **Verify** with the checklist at the end, in the running app where possible. Report what you could not check.

## Rule 1: Nested corners share a centre

When a rounded element sits close inside another, equal radii make the gap look thicker at the corners.

`inner radius = max(0, outer radius - gap)`

The gap is the padding plus any border on the outer element. Outer 24 with padding 8 gives inner 16.

- This matters when the gap is smaller than the outer radius. With a larger gap the formula reaches 0, and the corners no longer read as a pair. Use the normal radius token there.
- The inner element must actually sit in the corner. A button in the middle of a card needs no adjustment.
- Work from the outside in when there are three levels.
- Pills and circles keep their shape.

## Rule 2: Every action reports its state, and mistakes can be recovered

### Four states

| State | What the user sees | Rules |
|---|---|---|
| Idle | A verb that names the action | |
| Loading | Immediate change, same button size | Block repeat presses. Keep keyboard focus on the button. |
| Success | Confirmation at the point of action | Hold about 1 to 2 seconds, then return to idle or move on. Update the related data at the same time. |
| Error | What failed and what to do next, near the action | Stay until the user acts. Keep their input. Offer retry when a retry can work. |

- If the result is instant and visible (a toggle, a counter), the changed value is the confirmation. Do not add a spinner.
- Show real progress when it can be measured. Do not invent a percentage.
- A timeout is not always a failure. If a payment or submission may have gone through, say it is being checked and read the real status from the server. Do not invite a blind retry.

### Undo or confirm

Choose by what the action costs, not by what looks nicer.

| Action | Pattern |
|---|---|
| Cheap and reversible: log an entry, archive, mark as read | Do it at once. Offer undo. |
| Deletes something the system can restore | Soft delete. Offer undo, and keep a second way back such as a trash view. |
| Moves money, sends to other people, or cannot be reversed | Confirm first and name the amount, recipient or item. Lock the button while it runs. Make the request idempotent on the server. |

- Undo must reverse the real change, including on the server. Hiding a row is not an undo.
- Give at least 5 seconds, and pause the timer while the message has hover or focus.
- If an optimistic update fails, put the old value back and say so.

## Rule 3: Controls respond to being pressed

Pick **one** press style for the product and use it on every button of the same kind.

| Style | How | Suits |
|---|---|---|
| Scale | Scale to about 0.97 on press, back to 1 on release, 100 to 160 ms | Most products |
| Physical | A solid shadow below the button. On press, move the face down by exactly the shadow depth while the shadow goes to 0. A 5 px shadow moves 5 px. | Playful products, games, learning, habits |

- React on press down, not on release.
- Large surfaces need less. A full-width card at 0.97 moves a lot, so use about 0.99.
- Move the visible face and keep the hit area still. On the web, a button that moves away from the pointer can lose the click. The web reference shows the structure.
- Keep separate hover, focus, pressed and disabled looks.

### Haptics

- Use a light tap for frequent actions, and the success, warning or error pattern for outcomes.
- One action gets one haptic. Do not fire on scroll, on load or on every keystroke.
- Haptics support a visible change and never replace it. Many devices and browsers have none.

## Rule 4: Motion explains a relationship

Before adding an animation, finish this sentence: "This motion shows the user that ...". If there is no ending, leave the animation out.

- **Origin.** Menus, popovers and tooltips grow from their trigger. A menu opened by a top-right button has its origin at the top right. Centred dialogs grow from the centre.
- **Start close to full size.** Scale from about 0.95 with a fade. Growing from 0 looks detached.
- **Keep it short.** Roughly 100 to 160 ms for a press, 150 to 250 ms for a menu, 250 to 400 ms for a sheet. Entry eases out. Exit is equal or faster.
- **Be consistent.** The same kind of element uses the same duration and easing everywhere. Store them as tokens.
- **Count the repeats.** Something seen a hundred times a day needs less motion than something seen once. Keyboard shortcuts usually need none.
- **Stay interruptible.** A menu closed halfway through opening should turn back from where it is.
- On the web, animate `transform` and `opacity`. Animating size or position causes layout work and dropped frames.

## Rule 5: Use a library for hard interactions, then finish it

Bottom sheets, drag to dismiss, toasts, focus trapping and menu keyboard support have many edge cases. Use a maintained library. Then spend the time on what the library cannot know: your radii, tokens, motion, copy and states.

- Prefer what the project already has. Do not add a second library for the same job.
- Check that a library is maintained before adding it.
- Do not add a dependency for something one CSS transition can do.

## Accessibility is part of polish

- **Reduced motion:** when the system setting is on, remove movement and scaling. Keep colour, opacity and text feedback.
- **Announcements:** loading, success and error must reach screen readers without moving focus.
- **Keyboard:** visible focus on every control. Menus and sheets return focus to their trigger on close.
- **Touch targets:** at least 44 x 44 pt on iOS, 48 x 48 dp on Android. On the web, aim for 44 px.
- **Colour:** never the only sign of success or error.

## Audit format

```
## UI polish audit: <screen>

| # | Priority | Where | Problem | Fix |
|---|---|---|---|---|
| 1 | High | CheckoutForm.tsx:42 | Pay can be pressed twice while the request runs | Lock while loading, send an idempotency key |

Already good: <what to leave alone>
Not checked: <what needs a device, a backend or a decision>
```

List only real findings. If a rule is already met, say so and move on.

## Final checklist

- [ ] Close nested corners follow the radius rule, with no negative values
- [ ] Every async action has loading, success and error
- [ ] A fast double press sends one request
- [ ] The button does not change size between states
- [ ] Errors say what to do next and keep the user's input
- [ ] Reversible actions have a working undo, and costly ones have a confirmation
- [ ] One press style, and a press near the button's edge still registers
- [ ] Menus open from their trigger
- [ ] Durations and easings come from tokens
- [ ] Reduced motion, keyboard and screen reader behaviour tested
- [ ] Layout, copy and features unchanged unless requested
