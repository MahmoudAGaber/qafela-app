import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../resources/color_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/style_manager.dart';
import '../../resources/values_manager.dart';
import '../viewModel/barter_bloc.dart';
import '../viewModel/barter_event.dart';
import '../viewModel/barter_state.dart';
import '../widgets/activity_log_section.dart';

class BarterTransactionsView extends StatelessWidget {
  const BarterTransactionsView({super.key});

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
          'سجل العمليات',
          style: getBoldStyle(
            fontSize: FontSize.s22,
            color: theme.appBarTheme.titleTextStyle?.color ?? theme.iconTheme.color ?? Colors.white,
          ),
        ),
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
      ),
      body: SafeArea(
        child: BlocBuilder<BarterBloc, BarterState>(
          builder: (context, state) {
            return state.when(
              initial: () => const SizedBox.shrink(),
              loading: () => Center(
                child: CircularProgressIndicator(color: ColorManager.primary),
              ),
              loaded: (inventory, history, selectedItem1Id, selectedItem2Id, resultItem, filter) =>
                  SingleChildScrollView(
                padding: EdgeInsets.all(AppWidth.s16),
                child: ActivityLogSection(
                  history: history,
                  filter: filter,
                  maxItems: null,
                ),
              ),
              error: (message) => Center(
                child: Padding(
                  padding: EdgeInsets.all(AppWidth.s24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: AppSize.s64, color: ColorManager.error),
                      SizedBox(height: AppHeight.s16),
                      Text(
                        message,
                        style: getRegularStyle(fontSize: FontSize.s16, color: ColorManager.white),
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
              ),
            );
          },
        ),
      ),
    );
  }
}
