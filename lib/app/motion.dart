import 'package:flutter/material.dart';

/// Accessibility-driven motion handling (T24).
///
/// Android exposes "remove animations" (also toggled by TalkBack) through
/// [MediaQueryData.disableAnimations]. Foco honours it by removing decorative
/// transitions and by offering zero-duration sheet/dialog styles.

/// Whether the platform asks for reduced motion.
bool reduceMotionOf(BuildContext context) =>
    MediaQuery.maybeDisableAnimationsOf(context) ?? false;

/// A [PageTransitionsBuilder] that swaps routes instantaneously. Used when the
/// user disables animations so tabs and pushes do not slide or fade.
class NoAnimationPageTransitionsBuilder extends PageTransitionsBuilder {
  const NoAnimationPageTransitionsBuilder();

  @override
  Duration get transitionDuration => Duration.zero;

  @override
  Duration get reverseTransitionDuration => Duration.zero;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return child;
  }
}

/// Returns a [ThemeData] whose decorative transitions are removed when
/// [reduceMotion] is true; otherwise returns [theme] unchanged.
ThemeData withReducedMotion(ThemeData theme, {required bool reduceMotion}) {
  if (!reduceMotion) {
    return theme;
  }
  return theme.copyWith(
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: NoAnimationPageTransitionsBuilder(),
        TargetPlatform.fuchsia: NoAnimationPageTransitionsBuilder(),
        TargetPlatform.iOS: NoAnimationPageTransitionsBuilder(),
        TargetPlatform.linux: NoAnimationPageTransitionsBuilder(),
        TargetPlatform.macOS: NoAnimationPageTransitionsBuilder(),
        TargetPlatform.windows: NoAnimationPageTransitionsBuilder(),
      },
    ),
    splashFactory: NoSplash.splashFactory,
  );
}

/// Animation style for bottom sheets and dialogs: no animation when the user
/// asked for reduced motion, otherwise the platform default (`null`).
AnimationStyle? motionSafeAnimationStyle(BuildContext context) =>
    reduceMotionOf(context) ? AnimationStyle.noAnimation : null;

/// Shows a [SnackBar] announced by TalkBack as a live region, so status
/// changes and errors never rely on the user noticing the screen.
void showStatusMessage(BuildContext context, String message) {
  final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Semantics(liveRegion: true, child: Text(message))),
    );
}
