import 'package:flutter/material.dart';

import '../util/app_extensions.dart';

/// Fullscreen, pinch-to-zoom image lightbox shown over the current screen.
///
/// Dismissed by tapping the dimmed barrier or the close button. Use
/// [FullscreenImageDialog.show] (or the [TappableImagePreview] wrapper) so the
/// gesture + dialog wiring is never repeated per caller.
class FullscreenImageDialog extends StatelessWidget {
  final String assetPath;

  const FullscreenImageDialog({super.key, required this.assetPath});

  static Future<void> show(
    BuildContext context, {
    required String assetPath,
  }) async =>
      await showDialog<void>(
        context: context,
        barrierColor: Colors.black.withValues(alpha: 0.9),
        builder: (_) => FullscreenImageDialog(assetPath: assetPath),
      );

  @override
  Widget build(BuildContext context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            InteractiveViewer(
              minScale: 1,
              maxScale: 4,
              child: Center(
                child: Image.asset(
                  assetPath,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.image_outlined,
                    size: 96,
                    color: Colors.white54,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: Material(
                color: Colors.black45,
                shape: const CircleBorder(),
                child: IconButton(
                  onPressed: () => context.popPage(),
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      );
}
