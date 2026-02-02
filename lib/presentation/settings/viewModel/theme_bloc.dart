import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/app_prefs.dart';
import 'theme_event.dart';
import 'theme_state.dart';

/// ThemeBloc manages the theme state (light/dark) for the entire app
/// It persists the theme preference and notifies all listeners when theme changes
class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final AppPrefs _appPrefs;

  /// Initialize ThemeBloc with the saved theme preference or default to dark
  ThemeBloc(this._appPrefs) : super(const ThemeState(isDark: true)) {
    on<LoadTheme>(_onLoadTheme);
    on<ToggleTheme>(_onToggleTheme);
    on<SetTheme>(_onSetTheme);
    
    // Automatically load theme preference on initialization
    add(const LoadTheme());
  }

  /// Load theme preference from storage
  Future<void> _onLoadTheme(LoadTheme event, Emitter<ThemeState> emit) async {
    try {
      final theme = _appPrefs.getTheme();
      final isDark = theme == 'dark';
      emit(ThemeState(isDark: isDark));
    } catch (e) {
      // If there's an error loading, default to dark theme
      emit(const ThemeState(isDark: true));
    }
  }

  Future<void> _onToggleTheme(ToggleTheme event, Emitter<ThemeState> emit) async {
    final newIsDark = !state.isDark;
    await _appPrefs.setTheme(newIsDark ? 'dark' : 'light');
    emit(ThemeState(isDark: newIsDark));
  }

  Future<void> _onSetTheme(SetTheme event, Emitter<ThemeState> emit) async {
    await _appPrefs.setTheme(event.isDark ? 'dark' : 'light');
    emit(ThemeState(isDark: event.isDark));
  }
}

