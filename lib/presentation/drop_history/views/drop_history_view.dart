import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/drop_history_bloc.dart';
import '../viewModel/drop_history_event.dart';
import '../viewModel/drop_history_state.dart';
import '../widgets/summary_stats_card.dart';
import '../widgets/caravan_card.dart';
import '../widgets/filter_buttons.dart';
import '../../../domain/models/model.dart';

class DropHistoryView extends StatelessWidget {
  const DropHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: theme.iconTheme.color,
            size: AppSize.s24,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'سجل القوافل',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.colorScheme.onSurface,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              Icons.arrow_forward_ios_rounded,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              size: 20,
            ),
            onPressed: () => context.pop(),
          ),
        ],
      ),
      body: BlocBuilder<DropHistoryBloc, DropHistoryState>(
        builder: (context, state) {
          return state.when(
            initial: () {
              context.read<DropHistoryBloc>().add(const DropHistoryEvent.loadDropHistory());
              return Center(
                child: CircularProgressIndicator(
                  color: ColorManager.primary,
                ),
              );
            },
            loading: () => Center(
              child: CircularProgressIndicator(
                color: ColorManager.primary,
              ),
            ),
            loaded: (caravans, expandedCaravans, currentFilter, totalPurchases, totalParticipations, totalCaravans) {
              // Filter caravans based on selected filter
              List<CaravanM> filteredCaravans = caravans;
              if (currentFilter == 'active') {
                filteredCaravans = caravans.where((c) => c.status == 'active').toList();
              } else if (currentFilter == 'finished') {
                filteredCaravans = caravans.where((c) => c.status == 'finished').toList();
              }
              
              return Column(
                children: [
                  // Summary Stats Cards
                  Padding(
                    padding: EdgeInsets.all(AppWidth.s16),
                    child: Row(
                      children: [
                        SummaryStatsCard(
                          label: 'مشتريات',
                          value: totalPurchases,
                          icon: Icons.shopping_bag_rounded,
                          iconColor: ColorManager.primary,
                        ),
                        SizedBox(width: AppWidth.s12),
                        SummaryStatsCard(
                          label: 'مشاركات',
                          value: totalParticipations,
                          icon: Icons.flag_rounded,
                          iconColor: ColorManager.primary,
                        ),
                        SizedBox(width: AppWidth.s12),
                        SummaryStatsCard(
                          label: 'القوافل',
                          value: totalCaravans,
                          icon: Icons.local_shipping_rounded,
                          iconColor: ColorManager.primary,
                        ),
                      ],
                    ),
                  ),
                  
                  // Filter Buttons
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                    child: FilterButtons(
                      selectedFilter: currentFilter,
                      onFilterChanged: (filter) {
                        context.read<DropHistoryBloc>().add(
                              DropHistoryEvent.filterByStatus(filter),
                            );
                      },
                    ),
                  ),
                  
                  SizedBox(height: AppHeight.s16),
                  
                  // Caravans List
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.symmetric(horizontal: AppWidth.s16),
                      itemCount: filteredCaravans.length,
                      itemBuilder: (context, index) {
                        final caravan = filteredCaravans[index];
                        return CaravanCard(
                          caravan: caravan,
                          isExpanded: expandedCaravans[caravan.id] ?? false,
                          onToggleExpand: () {
                            context.read<DropHistoryBloc>().add(
                                  DropHistoryEvent.toggleCaravanExpansion(caravan.id),
                                );
                          },
                        );
                      },
                    ),
                  ),
                ],
              );
            },
            error: (message) => Center(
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
                        color: theme.colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppHeight.s24),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DropHistoryBloc>().add(
                              const DropHistoryEvent.loadDropHistory(),
                            );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: theme.colorScheme.onPrimary,
                      ),
                      child: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}






