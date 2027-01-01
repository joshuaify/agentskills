# Flutter

Use the Material or Cupertino buttons and add feedback around them. They already handle focus, semantics and ink.

> The code in this file was written from the API docs and has not been compiled in this repo. Run `flutter analyze` after adapting it.

## Scale on press

```dart
class PressScale extends StatefulWidget {
  const PressScale({super.key, required this.child, this.scale = 0.97});

  final Widget child;
  final double scale;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _pressed = false;

  void _set(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Listener(
      onPointerDown: (_) => _set(true),
      onPointerUp: (_) => _set(false),
      onPointerCancel: (_) => _set(false),
      child: AnimatedScale(
        scale: _pressed && !reduced ? widget.scale : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}
```

Wrap a real button: `PressScale(child: FilledButton(onPressed: _save, child: ...))`. Do not wrap a disabled button.

## Four states

```dart
enum ActionStatus { idle, loading, success, error }

Future<void> _save() async {
  if (_status == ActionStatus.loading) return;
  setState(() => _status = ActionStatus.loading);
  try {
    await widget.onSave();
    if (!mounted) return;
    HapticFeedback.lightImpact();
    setState(() => _status = ActionStatus.success);
  } catch (_) {
    if (!mounted) return;
    setState(() => _status = ActionStatus.error);
  }
}
```

- The guard reads `_status` directly, and `setState` changes it synchronously, so a second tap is ignored.
- Setting `onPressed: null` while loading disables the button and can drop focus. Keep the callback and let the guard return.
- Keep the width fixed by laying all labels in a `Stack` and hiding the inactive ones with `Visibility` and `maintainSize: true` (it also needs `maintainState` and `maintainAnimation`).
- Put the result text in `Semantics(liveRegion: true, child: ...)`.

## Undo

```dart
ScaffoldMessenger.of(context)
  ..hideCurrentSnackBar()
  ..showSnackBar(
    SnackBar(
      content: const Text('Glass added'),
      duration: const Duration(seconds: 6),
      persist: false,
      action: SnackBarAction(label: 'Undo', onPressed: _undo),
    ),
  );
```

From Flutter 3.38, a snack bar with an action stays open unless `persist: false` is set. Older versions do not have that property. Leaving it open is the more accessible choice, so set `persist: false` only when the message would block something.

## Other rules on this platform

- **Radius:** `math.max(0.0, outer - gap)`.
- **Haptics:** `HapticFeedback.lightImpact()` for taps and `selectionClick()` for pickers. Newer versions add `successNotification()`, `warningNotification()` and `errorNotification()`. Check the project's SDK version.
- **Popover origin:** `MenuAnchor` and `PopupMenuButton` handle placement. For a custom menu, set `alignment` on `ScaleTransition`, for example `Alignment.topRight`.
- **Sheets:** `showModalBottomSheet` already drags and dismisses. Use `DraggableScrollableSheet` when it contains a scrolling list.
- **Tokens:** keep radii, durations and curves in a `ThemeExtension`.
