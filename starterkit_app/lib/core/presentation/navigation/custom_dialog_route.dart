// coverage:ignore-file

import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

@optionalTypeArgs
class CustomDialogRoute<T> extends CustomRoute<T> {
  static const int animationDurationInMs = 300;
  static const int reverseAnimationDurationInMs = 300;
  static final Color dialogBarrierColor = Colors.black.withValues(alpha: 0.5);

  CustomDialogRoute({required super.page, super.path, super.barrierDismissible = true})
    : super(
        fullscreenDialog: true,
        transitionsBuilder: _dialogTransitionBuilder,
        duration: const Duration(milliseconds: animationDurationInMs),
        reverseDuration: const Duration(milliseconds: reverseAnimationDurationInMs),
        opaque: false,
        barrierColor: dialogBarrierColor,
      );

  static Widget _dialogTransitionBuilder(
    BuildContext _,
    Animation<double> animation,
    Animation<double> _,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      ),
      child: child,
    );
  }
}
