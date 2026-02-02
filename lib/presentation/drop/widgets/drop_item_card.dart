import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../domain/models/model.dart';
import '../../../app/extenstion.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../common/cached_network_image_widget.dart';
import 'dotted_pattern_painter.dart';

class DropItemCard extends StatelessWidget {
  final DropItemM item;
  final bool isPurchasing;
  final VoidCallback? onTap;

  const DropItemCard({
    super.key,
    required this.item,
    this.isPurchasing = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isOutOfStock = (item.stock ?? 0) <= 0;
    final rarity = item.rarity;
    final showRarityBadge = rarity.showsBadge;
    final maxStock = item.maxStock ?? 100;
    final currentStock = item.stock ?? 0;
    final stockPercentage = maxStock > 0 ? ((currentStock / maxStock) * 100).toInt() : 0;
    final progress = maxStock > 0 ? currentStock / maxStock : 0.0;
    final isLowStock = stockPercentage <= 10 && !isOutOfStock;

    return Container(
      constraints: BoxConstraints(
        minHeight: 0,
        maxHeight: double.infinity,
      ),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark, // Dark gray card
        borderRadius: BorderRadius.circular(AppRadius.s16),
        boxShadow: [
          BoxShadow(
            color: ColorManager.shadowDark,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isOutOfStock ? null : onTap,
          borderRadius: BorderRadius.circular(AppRadius.s16),
          child: Stack(
            children: [
              // Dotted Background Pattern
              Positioned.fill(
                child: CustomPaint(
                  painter: DottedPatternPainter(),
                ),
              ),
              
              // Out of Stock Overlay (at bottom)
              if (isOutOfStock)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppWidth.s12,
                      vertical: AppHeight.s8,
                    ),
                    decoration: BoxDecoration(
                      color: ColorManager.error,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(AppRadius.s16),
                        bottomRight: Radius.circular(AppRadius.s16),
                      ),
                    ),
                    child: Text(
                      'نفذت الكمية',
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              
              Padding(
                padding: EdgeInsets.only(
                  left: AppWidth.s12,
                  right: AppWidth.s12,
                  top: AppWidth.s12,
                  bottom: isOutOfStock ? AppHeight.s40 : AppWidth.s12, // Extra padding at bottom when out of stock
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Rarity Badge (Top Right) - Purple
                    if (showRarityBadge)
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppWidth.s10,
                            vertical: AppHeight.s6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF9C27B0), // Purple color
                            borderRadius: BorderRadius.circular(AppRadius.s20),
                          ),
                          child: Text(
                            rarity.localizationKey.tr(),
                            style: getBoldStyle(
                              fontSize: FontSize.s12,
                              color: ColorManager.white,
                            ),
                          ),
                        ),
                      ),
                    
                    if (showRarityBadge) SizedBox(height: AppHeight.s4),
                    
                    // Item Icon/Image (Centered)
                    Expanded(
                      flex: 2,
                      child: Center(
                        child: Opacity(
                          opacity: isOutOfStock ? 0.3 : 1.0,
                          child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(AppRadius.s8),
                                  child: CachedNetworkImageWidget(
                                    imageUrl: item.imageUrl!.toNetworkImageUrl(),
                                    width: 80,
                                    height: 80,
                                    fit: BoxFit.cover,
                                    placeholder: Container(
                                      width: 80,
                                      height: 80,
                                      color: ColorManager.backgroundDark,
                                      child: Center(
                                        child: Text(
                                          item.icon ?? '📦',
                                          style: const TextStyle(fontSize: 40),
                                        ),
                                      ),
                                    ),
                                    errorWidget: Center(
                                      child: Text(
                                        item.icon ?? '📦',
                                        style: const TextStyle(fontSize: 40),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ),
                                )
                              : Text(
                                  item.icon ?? '📦',
                                  style: const TextStyle(fontSize: 40),
                                  textAlign: TextAlign.center,
                                ),
                        ),
                      ),
                    ),
                    
                    SizedBox(height: AppHeight.s8),
                    
                    // Item Name (Centered)
                    Opacity(
                      opacity: isOutOfStock ? 0.5 : 1.0,
                      child: Text(
                        item.name ?? 'عنصر',
                        style: getBoldStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.white,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    
                    SizedBox(height: AppHeight.s6),
                    
                    // Price (Orange/Yellow) (Centered) - Show dinars for gift cards, points for others
                    Opacity(
                      opacity: isOutOfStock ? 0.5 : 1.0,
                      child: Text(
                        item.id == 'i2' || item.name == 'بطاقة هدايا'
                            ? 'السعر: ${item.price ?? 0} دينار'
                            : '${item.price ?? 0} نقطة',
                        style: getBoldStyle(
                          fontSize: FontSize.s14,
                          color: ColorManager.warning, // Orange color
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    
                    // Stock Info (only show if not out of stock)
                    if (!isOutOfStock) ...[
                      SizedBox(height: AppHeight.s8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '$stockPercentage%',
                            style: getBoldStyle(
                              fontSize: FontSize.s12,
                              color: ColorManager.white,
                            ),
                          ),
                          Text(
                            'المخزون',
                            style: getRegularStyle(
                              fontSize: FontSize.s12,
                              color: ColorManager.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: AppHeight.s4),
                      
                      // Progress Bar (Orange, or Red for low stock)
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppRadius.s4),
                        child: LinearProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          backgroundColor: ColorManager.darkGrey.withValues(alpha: 0.5),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            isLowStock ? ColorManager.error : ColorManager.warning, // Orange or Red
                          ),
                          minHeight: 6,
                        ),
                      ),
                    ],
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
