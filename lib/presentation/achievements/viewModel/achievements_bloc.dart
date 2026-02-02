import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repository/repository.dart';
import '../../../domain/models/model.dart';
import 'achievements_event.dart';
import 'achievements_state.dart';

class AchievementsBloc extends Bloc<AchievementsEvent, AchievementsState> {
  final Repository _repository;

  AchievementsBloc(this._repository) : super(const AchievementsState.initial()) {
    on<LoadAchievements>(_onLoadAchievements);
    on<SetTab>(_onSetTab);
  }

  Future<void> _onLoadAchievements(LoadAchievements event, Emitter<AchievementsState> emit) async {
    emit(const AchievementsState.loading());

    try {
      // Generate mock achievements and challenges
      final completedAchievements = _generateCompletedAchievements();
      final upcomingChallenges = _generateUpcomingChallenges();
      final totalAchievements = 50;
      final completedCount = completedAchievements.length;

      emit(AchievementsState.loaded(
        completedAchievements: completedAchievements,
        upcomingChallenges: upcomingChallenges,
        totalAchievements: totalAchievements,
        completedCount: completedCount,
        showCompleted: state.maybeWhen(
          loaded: (_, __, ___, ____, showCompleted) => showCompleted,
          orElse: () => true,
        ),
      ));
    } catch (e) {
      emit(AchievementsState.error(e.toString()));
    }
  }

  Future<void> _onSetTab(SetTab event, Emitter<AchievementsState> emit) async {
    state.maybeWhen(
      loaded: (completed, challenges, total, count, _) {
        emit(AchievementsState.loaded(
          completedAchievements: completed,
          upcomingChallenges: challenges,
          totalAchievements: total,
          completedCount: count,
          showCompleted: event.showCompleted,
        ));
      },
      orElse: () {},
    );
  }

  List<AchievementM> _generateCompletedAchievements() {
    return [
      AchievementM(
        id: '1',
        title: 'مسافر الصحراء',
        description: 'أكملت ٥ رحلات بنجاح عبر الكثبان الرملية الكبرى.',
        icon: '⛰️',
        pointsReward: 500,
        completedDate: DateTime(2024, 1, 15),
        isNew: true,
      ),
      AchievementM(
        id: '2',
        title: 'صائد الكنوز',
        description: 'جمعت أكثر من ۱۰۰۰ نقطة في مسابقة الكنوز.',
        icon: '💎',
        pointsReward: 1000,
        completedDate: DateTime(2024, 1, 10),
        isNew: true,
      ),
      AchievementM(
        id: '3',
        title: 'بطل القافلة',
        description: 'فزت في 3 قوافل متتالية.',
        icon: '🏆',
        pointsReward: 750,
        completedDate: DateTime(2024, 1, 5),
        isNew: true,
      ),
    ];
  }

  List<ChallengeM> _generateUpcomingChallenges() {
    return [
      ChallengeM(
        id: '1',
        title: 'قائد القافلة',
        description: 'ادع 3 أصدقاء للانضمام إلى القافلة.',
        icon: '👥',
        currentProgress: 1,
        targetProgress: 3,
        pointsReward: 300,
        rewardLocked: true,
      ),
      ChallengeM(
        id: '2',
        title: 'نجم الشمال',
        description: 'سجل الدخول لمدة 7 أيام متتالية.',
        icon: '⭐',
        currentProgress: 5,
        targetProgress: 7,
        pointsReward: 500,
        rewardLocked: true,
      ),
      ChallengeM(
        id: '3',
        title: 'جامع الكنوز',
        description: 'اجمع 5000 نقطة في أسبوع واحد.',
        icon: '💎',
        currentProgress: 2500,
        targetProgress: 5000,
        pointsReward: 1000,
        rewardLocked: true,
      ),
    ];
  }
}







