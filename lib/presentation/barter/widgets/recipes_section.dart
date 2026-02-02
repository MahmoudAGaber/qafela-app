import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../viewModel/barter_bloc.dart';
import '../viewModel/barter_state.dart';
import 'barter_item_icon.dart';

class RecipesSection extends StatelessWidget {
  final List<BarterItemM> inventory;
  final int? maxItems;
  final VoidCallback? onViewAll;

  const RecipesSection({
    super.key,
    required this.inventory,
    this.maxItems,
    this.onViewAll,
  });

  Color _getRarityColor(String rarity) {
    switch (rarity) {
      case 'legendary':
        return ColorManager.purple;
      case 'epic':
        return ColorManager.blue;
      case 'rare':
        return ColorManager.info;
      default:
        return ColorManager.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<BarterBloc>();
    final recipes = bloc.getRecipes();
    final visibleRecipes = maxItems == null
        ? recipes
        : recipes.take(maxItems!).toList();

    if (visibleRecipes.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title + View All
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (onViewAll != null)
              GestureDetector(
                onTap: onViewAll,
                child: Text(
                  'عرض الكل',
                  style: getBoldStyle(
                    fontSize: FontSize.s14,
                    color: ColorManager.primaryLight,
                  ),
                ),
              )
            else
              const SizedBox.shrink(),
            Text(
              'الوصفات',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.white,
              ),
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Recipes List
        ...visibleRecipes.map((recipe) => _buildRecipeCard(context, recipe)),
      ],
    );
  }

  Widget _buildRecipeCard(BuildContext context, RecipeM recipe) {
    final hasItem1 = inventory.any((item) => item.id == recipe.item1.id && item.quantity > 0);
    final hasItem2 = inventory.any((item) => item.id == recipe.item2.id && item.quantity > 0);
    final canCraft = hasItem1 && hasItem2;

    return Container(
      margin: EdgeInsets.only(bottom: AppHeight.s12),
      padding: EdgeInsets.all(AppWidth.s16),
      decoration: BoxDecoration(
        color: ColorManager.secondaryDark,
        borderRadius: BorderRadius.circular(AppRadius.s12),
        border: canCraft
            ? Border.all(
                color: ColorManager.primary.withValues(alpha: 0.5),
                width: 1,
              )
            : null,
      ),
      child: Row(
        children: [
          // Result Item
          Container(
            width: AppWidth.s56,
            height: AppHeight.s56,
            decoration: BoxDecoration(
              color: _getRarityColor(recipe.result.rarity).withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: _getRarityColor(recipe.result.rarity),
                width: 2,
              ),
            ),
            child: Center(
              child: BarterItemIcon(
                icon: recipe.result.icon,
                rarity: recipe.result.rarity,
                size: AppWidth.s40,
              ),
            ),
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Result Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${recipe.result.points} نقطة',
                  style: getRegularStyle(
                    fontSize: FontSize.s12,
                    color: ColorManager.white.withValues(alpha: 0.6),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Arrow
          Icon(
            Icons.arrow_back_ios_rounded,
            color: ColorManager.white.withValues(alpha: 0.5),
            size: AppSize.s20,
          ),
          
          SizedBox(width: AppWidth.s12),
          
          // Ingredients
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: AppWidth.s120),
            child: Column(
              children: [
                // Item 1
                Row(
                  children: [
                    Container(
                      width: AppWidth.s40,
                      height: AppHeight.s40,
                      decoration: BoxDecoration(
                        color: hasItem1
                            ? ColorManager.backgroundDark
                            : ColorManager.backgroundDark.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: hasItem1
                              ? ColorManager.success
                              : ColorManager.grey.withValues(alpha: 0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: BarterItemIcon(
                          icon: recipe.item1.icon,
                          rarity: recipe.item1.rarity,
                          size: AppWidth.s28,
                        ),
                      ),
                    ),
                    SizedBox(width: AppWidth.s4),
                    Text(
                      '+',
                      style: TextStyle(
                        color: ColorManager.white.withValues(alpha: 0.5),
                        fontSize: FontSize.s16,
                      ),
                    ),
                    SizedBox(width: AppWidth.s4),
                    // Item 2
                    Container(
                      width: AppWidth.s40,
                      height: AppHeight.s40,
                      decoration: BoxDecoration(
                        color: hasItem2
                            ? ColorManager.backgroundDark
                            : ColorManager.backgroundDark.withValues(alpha: 0.3),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: hasItem2
                              ? ColorManager.success
                              : ColorManager.grey.withValues(alpha: 0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: BarterItemIcon(
                          icon: recipe.item2.icon,
                          rarity: recipe.item2.rarity,
                          size: AppWidth.s28,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
