import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../../domain/models/model.dart';
import '../../../app/extenstion.dart';
import '../../../app/app_prefs.dart';
import '../../../app/di.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/routes.dart';
import '../../common/cached_network_image_widget.dart';
import '../viewModel/drop_bloc.dart';
import '../viewModel/drop_event.dart';
import '../viewModel/drop_state.dart';
import '../widgets/drop_session_card.dart';
import '../widgets/drop_item_card.dart';

class DropView extends StatefulWidget {
  const DropView({super.key});

  @override
  State<DropView> createState() => _DropViewState();
}

class _DropViewState extends State<DropView> {
  String? _pendingPurchaseName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocConsumer<DropBloc, DropState>(
          listenWhen: (previous, current) {
            final completedPurchase = previous is Loaded &&
                current is Loaded &&
                previous.isPurchasing &&
                !current.isPurchasing;
            final purchaseFailed = current is Error && _pendingPurchaseName != null;
            return completedPurchase || purchaseFailed;
          },
          listener: (context, state) {
            final name = _pendingPurchaseName;
            _pendingPurchaseName = null;
            if (state is Error) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('فشل شراء العنصر${name != null ? ' ($name)' : ''}'),
                  backgroundColor: ColorManager.error,
                ),
              );
              return;
            }
            if (name == null) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('تم شراء $name بنجاح'),
                backgroundColor: ColorManager.success,
              ),
            );
          },
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingState(),
              loaded: (dropSession, dropItems, isParticipating, isPurchasing) => _buildLoadedContent(
                context,
                dropSession,
                dropItems,
                isPurchasing,
              ),
              error: (message) => _buildErrorState(context, message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Builder(
      builder: (context) {
        final theme = Theme.of(context);
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LoadingAnimationWidget.staggeredDotsWave(
                color: ColorManager.primary,
                size: 50,
              ),
              SizedBox(height: AppHeight.s20),
              Text(
                'جاري تحميل القافلة...',
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: theme.colorScheme.onSurface,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    final friendlyMessage = _mapErrorMessage(message);
    final showWalletCta = message.contains('NOT_ENOUGH_FUNDS');
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppWidth.s24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(AppWidth.s20),
              decoration: BoxDecoration(
                color: ColorManager.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: AppSize.s64,
                color: ColorManager.error,
              ),
            ),
            SizedBox(height: AppHeight.s24),
            Text(
              friendlyMessage,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
              textAlign: TextAlign.center,
            ),
            if (showWalletCta) ...[
              SizedBox(height: AppHeight.s10),
              Text(
                'اشحن محفظتك ثم حاول مرة أخرى',
                style: getRegularStyle(
                  fontSize: FontSize.s13,
                  color: ColorManager.white.withValues(alpha: 0.8),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            SizedBox(height: AppHeight.s24),
            Column(
              children: [
                ElevatedButton.icon(
                  onPressed: () => context.read<DropBloc>().add(const DropEvent.refreshDropSession()),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('إعادة المحاولة'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.primary,
                    foregroundColor: ColorManager.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: AppWidth.s24,
                      vertical: AppHeight.s12,
                    ),
                  ),
                ),
                if (showWalletCta) ...[
                  SizedBox(height: AppHeight.s12),
                  OutlinedButton(
                    onPressed: () => context.push(Routes.wallet),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ColorManager.white,
                      side: BorderSide(
                        color: ColorManager.white.withValues(alpha: 0.6),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: AppWidth.s24,
                        vertical: AppHeight.s12,
                      ),
                    ),
                    child: const Text('اشحن الآن'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _mapErrorMessage(String message) {
    if (message.contains('NOT_ENOUGH_FUNDS')) {
      return 'رصيدك غير كاف لإتمام الشراء';
    }
    if (message.contains('UNAUTHORIZED')) {
      return 'يرجى تسجيل الدخول أولاً';
    }
    if (message.contains('DROP_OR_ITEM_NOT_AVAILABLE')) {
      return 'القافلة أو العنصر غير متاح الآن';
    }
    return message;
  }

  Widget _buildLoadedContent(
    BuildContext context,
    dropSession,
    dropItems,
    bool isPurchasing,
  ) {
    return Column(
      children: [
        // Custom Header
        _buildCustomHeader(context),
        
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.all(AppWidth.s16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drop Session Status Card (Second Image - Top)
                DropSessionCard(dropSession: dropSession),
                
                SizedBox(height: AppHeight.s24),
                
                // Available Items Grid (First Image - Below)
                _buildDropItemsGrid(context, dropItems, isPurchasing),
                
                SizedBox(height: AppHeight.s32),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppWidth.s20,
        vertical: AppHeight.s16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left - Refresh Icon (White circular icon)
          Container(
            width: AppWidth.s40,
            height: AppHeight.s40,
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.refresh_rounded,
                color: ColorManager.white,
                size: AppSize.s24,
              ),
              onPressed: () {
                context.read<DropBloc>().add(const DropEvent.refreshDropSession());
              },
            ),
          ),
          
          // Center - Title
          Text(
            'قافلة اليوم',
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: ColorManager.white,
            ),
          ),
          
          // Right - Arrow Icon (White)
          Container(
            width: AppWidth.s40,
            height: AppHeight.s40,
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: ColorManager.white,
                size: AppSize.s24,
              ),
              onPressed: () => context.pop(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropItemsGrid(BuildContext context, dropItems, bool isPurchasing) {
    if (dropItems.isEmpty) {
      return Container(
        padding: EdgeInsets.all(AppWidth.s32),
        decoration: BoxDecoration(
          color: ColorManager.secondaryDark,
          borderRadius: BorderRadius.circular(AppRadius.s20),
          boxShadow: [
            BoxShadow(
              color: ColorManager.shadowDark,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Text('📦', style: TextStyle(fontSize: 64)),
            SizedBox(height: AppHeight.s16),
            Text(
              'لا توجد عناصر متاحة في القافلة',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppHeight.s16),
            ElevatedButton.icon(
              onPressed: () {
                context.read<DropBloc>().add(const DropEvent.loadDropItems());
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('تحديث'),
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.white,
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'يتم التحديث تلقائياً',
              style: getRegularStyle(
                fontSize: FontSize.s12,
                color: ColorManager.white.withValues(alpha: 0.7),
              ),
            ),
            Text(
              'العناصر المتاحة',
              style: getBoldStyle(
                fontSize: FontSize.s20,
                color: ColorManager.white,
              ),
            ),
          ],
        ),
        SizedBox(height: AppHeight.s16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: AppWidth.s12,
            mainAxisSpacing: AppHeight.s12,
            childAspectRatio: 0.7, // Adjusted to prevent overflow
          ),
          itemCount: dropItems.length,
          itemBuilder: (context, index) {
            return DropItemCard(
              item: dropItems[index],
              isPurchasing: isPurchasing,
              onTap: () => _showPurchaseDialog(context, dropItems[index]),
            );
          },
        ),
      ],
    );
  }

  void _showPurchaseDialog(BuildContext context, DropItemM item) {
    final dropBloc = context.read<DropBloc>();
    final parentContext = context;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: ColorManager.secondaryDark,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.s20),
        ),
        title: Text(
          item.name ?? 'عنصر',
          style: getBoldStyle(
            fontSize: FontSize.s18,
            color: ColorManager.white,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Item Image
            Center(
              child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.s12),
                      child: CachedNetworkImageWidget(
                        imageUrl: item.imageUrl!.toNetworkImageUrl(),
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                        placeholder: Container(
                          width: 120,
                          height: 120,
                          color: ColorManager.backgroundDark,
                          child: Center(
                            child: Text(
                              item.icon ?? '📦',
                              style: const TextStyle(fontSize: 48),
                            ),
                          ),
                        ),
                        errorWidget: Center(
                          child: Text(
                            item.icon ?? '📦',
                            style: const TextStyle(fontSize: 48),
                          ),
                        ),
                      ),
                    )
                  : Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: ColorManager.backgroundDark,
                        borderRadius: BorderRadius.circular(AppRadius.s12),
                      ),
                      child: Center(
                        child: Text(
                          item.icon ?? '📦',
                          style: const TextStyle(fontSize: 48),
                        ),
                      ),
                    ),
            ),
            SizedBox(height: AppHeight.s16),
            // Price (in Dinars)
            Container(
              padding: EdgeInsets.all(AppWidth.s12),
              decoration: BoxDecoration(
                color: ColorManager.backgroundDark,
                borderRadius: BorderRadius.circular(AppRadius.s12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.star_rounded,
                    color: ColorManager.warning,
                    size: AppSize.s20,
                  ),
                  SizedBox(width: AppWidth.s8),
                  Text(
                    'السعر: ${item.price ?? 0} دينار',
                    style: getBoldStyle(
                      fontSize: FontSize.s16,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppHeight.s12),
            // Stock
            Container(
              padding: EdgeInsets.all(AppWidth.s12),
              decoration: BoxDecoration(
                color: ColorManager.backgroundDark,
                borderRadius: BorderRadius.circular(AppRadius.s12),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.inventory_2_rounded,
                    color: ColorManager.success,
                    size: AppSize.s20,
                  ),
                  SizedBox(width: AppWidth.s8),
                  Text(
                    'المخزون المتبقي: ${item.stock ?? 0}',
                    style: getRegularStyle(
                      fontSize: FontSize.s14,
                      color: ColorManager.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: getMediumStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white.withValues(alpha: 0.7),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final state = dropBloc.state;
              if (state is! Loaded) {
                ScaffoldMessenger.of(parentContext).showSnackBar(
                  const SnackBar(content: Text('تعذر تنفيذ العملية الآن')),
                );
                return;
              }
              final now = DateTime.now();
              final isWithinWindow = now.isAfter(state.dropSession.startTime) &&
                  now.isBefore(state.dropSession.endTime);
              if (!state.dropSession.isActive || !isWithinWindow) {
                ScaffoldMessenger.of(parentContext).showSnackBar(
                  const SnackBar(content: Text('القافلة غير متاحة الآن')),
                );
                return;
              }
              if ((item.stock ?? 0) <= 0) {
                ScaffoldMessenger.of(parentContext).showSnackBar(
                  const SnackBar(content: Text('نفذت الكمية')),
                );
                return;
              }
              final token = getIt<AppPrefs>().getToken();
              if (token == null || token.isEmpty) {
                ScaffoldMessenger.of(parentContext).showSnackBar(
                  const SnackBar(content: Text('يرجى تسجيل الدخول أولاً')),
                );
                return;
              }
              Navigator.pop(context);
              setState(() {
                _pendingPurchaseName = item.name ?? 'عنصر';
              });
              ScaffoldMessenger.of(parentContext).showSnackBar(
                const SnackBar(content: Text('جاري الشراء...')),
              );
              dropBloc.add(DropEvent.purchaseItem(item.id));
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              foregroundColor: ColorManager.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.s12),
              ),
            ),
            child: Text(
              'شراء',
              style: getBoldStyle(
                fontSize: FontSize.s14,
                color: ColorManager.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
