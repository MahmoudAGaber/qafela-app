import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/wallet_bloc.dart';
import '../viewModel/wallet_event.dart';
import '../viewModel/wallet_state.dart';
import '../widgets/wallet_balance_card.dart';
import '../widgets/wallet_action_button.dart';
import '../widgets/transaction_item.dart';

class WalletView extends StatefulWidget {
  const WalletView({super.key});

  @override
  State<WalletView> createState() => _WalletViewState();
}

class _WalletViewState extends State<WalletView> {
  @override
  void initState() {
    super.initState();
    context.read<WalletBloc>().add(const WalletEvent.loadWallet());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocBuilder<WalletBloc, WalletState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingState(),
              loaded: (wallet, transactions, isLoadingMore) => _buildLoadedContent(
                context,
                wallet,
                transactions,
                isLoadingMore,
              ),
              error: (message) => _buildErrorState(context, message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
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
            'جاري تحميل المحفظة...',
            style: getRegularStyle(
              fontSize: FontSize.s16,
              color: theme.colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    final theme = Theme.of(context);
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
              message,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: theme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppHeight.s24),
            ElevatedButton(
              onPressed: () => context.read<WalletBloc>().add(const WalletEvent.refreshWallet()),
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
              ),
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadedContent(
    BuildContext context,
    wallet,
    transactions,
    bool isLoadingMore,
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
                // Wallet Balance Card
                WalletBalanceCard(wallet: wallet),
                
                SizedBox(height: AppHeight.s24),
                
                // Action Buttons Grid
                _buildActionButtonsGrid(context),
                
                SizedBox(height: AppHeight.s24),
                
                // Transactions Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Refresh Icon on Left
                    IconButton(
                      icon: Icon(
                        Icons.refresh_rounded,
                        color: ColorManager.primaryLight,
                        size: AppSize.s24,
                      ),
                      onPressed: () {
                        context.read<WalletBloc>().add(const WalletEvent.refreshWallet());
                      },
                    ),
                    // Title on Right
                    Text(
                      'سجل المعاملات',
                      style: getBoldStyle(
                        fontSize: FontSize.s18,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: AppHeight.s16),
                
                // Transactions List
                _buildTransactionsList(transactions),
                
                if (isLoadingMore)
                  Padding(
                    padding: EdgeInsets.all(AppWidth.s16),
                    child: CircularProgressIndicator(color: ColorManager.primary),
                  ),
                
                SizedBox(height: AppHeight.s20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppWidth.s20,
        vertical: AppHeight.s16,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Left - Back Button
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: theme.iconTheme.color,
              size: AppSize.s24,
            ),
          ),
          
          // Right - Title
          Text(
            'المحفظة',
            style: getBoldStyle(
              fontSize: FontSize.s24,
              color: theme.colorScheme.onSurface,
            ),
          ),
          
          // Spacer to balance the layout
          SizedBox(width: AppWidth.s40),
        ],
      ),
    );
  }


  Widget _buildActionButtonsGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: AppWidth.s12,
      mainAxisSpacing: AppHeight.s12,
      childAspectRatio: 1.1,
      children: [
        // Top Right - Top-up Balance (Success Dark)
        WalletActionButton(
          label: 'شحن رصيد',
          icon: Icons.account_balance_wallet_rounded,
          backgroundColor: ColorManager.success.withValues(alpha: 0.8), // Dark green from theme
          iconColor: ColorManager.white, // White icon
          onTap: () => _showRechargeBottomSheet(context),
        ),
        
        // Bottom Right - Deduct Balance (Error Dark)
        WalletActionButton(
          label: 'خصم رصيد',
          icon: Icons.account_balance_wallet_rounded,
          backgroundColor: ColorManager.error.withValues(alpha: 0.8), // Dark red from theme
          iconColor: ColorManager.white, // White icon
          onTap: () => _showDeductBalanceDialog(context),
        ),
      ],
    );
  }

  Widget _buildTransactionsList(transactions) {
    final theme = Theme.of(context);
    if (transactions.isEmpty) {
      return Container(
        padding: EdgeInsets.all(AppWidth.s32),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(AppRadius.s20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('💳', style: TextStyle(fontSize: 64)),
            SizedBox(height: AppHeight.s16),
            Text(
              'لا توجد معاملات بعد',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: theme.colorScheme.onBackground.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      );
    }

    return Column(
      children: transactions.map<Widget>((transaction) {
        return TransactionItem(transaction: transaction);
      }).toList(),
    );
  }

  void _showAddBalanceDialog(BuildContext context) {
    final theme = Theme.of(context);
    final amountController = TextEditingController();
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        final dialogTheme = Theme.of(context);
        return AlertDialog(
          backgroundColor: dialogTheme.cardTheme.color ?? dialogTheme.colorScheme.surface,
          title: Text(
            'إضافة رصيد',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: dialogTheme.colorScheme.onSurface,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                style: getRegularStyle(
                  fontSize: FontSize.s16,
                  color: dialogTheme.colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  labelText: 'المبلغ',
                  labelStyle: getRegularStyle(
                    fontSize: FontSize.s14,
                    color: dialogTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                  filled: true,
                  fillColor: dialogTheme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary.withValues(alpha: 0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary),
                ),
              ),
            ),
            SizedBox(height: AppHeight.s12),
            TextField(
              controller: noteController,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: theme.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                labelText: 'ملاحظة',
                labelStyle: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
                filled: true,
                fillColor: theme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary.withValues(alpha: 0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.primary),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount != null && amount > 0) {
                context.read<WalletBloc>().add(
                  WalletEvent.addBalance(amount, noteController.text),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('تم إضافة الرصيد بنجاح'),
                    backgroundColor: ColorManager.success,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: dialogTheme.colorScheme.primary,
              foregroundColor: dialogTheme.colorScheme.onPrimary,
            ),
            child: const Text('إضافة'),
          ),
        ],
      );
      },
    );
  }

  void _showRechargeBottomSheet(BuildContext context) {
    final theme = Theme.of(context);
    // Currency conversion: 1 dollar = 3 dinars
    final conversionRate = 3.0;
    
    // 9 purchase options in a grid
    final purchaseOptions = [
      {'usd': 1.0, 'dinar': 3.0, 'label': '\$1'},
      {'usd': 2.0, 'dinar': 6.0, 'label': '\$2'},
      {'usd': 5.0, 'dinar': 15.0, 'label': '\$5'},
      {'usd': 10.0, 'dinar': 30.0, 'label': '\$10'},
      {'usd': 20.0, 'dinar': 60.0, 'label': '\$20'},
      {'usd': 50.0, 'dinar': 150.0, 'label': '\$50'},
      {'usd': 100.0, 'dinar': 300.0, 'label': '\$100'},
      {'usd': 200.0, 'dinar': 600.0, 'label': '\$200'},
      {'usd': 500.0, 'dinar': 1500.0, 'label': '\$500'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(AppWidth.s20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'شحن الرصيد',
                  style: getBoldStyle(
                    fontSize: FontSize.s20,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.close_rounded, color: theme.colorScheme.onSurface),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            SizedBox(height: AppHeight.s8),
            Text(
              '1 دولار = 3 دينار',
              style: getRegularStyle(
                fontSize: FontSize.s14,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            SizedBox(height: AppHeight.s20),
            // Grid of purchase options
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: AppWidth.s12,
                mainAxisSpacing: AppHeight.s12,
                childAspectRatio: 1.2,
              ),
              itemCount: purchaseOptions.length,
              itemBuilder: (context, index) {
                final option = purchaseOptions[index];
                return GestureDetector(
                  onTap: () {
                    context.read<WalletBloc>().add(
                      WalletEvent.addBalance(option['dinar'] as double, 'شحن رصيد'),
                    );
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('تم إضافة ${option['dinar']} دينار بنجاح'),
                        backgroundColor: ColorManager.success,
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorManager.secondaryDark,
                      borderRadius: BorderRadius.circular(AppRadius.s12),
                      border: Border.all(
                        color: ColorManager.primary.withValues(alpha: 0.5),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          option['label'] as String,
                          style: getBoldStyle(
                            fontSize: FontSize.s16,
                            color: ColorManager.primaryLight,
                          ),
                        ),
                        SizedBox(height: AppHeight.s4),
                        Text(
                          '${option['dinar']} دينار',
                          style: getRegularStyle(
                            fontSize: FontSize.s12,
                            color: ColorManager.white.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            SizedBox(height: AppHeight.s20),
          ],
        ),
      ),
    );
  }


  void _showDeductBalanceDialog(BuildContext context) {
    final theme = Theme.of(context);
    final amountController = TextEditingController();
    final noteController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        final dialogTheme = Theme.of(context);
        return AlertDialog(
          backgroundColor: dialogTheme.cardTheme.color ?? dialogTheme.colorScheme.surface,
          title: Text(
            'خصم رصيد',
            style: getBoldStyle(
              fontSize: FontSize.s18,
              color: dialogTheme.colorScheme.onSurface,
            ),
          ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: dialogTheme.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                labelText: 'المبلغ',
                labelStyle: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: dialogTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
                filled: true,
                fillColor: dialogTheme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error.withValues(alpha: 0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error),
                ),
              ),
            ),
            SizedBox(height: AppHeight.s12),
            TextField(
              controller: noteController,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: dialogTheme.colorScheme.onSurface,
              ),
              decoration: InputDecoration(
                labelText: 'ملاحظة',
                labelStyle: getRegularStyle(
                  fontSize: FontSize.s14,
                  color: dialogTheme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
                filled: true,
                fillColor: dialogTheme.colorScheme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error.withValues(alpha: 0.5)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.s8),
                  borderSide: BorderSide(color: ColorManager.error),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'إلغاء',
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: dialogTheme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              final amount = double.tryParse(amountController.text);
              if (amount != null && amount > 0) {
                context.read<WalletBloc>().add(
                  WalletEvent.deductBalance(amount, noteController.text),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text('تم خصم الرصيد بنجاح'),
                    backgroundColor: ColorManager.success,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: dialogTheme.colorScheme.error,
              foregroundColor: dialogTheme.colorScheme.onError,
            ),
            child: const Text('خصم'),
          ),
        ],
      );
      },
    );
  }

}
