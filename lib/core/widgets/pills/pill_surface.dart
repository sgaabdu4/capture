import 'package:capture/core/theme/overlay_tokens.dart';
import 'package:capture/core/theme/palette.dart';
import 'package:material_ui/material_ui.dart';

/// The charcoal capsule behind every iPhone pill, as `PillBackground` in `Overlay.swift`.
/// Not TapSurface: it is one tap target without a shadow, and a pill floats and holds its own buttons.
class PillSurface extends StatelessWidget {
  const PillSurface({required this.padding, required this.child, super.key});

  final EdgeInsetsGeometry padding;
  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: Palette.charcoal.withValues(alpha: OverlayTokens.pillOpacity),
      borderRadius: const .all(.circular(.infinity)),
      boxShadow: OverlayTokens.pillShadow,
    ),
    child: Padding(padding: padding, child: child),
  );
}
