import 'package:flutter/material.dart';
import 'dart:io';
import '../../../app/app_const.dart';

/// A widget that displays an avatar image, handling both asset paths and URLs
class AvatarImage extends StatelessWidget {
  final String? imagePath;
  final double? size;
  final BoxFit fit;
  final Widget? placeholder;
  final Widget? errorWidget;

  const AvatarImage({
    super.key,
    this.imagePath,
    this.size,
    this.fit = BoxFit.cover,
    this.placeholder,
    this.errorWidget,
  });

  /// Check if the path is an asset path
  bool _isAssetPath(String path) {
    return path.startsWith('assets/');
  }

  /// Check if the path is a URL
  bool _isUrl(String path) {
    return path.startsWith('http://') || path.startsWith('https://');
  }

  /// Check if the path is a local file path
  bool _isFilePath(String path) {
    return path.startsWith('/') && !path.startsWith('//');
  }

  @override
  Widget build(BuildContext context) {
    if (imagePath == null || imagePath!.isEmpty) {
      return placeholder ?? const SizedBox.shrink();
    }

    final path = imagePath!;

    // Handle asset paths
    if (_isAssetPath(path)) {
      return Image.asset(
        path,
        fit: fit,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? const Icon(Icons.person);
        },
      );
    }

    // Handle local file paths
    if (_isFilePath(path)) {
      final file = File(path);
      if (file.existsSync()) {
        return Image.file(
          file,
          fit: fit,
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) {
            return errorWidget ?? const Icon(Icons.person);
          },
        );
      }
    }

    // Handle URLs (http/https)
    if (_isUrl(path)) {
      return Image.network(
        path,
        fit: fit,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          return errorWidget ?? const Icon(Icons.person);
        },
      );
    }

    // Fallback for unknown format - try as asset first, then network
    try {
      return Image.asset(
        path,
        fit: fit,
        width: size,
        height: size,
        errorBuilder: (context, error, stackTrace) {
          // If asset fails, try as network image
          return Image.network(
            path,
            fit: fit,
            width: size,
            height: size,
            errorBuilder: (context, error, stackTrace) {
              return errorWidget ?? const Icon(Icons.person);
            },
          );
        },
      );
    } catch (e) {
      return errorWidget ?? const Icon(Icons.person);
    }
  }
}

/// Helper function to get the appropriate ImageProvider for an avatar
/// Returns null if imagePath is null or empty
ImageProvider? getAvatarImageProvider(String? imagePath) {
  if (imagePath == null || imagePath.isEmpty) {
    return null;
  }

  // Asset path
  if (imagePath.startsWith('assets/')) {
    return AssetImage(imagePath);
  }

  // Local file path
  if (imagePath.startsWith('/') && !imagePath.startsWith('//')) {
    final file = File(imagePath);
    if (file.existsSync()) {
      return FileImage(file);
    }
    // If file doesn't exist, return null
    return null;
  }

  // URL
  if (imagePath.startsWith('http://') || imagePath.startsWith('https://')) {
    return NetworkImage(imagePath);
  }

  // If it starts with /assets/ or assets/, convert to network URL
  if (imagePath.startsWith('/assets/') || imagePath.startsWith('assets/')) {
    final baseUrl = AppConst.baseServerUrl;
    final networkPath = imagePath.startsWith('/') 
        ? '$baseUrl$imagePath' 
        : '$baseUrl/$imagePath';
    return NetworkImage(networkPath);
  }

  // Default: try as network image (fallback)
  return NetworkImage(imagePath);
}

