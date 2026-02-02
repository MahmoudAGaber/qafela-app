import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/font_manager.dart';
import '../viewModel/activities_bloc.dart';
import '../viewModel/activities_event.dart';
import '../viewModel/activities_state.dart';
import '../widgets/activity_item.dart';
import '../widgets/filter_chips.dart';
import '../../../domain/models/model.dart';

class ActivitiesView extends StatelessWidget {
  const ActivitiesView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: ColorManager.secondaryDark,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {
              context.read<ActivitiesBloc>().add(const ActivitiesEvent.refreshActivities());
            },
            icon: Icon(
              Icons.refresh_rounded,
              color: ColorManager.primary,
              size: 20,
            ),
            padding: EdgeInsets.zero,
          ),
        ),
        centerTitle: true,
        title: Text(
          'النشاطات',
          style: getBoldStyle(
            fontSize: FontSize.s24,
            color: theme.colorScheme.onSurface,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () => context.pop(),
              icon: Icon(
                Icons.arrow_forward_ios_rounded,
                color: theme.colorScheme.onSurface,
                size: 20,
              ),
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
      body: BlocBuilder<ActivitiesBloc, ActivitiesState>(
        builder: (context, state) {
          return state.when(
            initial: () {
              context.read<ActivitiesBloc>().add(const ActivitiesEvent.loadActivities());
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
            loaded: (activities, currentFilter) {
              // Group activities by date
              final groupedActivities = _groupActivitiesByDate(activities, currentFilter);
              
              return Column(
                children: [
                  // Filter Chips
                  SizedBox(height: AppHeight.s16),
                  FilterChips(
                    selectedFilter: currentFilter,
                    onFilterChanged: (filter) {
                      context.read<ActivitiesBloc>().add(
                            ActivitiesEvent.filterByType(filter),
                          );
                    },
                  ),
                  
                  // Activities List
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.all(AppWidth.s16),
                      itemCount: groupedActivities.length,
                      itemBuilder: (context, index) {
                        final group = groupedActivities[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Date header
                            Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: AppHeight.s16,
                                horizontal: AppWidth.s8,
                              ),
                              child: Text(
                                group['date']!,
                                style: getBoldStyle(
                                  fontSize: FontSize.s18,
                                  color: theme.colorScheme.onSurface,
                                ),
                              ),
                            ),
                            // Activities for this date
                            ...(group['activities'] as List<ActivityM>)
                                .map((activity) => ActivityItem(activity: activity))
                                .toList(),
                          ],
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
                        context.read<ActivitiesBloc>().add(
                              const ActivitiesEvent.loadActivities(),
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

  List<Map<String, dynamic>> _groupActivitiesByDate(
    List<ActivityM> activities,
    String filter,
  ) {
    // Filter activities based on selected filter
    List<ActivityM> filteredActivities = activities;
    if (filter == 'points') {
      filteredActivities = activities
          .where((a) => a.type == 'purchase' || a.type == 'reward')
          .toList();
    } else if (filter == 'caravan') {
      filteredActivities =
          activities.where((a) => a.type == 'caravan').toList();
    } else if (filter == 'store') {
      filteredActivities =
          activities.where((a) => a.type == 'purchase' || a.type == 'item').toList();
    } else if (filter == 'barter') {
      filteredActivities = activities.where((a) => a.type == 'barter').toList();
    }

    // Group by date
    final Map<String, List<ActivityM>> grouped = {};
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    for (final activity in filteredActivities) {
      final activityDate =
          DateTime(activity.timestamp.year, activity.timestamp.month, activity.timestamp.day);
      String dateKey;

      if (activityDate == today) {
        dateKey = 'اليوم';
      } else if (activityDate == yesterday) {
        dateKey = 'أمس';
      } else {
        dateKey =
            '${activityDate.day}/${activityDate.month}/${activityDate.year}';
      }

      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(activity);
    }

    // Convert to list and sort by date (most recent first)
    final List<Map<String, dynamic>> result = [];
    grouped.forEach((date, activities) {
      // Sort activities within each date group by timestamp (most recent first)
      activities.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      result.add({'date': date, 'activities': activities});
    });

    // Sort date groups
    result.sort((a, b) {
      final dateA = a['date'] as String;
      final dateB = b['date'] as String;
      if (dateA == 'اليوم') return -1;
      if (dateB == 'اليوم') return 1;
      if (dateA == 'أمس') return -1;
      if (dateB == 'أمس') return 1;
      return 0; // Keep other dates as-is
    });

    return result;
  }
}





