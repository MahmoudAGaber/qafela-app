import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/models/model.dart';
import '../../../domain/usecases/get_drop_history_usecase.dart';
import '../../../domain/usecases/get_drop_purchases_usecase.dart';
import '../../../domain/usecases/get_barter_history_usecase.dart';
import '../../../domain/usecases/BaseUsecase.dart';
import 'activities_event.dart';
import 'activities_state.dart';
import 'package:dartz/dartz.dart';
import '../../../domain/usecases/BaseUsecase.dart';

class ActivitiesBloc extends Bloc<ActivitiesEvent, ActivitiesState> {
  final GetDropHistoryUseCase _getDropHistoryUseCase;
  final GetDropPurchasesUseCase _getDropPurchasesUseCase;
  final GetBarterHistoryUseCase _getBarterHistoryUseCase;

  ActivitiesBloc(
    this._getDropHistoryUseCase,
    this._getDropPurchasesUseCase,
    this._getBarterHistoryUseCase,
  ) : super(const ActivitiesState.initial()) {
    on<LoadActivities>(_onLoadActivities);
    on<RefreshActivities>(_onRefreshActivities);
    on<FilterByType>(_onFilterByType);
  }

  Future<void> _onLoadActivities(
    LoadActivities event,
    Emitter<ActivitiesState> emit,
  ) async {
    emit(const ActivitiesState.loading());

    try {
      final dropHistoryResult = await _getDropHistoryUseCase.execute(const NoParams());
      final barterHistoryResult = await _getBarterHistoryUseCase.execute(const NoParams());

      final dropActivities = await dropHistoryResult.fold(
        (_) async => <ActivityM>[],
        (entries) async {
          final items = <ActivityM>[];
          for (final entry in entries.where((e) => e.participated)) {
            final purchasesResult = await _getDropPurchasesUseCase.execute(
              GetDropPurchasesParams(dropId: entry.id),
            );
            purchasesResult.fold(
              (_) {},
              (purchases) {
                for (final purchase in purchases) {
                  final title = purchase.item?.title ?? 'عنصر';
                  final subtitle =
                      'القافلة: ${entry.name} • الكمية: ${purchase.qty} • السعر: ${purchase.costDinar} دينار';
                  final points = purchase.pointsGained;
                  items.add(ActivityM(
                    id: purchase.id,
                    type: 'caravan',
                    title: title,
                    subtitle: subtitle,
                    timestamp: purchase.createdAt,
                    pointsChange: points > 0 ? '+$points' : null,
                    icon: 'explore',
                    color: 'primary',
                    imageUrl: purchase.item?.imageUrl,
                  ));
                }
              },
            );
          }
          return items;
        },
      );

      final barterActivities = barterHistoryResult.fold(
        (_) => <ActivityM>[],
        (entries) => entries.map((entry) {
          final input1 = entry.inputs.isNotEmpty ? entry.inputs[0].name : 'عنصر';
          final input2 = entry.inputs.length > 1 ? entry.inputs[1].name : 'عنصر';
          final resultIcon = entry.result.icon ?? entry.result.key;
          final resultImage = resultIcon.isNotEmpty
              ? _buildBarterResultImage(resultIcon, entry.result.rarity)
              : null;
          return ActivityM(
            id: entry.id,
            type: 'barter',
            title: entry.result.name,
            subtitle: '$input1 + $input2',
            timestamp: entry.createdAt,
            pointsChange: entry.used ? '+${entry.result.points}' : null,
            icon: 'handshake',
            color: 'brown',
            imageUrl: resultImage,
          );
        }).toList(),
      );

      final activities = [...dropActivities, ...barterActivities]
        ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

      emit(ActivitiesState.loaded(
        activities: activities,
        currentFilter: 'all',
      ));
    } catch (e) {
      emit(ActivitiesState.error(e.toString()));
    }
  }

  Future<void> _onRefreshActivities(
    RefreshActivities event,
    Emitter<ActivitiesState> emit,
  ) async {
    // Reload activities
    add(const ActivitiesEvent.loadActivities());
  }

  void _onFilterByType(
    FilterByType event,
    Emitter<ActivitiesState> emit,
  ) {
    state.maybeWhen(
      loaded: (activities, currentFilter) {
        emit(ActivitiesState.loaded(
          activities: activities,
          currentFilter: event.filterType,
        ));
      },
      orElse: () {},
    );
  }

  List<ActivityM> _generateSampleActivities() {
    final now = DateTime.now();
    return [
      // Today's activities
      ActivityM(
        id: '1',
        type: 'purchase',
        title: 'اشترى 200 نقطة',
        subtitle: 'تمت عملية الشراء بنجاح عبر Apple Pay',
        timestamp: now.subtract(const Duration(minutes: 10)),
        pointsChange: '+200',
        icon: 'shopping_bag',
        color: 'primary',
      ),
      ActivityM(
        id: '2',
        type: 'caravan',
        title: 'انضم إلى القافلة اليومية',
        subtitle: 'رحلة الصحراء الكبرى - المستوى 3',
        timestamp: DateTime(now.year, now.month, now.day, 9, 0),
        pointsChange: '-50',
        icon: 'explore',
        color: 'white',
      ),
      // Yesterday's activities
      ActivityM(
        id: '3',
        type: 'trade',
        title: 'أكمل مقايضة ناجحة',
        subtitle: 'تبادل عناصر مع المستخدم @99_ahmed',
        timestamp: DateTime(now.year, now.month, now.day - 1, 20, 30),
        pointsChange: '--',
        icon: 'handshake',
        color: 'brown',
      ),
      ActivityM(
        id: '4',
        type: 'reward',
        title: 'مكافأة الدخول اليومي',
        subtitle: 'اليوم الثالث على التوالي',
        timestamp: DateTime(now.year, now.month, now.day - 1, 16, 0),
        pointsChange: '+10',
        icon: 'calendar',
        color: 'primary',
      ),
      ActivityM(
        id: '5',
        type: 'item',
        title: 'حصلت على عنصر نادر',
        subtitle: 'صندوق الكنوز الصحراوية',
        timestamp: DateTime(now.year, now.month, now.day - 1, 14, 15),
        pointsChange: null,
        icon: 'treasure',
        color: 'purple',
      ),
    ];
  }

  String _buildBarterResultImage(String icon, String? rarity) {
    final encoded = Uri.encodeComponent(icon);
    if (rarity == 'barter') {
      return '/assets/barter/$encoded.png';
    }
    return '/assets/barter%20result/$encoded.png';
  }
}

