import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_event.freezed.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.loadData() = LoadData;
  const factory HomeEvent.refreshData() = RefreshData;
  const factory HomeEvent.loadMoreLeaderboard() = LoadMoreLeaderboard;
  const factory HomeEvent.participateInDrop(String itemId) = ParticipateInDrop;
  const factory HomeEvent.updateUserStats() = UpdateUserStats;
}
