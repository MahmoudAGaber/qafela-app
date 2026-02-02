import 'package:flutter/material.dart';
import '../../../app/extenstion.dart';
import '../../common/cached_network_image_widget.dart';

class BarterItemIcon extends StatelessWidget {
  final String icon;
  final String? rarity;
  final double size;

  const BarterItemIcon({
    super.key,
    required this.icon,
    required this.size,
    this.rarity,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrls = _buildImageUrls(icon, rarity);
    if (imageUrls.isEmpty) {
      return Text(
        icon,
        style: TextStyle(fontSize: size * 0.6),
        textAlign: TextAlign.center,
      );
    }

    return _BarterImageCandidate(
      urls: imageUrls,
      index: 0,
      size: size,
      fallback: _placeholder(),
    );
  }

  Widget _placeholder() {
    return Center(
      child: Text(
        icon,
        style: TextStyle(fontSize: size * 0.6),
        textAlign: TextAlign.center,
      ),
    );
  }

  List<String> _buildImageUrls(String rawIcon, String? rawRarity) {
    final iconKey = rawIcon.trim();
    if (iconKey.isEmpty) return [];
    if (iconKey.startsWith('http://') || iconKey.startsWith('https://')) {
      return [iconKey];
    }
    final hasAlphaNum = RegExp(r'[A-Za-z0-9]').hasMatch(iconKey);
    if (!hasAlphaNum) return [];

    final assetPaths = _pathsForIcon(iconKey, rawRarity);
    return assetPaths.map((path) => path.toNetworkImageUrl()).toList();
  }

  List<String> _pathsForIcon(String iconKey, String? rarity) {
    final encoded = Uri.encodeComponent(iconKey);
    switch (rarity) {
      case 'barter_result':
        return [
          '/assets/caravan/$encoded.png',
          '/assets/barter%20result/$encoded.png',
          '/assets/common/$encoded.png',
          '/assets/rar/$encoded.png',
          '/assets/legandry/$encoded.png',
        ];
      case 'barter':
        return [
          '/assets/barter/$encoded.png',
          '/assets/common/$encoded.png',
          '/assets/caravan/$encoded.png',
          '/assets/barter%20result/$encoded.png',
        ];
      case 'legendary':
        return [
          '/assets/legandry/$encoded.png',
          '/assets/caravan/$encoded.png',
          '/assets/rar/$encoded.png',
          '/assets/common/$encoded.png',
          '/assets/barter%20result/$encoded.png',
        ];
      case 'rare':
        return [
          '/assets/rar/$encoded.png',
          '/assets/caravan/$encoded.png',
          '/assets/common/$encoded.png',
          '/assets/barter%20result/$encoded.png',
        ];
      case 'epic':
        return [
          '/assets/epic/$encoded.png',
          '/assets/caravan/$encoded.png',
          '/assets/rar/$encoded.png',
          '/assets/common/$encoded.png',
          '/assets/barter%20result/$encoded.png',
        ];
      case 'common':
      default:
        return [
          '/assets/common/$encoded.png',
          '/assets/caravan/$encoded.png',
          '/assets/barter/$encoded.png',
          '/assets/barter%20result/$encoded.png',
        ];
    }
  }
}

class _BarterImageCandidate extends StatelessWidget {
  final List<String> urls;
  final int index;
  final double size;
  final Widget fallback;

  const _BarterImageCandidate({
    required this.urls,
    required this.index,
    required this.size,
    required this.fallback,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImageWidget(
      imageUrl: urls[index],
      width: size,
      height: size,
      fit: BoxFit.contain,
      placeholder: fallback,
      errorWidget: index + 1 < urls.length
          ? _BarterImageCandidate(
              urls: urls,
              index: index + 1,
              size: size,
              fallback: fallback,
            )
          : fallback,
    );
  }
}
