import 'package:flutter/material.dart';

/// Image loaded from a URL, with a colored placeholder while it downloads
/// and a "broken image" icon if it fails.
class AppNetworkImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final Alignment alignment;
  final Color placeholderColor;
  final double iconSize;
  final Color iconColor;

  const AppNetworkImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
    this.placeholderColor = const Color(0xFFF0F0F0),
    this.iconSize = 32,
    this.iconColor = Colors.grey,
  });

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      fit: fit,
      alignment: alignment,
      frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
        if (wasSynchronouslyLoaded || frame != null) return child;
        return ColoredBox(color: placeholderColor);
      },
      errorBuilder: (context, error, stackTrace) => ColoredBox(
        color: placeholderColor,
        child: Center(
          child: Icon(
            Icons.image_not_supported_outlined,
            size: iconSize,
            color: iconColor,
          ),
        ),
      ),
    );
  }
}
