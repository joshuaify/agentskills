# React Native and Expo

## Pressable with a still hit area

`Pressable` stays in place. Only the inner view moves.

```tsx
import * as Haptics from 'expo-haptics';
import type { ReactNode } from 'react';
import { Pressable, type StyleProp, type ViewStyle } from 'react-native';
import Animated, {
  ReduceMotion,
  useAnimatedStyle,
  useReducedMotion,
  useSharedValue,
  withTiming,
} from 'react-native-reanimated';

type Props = {
  label: string;
  busy?: boolean;
  onPress: () => void;
  style?: StyleProp<ViewStyle>;
  children: ReactNode;
};

const timing = { duration: 120, reduceMotion: ReduceMotion.System };

export function PressableFace({ label, busy = false, onPress, style, children }: Props) {
  const pressed = useSharedValue(0);
  const reduced = useReducedMotion();

  const face = useAnimatedStyle(() => ({
    opacity: 1 - pressed.value * 0.1,
    transform: [{ scale: reduced ? 1 : 1 - pressed.value * 0.03 }],
  }));

  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={label}
      accessibilityState={{ busy, disabled: busy }}
      onPressIn={() => {
        if (!busy) pressed.value = withTiming(1, timing);
      }}
      onPressOut={() => {
        pressed.value = withTiming(0, timing);
      }}
      onPress={() => {
        if (busy) return;
        void Haptics.impactAsync(Haptics.ImpactFeedbackStyle.Light).catch(() => {});
        onPress();
      }}
    >
      <Animated.View style={[style, face]}>{children}</Animated.View>
    </Pressable>
  );
}
```

`busy` comes from state, so two taps in one frame can both pass. Guard the action with a ref, as in the `useAction` hook in [web.md](web.md). That hook works unchanged here.

For the physical style, place a darker view behind the face, offset down by the depth, and animate `translateY` from 0 to that depth.

## Other rules on this platform

- **Radius:** `Math.max(0, outer - gap)`. On iOS, set `borderCurve: 'continuous'` on both levels or neither.
- **Haptics:** `impactAsync(Light)` for taps, `notificationAsync(Success | Warning | Error)` for outcomes, `selectionAsync()` for pickers. Check on a real device, because simulators do not vibrate.
- **Announcements:** use `accessibilityLiveRegion="polite"` on Android and `AccessibilityInfo.announceForAccessibility()` on iOS.
- **Popover origin:** set `transformOrigin`, for example `'top right'`.
- **Sheets:** use a maintained sheet library. Test with the keyboard open, a scrolling list inside, and the Android back button.
- **Touch area:** add `hitSlop` when the visible control is under 44 pt.
- Run animation on the UI thread with Reanimated, or with `useNativeDriver: true`.
