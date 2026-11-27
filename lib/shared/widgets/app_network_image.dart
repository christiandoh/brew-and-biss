import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// Image réseau avec états de chargement et d'erreur maîtrisés.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  final String url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      url,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      loadingBuilder:
          (BuildContext context, Widget child, ImageChunkEvent? progress) {
            if (progress == null) return child;
            return Container(
              width: width,
              height: height,
              color: AppColors.surfaceMuted,
              alignment: Alignment.center,
              child: const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.accentOrange,
                ),
              ),
            );
          },
      errorBuilder:
          (BuildContext context, Object error, StackTrace? stackTrace) {
            return Container(
              width: width,
              height: height,
              color: AppColors.surfaceMuted,
              alignment: Alignment.center,
              child: const Icon(
                Icons.local_cafe_outlined,
                color: AppColors.textSecondary,
                size: 28,
              ),
            );
          },
    );
  }
}
