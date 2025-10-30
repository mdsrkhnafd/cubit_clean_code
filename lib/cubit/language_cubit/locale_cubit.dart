import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../services/app_storage/app_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  static const _localeKey = 'locale_code';

  LocaleCubit() : super(const Locale('en')) {
    _loadLocale();
  }

  Future<void> _loadLocale() async {
    final code = await AppStorage.getItem(_localeKey);
    if (code != null && code.isNotEmpty) {
      emit(Locale(code));
    }
  }

  void toggleLocale(BuildContext context) async {
    final newLocale = state.languageCode == 'en'
        ? const Locale('ur')
        : const Locale('en');

    context.setLocale(newLocale);
    emit(newLocale);
    await AppStorage.setItem(_localeKey, newLocale.languageCode);
  }
}
