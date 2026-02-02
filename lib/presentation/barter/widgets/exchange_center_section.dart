import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../viewModel/barter_bloc.dart';
import '../viewModel/barter_event.dart';
import '../viewModel/barter_state.dart';
import 'barter_item_icon.dart';

class ExchangeCenterSection extends StatelessWidget {
  final List<BarterItemM> inventory;
  final String? selectedItem1Id;
  final String? selectedItem2Id;
  final BarterItemM? resultItem;

  const ExchangeCenterSection({
    super.key,
    required this.inventory,
    this.selectedItem1Id,
    this.selectedItem2Id,
    this.resultItem,
  });

  @override
  Widget build(BuildContext context) {
    final item1 = selectedItem1Id != null
        ? inventory.firstWhere((item) => item.id == selectedItem1Id, orElse: () => _getEmptyItem())
        : null;
    final item2 = selectedItem2Id != null
        ? inventory.firstWhere((item) => item.id == selectedItem2Id, orElse: () => _getEmptyItem())
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header with currency
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Currency display
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppWidth.s12,
                vertical: AppHeight.s8,
              ),
              decoration: BoxDecoration(
                color: ColorManager.secondaryDark,
                borderRadius: BorderRadius.circular(AppRadius.s8),
              ),
              child: Row(
                children: [
                  Text(
                    '1,250',
                    style: getBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.primaryLight,
                    ),
                  ),
                  SizedBox(width: AppWidth.s4),
                  Icon(
                    Icons.diamond,
                    color: ColorManager.primaryLight,
                    size: AppSize.s20,
                  ),
                ],
              ),
            ),
            // Title
            Text(
              'مركز المقايضات',
              style: getBoldStyle(
                fontSize: FontSize.s24,
                color: ColorManager.white,
              ),
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s24),
        
        // Exchange slots
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // First Item Slot
            Expanded(
              child: Column(
                children: [
                  Text(
                    'السلعة الأولى',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white,
                    ),
                  ),
                  SizedBox(height: AppHeight.s8),
                  _buildItemSlot(
                    context,
                    item: item1,
                    slot: 1,
                  ),
                ],
              ),
            ),
            
            SizedBox(width: AppWidth.s16),
            
            // Exchange Arrow
            Icon(
              Icons.swap_horiz_rounded,
              color: ColorManager.primaryLight,
              size: AppSize.s32,
            ),
            
            SizedBox(width: AppWidth.s16),
            
            // Second Item Slot
            Expanded(
              child: Column(
                children: [
                  Text(
                    'السلعة الثانية',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white,
                    ),
                  ),
                  SizedBox(height: AppHeight.s8),
                  _buildItemSlot(
                    context,
                    item: item2,
                    slot: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Down Arrow
        Center(
          child: Icon(
            Icons.arrow_downward_rounded,
            color: ColorManager.primaryLight,
            size: AppSize.s32,
          ),
        ),
        
        SizedBox(height: AppHeight.s16),
        
        // Result Slot
        Column(
          children: [
            Text(
              'النتيجة المتوقعة',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white,
              ),
            ),
            SizedBox(height: AppHeight.s8),
            _buildResultSlot(context),
          ],
        ),
        
        SizedBox(height: AppHeight.s24),
        
        // Action Buttons
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  context.read<BarterBloc>().add(const BarterEvent.clearSelection());
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorManager.secondaryDark,
                  foregroundColor: ColorManager.white,
                  padding: EdgeInsets.symmetric(vertical: AppHeight.s16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.s12),
                  ),
                ),
                child: Text(
                  'إلغاء',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
            SizedBox(width: AppWidth.s12),
            Expanded(
              child: ElevatedButton(
                onPressed: (selectedItem1Id != null && selectedItem2Id != null)
                    ? () {
                        if (resultItem == null) {
                          _showNoResultDialog(context);
                          return;
                        }
                        context.read<BarterBloc>().add(const BarterEvent.confirmExchange());
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: (selectedItem1Id != null && selectedItem2Id != null)
                      ? ColorManager.primaryLight
                      : ColorManager.secondaryDark,
                  foregroundColor: ColorManager.white,
                  padding: EdgeInsets.symmetric(vertical: AppHeight.s16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.s12),
                  ),
                ),
                child: Text(
                  'تأكيد المقايضة',
                  style: getBoldStyle(
                    fontSize: FontSize.s16,
                    color: ColorManager.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showNoResultDialog(BuildContext context) {
    final item1Name = _getSelectedName(selectedItem1Id);
    final item2Name = _getSelectedName(selectedItem2Id);
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: ColorManager.secondaryDark,
        title: Text(
          'لا توجد نتيجة',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.white,
          ),
        ),
        content: Text(
          'لا توجد وصفة لهذه العناصر${item1Name != null && item2Name != null ? ': $item1Name + $item2Name' : ''}',
          style: getRegularStyle(
            fontSize: FontSize.s14,
            color: ColorManager.white.withValues(alpha: 0.8),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(
              'حسنًا',
              style: getBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.primaryLight,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String? _getSelectedName(String? itemId) {
    if (itemId == null) return null;
    final item = inventory.firstWhere(
      (entry) => entry.id == itemId,
      orElse: () => _getEmptyItem(),
    );
    return item.name.isNotEmpty ? item.name : null;
  }

  Widget _buildItemSlot(BuildContext context, {BarterItemM? item, required int slot}) {
    return GestureDetector(
      onTap: () => _showItemSelector(context, slot),
      child: Container(
        width: double.infinity,
        height: AppHeight.s100,
        decoration: BoxDecoration(
          color: item != null ? ColorManager.secondaryDark : ColorManager.black.withValues(alpha: 0),
          border: Border.all(
            color: item != null
                ? ColorManager.primaryLight
                : ColorManager.white.withValues(alpha: 0.3),
            width: 2,
            style: item == null ? BorderStyle.solid : BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(AppRadius.s12),
        ),
        child: item != null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              )
            : Center(
                child: Icon(
                  Icons.add,
                  color: ColorManager.white.withValues(alpha: 0.5),
                  size: AppSize.s32,
                ),
              ),
      ),
    );
  }

  Widget _buildResultSlot(BuildContext context) {
    return Container(
      width: AppWidth.s100,
      height: AppHeight.s100,
      decoration: BoxDecoration(
        color: resultItem != null ? ColorManager.secondaryDark : ColorManager.black.withValues(alpha: 0),
        border: Border.all(
          color: resultItem != null
              ? ColorManager.primaryLight
              : ColorManager.white.withValues(alpha: 0.3),
          width: 2,
        ),
        borderRadius: BorderRadius.circular(AppRadius.s12),
      ),
      child: resultItem != null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BarterItemIcon(
                    icon: resultItem!.icon,
                    rarity: resultItem!.rarity,
                    size: AppWidth.s40,
                  ),
                  SizedBox(height: AppHeight.s4),
                  Text(
                    resultItem!.name,
                    style: getBoldStyle(
                      fontSize: FontSize.s12,
                      color: ColorManager.white,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            )
          : Center(
              child: Text(
                '?',
                style: getBoldStyle(
                  fontSize: FontSize.s48,
                  color: ColorManager.white.withValues(alpha: 0.5),
                ),
              ),
            ),
    );
  }

  void _showItemSelector(BuildContext context, int slot) {
    // Get the bloc before showing the modal to ensure we have access to it
    final bloc = context.read<BarterBloc>();
    
    showModalBottomSheet(
      context: context,
      backgroundColor: ColorManager.secondaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
      ),
      builder: (modalContext) => BlocProvider.value(
        value: bloc,
        child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        padding: EdgeInsets.all(AppWidth.s16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'اختر السلعة',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.white,
              ),
            ),
            SizedBox(height: AppHeight.s16),
            Flexible(
              child: GridView.builder(
                shrinkWrap: true,
                physics: const AlwaysScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: AppWidth.s12,
                  mainAxisSpacing: AppHeight.s12,
                  childAspectRatio: 0.8,
                ),
                itemCount: inventory.length,
                itemBuilder: (context, index) {
                  final item = inventory[index];
                  final isSelected = (slot == 1 && selectedItem1Id == item.id) ||
                      (slot == 2 && selectedItem2Id == item.id);
                  return GestureDetector(
                  onTap: () {
                    if (slot == 1) {
                      bloc.add(BarterEvent.selectItem1(item.id));
                    } else {
                      bloc.add(BarterEvent.selectItem2(item.id));
                    }
                    Navigator.pop(modalContext);
                  },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? ColorManager.primaryLight.withValues(alpha: 0.3)
                            : ColorManager.backgroundDark,
                        borderRadius: BorderRadius.circular(AppRadius.s12),
                        border: isSelected
                            ? Border.all(color: ColorManager.primaryLight, width: 2)
                            : null,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          BarterItemIcon(
                            icon: item.icon,
                            rarity: item.rarity,
                            size: AppWidth.s32,
                          ),
                          SizedBox(height: AppHeight.s4),
                          Text(
                            item.name,
                            style: getRegularStyle(
                              fontSize: FontSize.s10,
                              color: ColorManager.white,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            'x${item.quantity}',
                            style: getRegularStyle(
                              fontSize: FontSize.s10,
                              color: ColorManager.white.withValues(alpha: 0.7),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  BarterItemM _getEmptyItem() {
    return BarterItemM(
      id: '',
      name: '',
      icon: '',
      quantity: 0,
      rarity: 'common',
      points: 0,
    );
  }
}
