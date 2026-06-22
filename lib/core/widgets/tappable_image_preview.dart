import 'package:flutter/material.dart';

import 'fullscreen_image_dialog.dart';

/// Wraps any image [child] so tapping it opens a fullscreen, zoomable preview
/// of [assetPath] via [FullscreenImageDialog]. Centralizes the tap-to-enlarge
/// behavior so callers stay simple and never repeat the gesture wiring.
class TappableImagePreview extends StatelessWidget {
  final String assetPath;
  final Widget child;

  const TappableImagePreview({
    super.key,
    required this.assetPath,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => FullscreenImageDialog.show(context, assetPath: assetPath),
        child: child,
      );
}
