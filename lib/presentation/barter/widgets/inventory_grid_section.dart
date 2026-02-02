import 'package:flutter/material.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../viewModel/barter_state.dart';
import 'barter_item_icon.dart';

class InventoryGridSection extends StatelessWidget {
  final List<BarterItemM> inventory;

  const InventoryGridSection({
    super.key,
    required this.inventory,
  });

  String _getRarityText(String rarity) {
    switch (rarity) {
      case 'legendary':
        return 'أسطوري';
      case 'epic':
        return 'ملحمي';
      case 'rare':
        return 'نادر';
      default:
        return '';
    }
  }

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'legendary':
        return ColorManager.lightGold; // Light Gold
      case 'epic':
        return ColorManager.lightPurple; // Light Purple
      case 'rare':
        return ColorManager.lightBlue; // Light Blue
      default:
        return ColorManager.black.withValues(alpha: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // View All button
            InkWell(
              onTap: () {
                _showInventorySheet(context);
              },
              child: Text(
                'عرض الكل',
                style: getBoldStyle(
                  fontSize: FontSize.s14,
                  color: ColorManager.primaryLight,
                ),
              ),
            ),
            // Title
            Row(
              children: [
                Icon(
                  Icons.inventory_2_rounded,
                  color: ColorManager.primaryLight,
                  size: AppSize.s24,
                ),
                SizedBox(width: AppWidth.s8),
                Text(
                  'مخزونك',
                  style: getBoldStyle(
                    fontSize: FontSize.s20,
                    color: ColorManager.white,
                  ),
                ),
              ],
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Inventory Grid (2x3)
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: AppWidth.s12,
            mainAxisSpacing: AppHeight.s12,
            childAspectRatio: 0.75,
          ),
          itemCount: 6, // Show 6 slots (2x3 grid)
          itemBuilder: (context, index) {
            if (index < inventory.length) {
              final item = inventory[index];
              final hasRarity = item.rarity != 'common';
              
              return Container(
                padding: EdgeInsets.all(AppWidth.s8),
                decoration: BoxDecoration(
                  color: ColorManager.secondaryDark,
                  borderRadius: BorderRadius.circular(AppRadius.s12),
                  border: hasRarity
                      ? Border.all(
                          color: _getRarityColor(item.rarity),
                          width: 2,
                        )
                      : null,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Rarity Badge
                    if (hasRarity)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: AppWidth.s6,
                          vertical: AppHeight.s2,
                        ),
                        decoration: BoxDecoration(
                          color: _getRarityColor(item.rarity),
                          borderRadius: BorderRadius.circular(AppRadius.s4),
                        ),
                        child: Text(
                          _getRarityText(item.rarity),
                          style: getBoldStyle(
                            fontSize: FontSize.s10,
                            color: ColorManager.white,
                          ),
                        ),
                      ),
                    if (hasRarity) SizedBox(height: AppHeight.s4),
                    
                    // Icon
                    BarterItemIcon(
                      icon: item.icon,
                      rarity: item.rarity,
                      size: AppWidth.s40,
                    ),
                    
                    SizedBox(height: AppHeight.s4),
                    
                    // Name
                    Text(
                      item.name,
                      style: getBoldStyle(
                        fontSize: FontSize.s12,
                        color: ColorManager.white,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    
                    SizedBox(height: AppHeight.s4),
                    
                    // Quantity
                    Text(
                      'الكمية: ${item.quantity}',
                      style: getRegularStyle(
                        fontSize: FontSize.s10,
                        color: ColorManager.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              );
            } else {
              // Empty slot
              return Container(
                decoration: BoxDecoration(
                  color: ColorManager.black.withValues(alpha: 0),
                  border: Border.all(
                    color: ColorManager.white.withValues(alpha: 0.2),
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.s12),
                ),
                child: Center(
                  child: Text(
                    'فارغ',
                    style: getRegularStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.white.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  void _showInventorySheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.secondaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
      ),
      builder: (modalContext) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return Padding(
              padding: EdgeInsets.all(AppWidth.s16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: AppWidth.s48,
                      height: AppHeight.s4,
                      decoration: BoxDecoration(
                        color: ColorManager.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(AppRadius.s8),
                      ),
                    ),
                  ),
                  SizedBox(height: AppHeight.s12),
                  Text(
                    'مخزونك',
                    style: getBoldStyle(
                      fontSize: FontSize.s18,
                      color: ColorManager.white,
                    ),
                  ),
                  SizedBox(height: AppHeight.s12),
                  Expanded(
                    child: GridView.builder(
                      controller: scrollController,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: AppWidth.s12,
                        mainAxisSpacing: AppHeight.s12,
                        childAspectRatio: 0.75,
                      ),
                      itemCount: inventory.length,
                      itemBuilder: (context, index) {
                        final item = inventory[index];
                        final hasRarity = item.rarity != 'common';
                        return Container(
                          padding: EdgeInsets.all(AppWidth.s8),
                          decoration: BoxDecoration(
                            color: ColorManager.secondaryDark,
                            borderRadius: BorderRadius.circular(AppRadius.s12),
                            border: hasRarity
                                ? Border.all(
                                    color: _getRarityColor(item.rarity),
                                    width: 2,
                                  )
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              if (hasRarity)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppWidth.s6,
                                    vertical: AppHeight.s2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _getRarityColor(item.rarity),
                                    borderRadius: BorderRadius.circular(AppRadius.s4),
                                  ),
                                  child: Text(
                                    _getRarityText(item.rarity),
                                    style: getBoldStyle(
                                      fontSize: FontSize.s10,
                                      color: ColorManager.white,
                                    ),
                                  ),
                                ),
                              if (hasRarity) SizedBox(height: AppHeight.s4),
                              BarterItemIcon(
                                icon: item.icon,
                                rarity: item.rarity,
                                size: AppWidth.s40,
                              ),
                              SizedBox(height: AppHeight.s4),
                              Text(
                                item.name,
                                style: getBoldStyle(
                                  fontSize: FontSize.s12,
                                  color: ColorManager.white,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: AppHeight.s4),
                              Text(
                                'الكمية: ${item.quantity}',
                                style: getRegularStyle(
                                  fontSize: FontSize.s10,
                                  color: ColorManager.white.withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
