import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

class AppLocale {
  //langue par defaut
  static const Locale localePardefaut = Locale('fr');

  //Les langues supportées
  static const List<Locale> toutesLesLocales = [
    Locale('fr'),
    Locale('en'),
    Locale('ar'),
  ];

  //les delegates de localisation
  static const List<LocalizationsDelegate<dynamic>> delegates = [
    //AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  //Resolution de la locale par defaut
  static Locale? localeListResolutionCallback(
    List<Locale>? preferredLocales,
    Iterable<Locale> supportedLocales,
  ) {
    if (preferredLocales != null) {
      for (Locale preferredLocale in preferredLocales) {
        for (Locale supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == preferredLocale.languageCode) {
            return supportedLocale;
          }
        }
      }
    }
    return localePardefaut;
  }
}

