import 'package:app_architecture/core/theme/domain/entity/entity.dart';
import 'package:equatable/equatable.dart';

class ThemeState extends Equatable {
  final AppThemeMode? themeMode;
  const ThemeState._({this.themeMode});
  factory ThemeState.initial() => ThemeState._(themeMode: AppThemeMode.system);

  ThemeState copyWith({AppThemeMode? themeMode}) {
    return ThemeState._(themeMode: themeMode ?? this.themeMode);
  }

  @override
  List<Object?> get props => [themeMode];
}
