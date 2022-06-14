part of 'theme_cubit.dart';

class ThemeState {
  bool isDarkThemeOn;
  ThemeData? theme;
  ThemeState({required this.isDarkThemeOn}) {
    if (isDarkThemeOn) {
      theme = meroThemeData[AppTheme.darkAppTheme];
    } else {
      theme = meroThemeData[AppTheme.lightAppTheme];
    }
  }
  ThemeState copyWith({bool? changeState}) {
    return ThemeState(isDarkThemeOn: changeState ?? isDarkThemeOn);
  }
}
