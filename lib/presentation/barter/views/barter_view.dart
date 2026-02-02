import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/barter_bloc.dart';
import '../viewModel/barter_event.dart';
import '../viewModel/barter_state.dart';
import '../widgets/exchange_center_section.dart';
import '../widgets/inventory_grid_section.dart';
import '../widgets/activity_log_section.dart';
import '../widgets/recipes_section.dart';

class BarterView extends StatelessWidget {
  const BarterView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
        ),
        title: Text(
          'مركز المقايضات',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        centerTitle: false,
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<BarterBloc, BarterState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => _buildLoadingState(),
              loaded: (inventory, history, selectedItem1Id, selectedItem2Id, resultItem, filter) => _buildLoadedContent(
                context,
                inventory,
                history,
                selectedItem1Id,
                selectedItem2Id,
                resultItem,
                filter,
              ),
              error: (message) => _buildErrorState(context, message),
            );
          },
        ),
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: CircularProgressIndicator(
        color: ColorManager.primary,
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppWidth.s24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: AppSize.s64,
              color: ColorManager.error,
            ),
            SizedBox(height: AppHeight.s16),
            Text(
              message,
              style: getRegularStyle(
                fontSize: FontSize.s16,
                color: ColorManager.white,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppHeight.s24),
            ElevatedButton(
              onPressed: () {
                context.read<BarterBloc>().add(const BarterEvent.refreshBarter());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorManager.primary,
                foregroundColor: ColorManager.white,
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
    List<BarterItemM> inventory,
    List<BarterHistoryM> history,
    String? selectedItem1Id,
    String? selectedItem2Id,
    BarterItemM? resultItem,
    String filter,
  ) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.all(AppWidth.s16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Exchange Center Section
          ExchangeCenterSection(
            inventory: inventory,
            selectedItem1Id: selectedItem1Id,
            selectedItem2Id: selectedItem2Id,
            resultItem: resultItem,
          ),
          
          SizedBox(height: AppHeight.s32),
          
          // Inventory Grid Section
          InventoryGridSection(inventory: inventory),
          
          SizedBox(height: AppHeight.s32),
          
          // Activity Log Section
          ActivityLogSection(
            history: history,
            filter: filter,
            maxItems: 2,
            onViewAll: () => _showAllTransactionsSheet(context, history, filter),
          ),
          
          SizedBox(height: AppHeight.s32),
          
          // Recipes Section
          RecipesSection(
            inventory: inventory,
            maxItems: 10,
            onViewAll: () => _showAllRecipesSheet(context, inventory),
          ),
          
          SizedBox(height: AppHeight.s32),
        ],
      ),
    );
  }

  void _showAllTransactionsSheet(
    BuildContext context,
    List<BarterHistoryM> history,
    String filter,
  ) {
    final bloc = context.read<BarterBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.secondaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
      ),
      builder: (modalContext) {
        return BlocProvider.value(
          value: bloc,
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.75,
            minChildSize: 0.5,
            maxChildSize: 0.95,
          builder: (context, scrollController) {
              return SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.all(AppWidth.s16),
                child: BlocBuilder<BarterBloc, BarterState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loaded: (sheetInventory, sheetHistory, _, __, ___, sheetFilter) =>
                          ActivityLogSection(
                            history: sheetHistory,
                            filter: sheetFilter,
                            maxItems: null,
                            showHeader: false,
                          ),
                      orElse: () => ActivityLogSection(
                        history: history,
                        filter: filter,
                        maxItems: null,
                        showHeader: false,
                      ),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _showAllRecipesSheet(
    BuildContext context,
    List<BarterItemM> inventory,
  ) {
    final bloc = context.read<BarterBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: ColorManager.secondaryDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.s20)),
      ),
      builder: (modalContext) {
        return BlocProvider.value(
          value: bloc,
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.75,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return SingleChildScrollView(
                controller: scrollController,
                padding: EdgeInsets.all(AppWidth.s16),
                child: RecipesSection(
                  inventory: inventory,
                  maxItems: null,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
