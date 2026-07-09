// lib/core/locale_controller.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleController extends ValueNotifier<Locale> {
  LocaleController() : super(const Locale('es'));

  static const _prefKey = 'idioma_app';

  Future<void> cargarGuardado() async {
    final prefs = await SharedPreferences.getInstance();
    final codigo = prefs.getString(_prefKey);
    if (codigo != null) {
      value = Locale(codigo);
    }
  }

  Future<void> cambiarIdioma(Locale nuevoLocale) async {
    value = nuevoLocale;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, nuevoLocale.languageCode);
  }
}

final localeController = LocaleController();
