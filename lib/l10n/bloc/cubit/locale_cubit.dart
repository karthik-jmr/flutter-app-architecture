import 'dart:ui';

import 'package:app_architecture/l10n/domain/locale_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocaleCubit extends Cubit<Locale> {
  final LocaleRepository _localeRepository;
  LocaleCubit(this._localeRepository) : super(Locale('en'));
  Future<void> loadLocale() async {
    final saved = await _localeRepository.getSavedLocale();
    emit(saved);
  }

  Future<void> changeLocale(Locale locale) async {
    await _localeRepository.saveLocale(locale);
    emit(locale);
  }
}
