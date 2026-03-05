import 'package:app3_dbe6_isep/config/routeur.dart';
import 'package:app3_dbe6_isep/core/constant/app_constants.dart';
import 'package:app3_dbe6_isep/core/theme/theme_perso.dart';
import 'package:app3_dbe6_isep/core/localization/app_locale.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MonApplication());
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //titre application
      title: AppConstants.titreApplication,

      //supprimer le debug banner
      debugShowCheckedModeBanner: false,

      //les routes de l'application
      //routes: Routeur.toutesLesRoutes,
      onGenerateRoute: Routeur.genererLesRoutesDynamiquement,
      initialRoute: Routeur.routeAcceuil,
      onUnknownRoute: Routeur.routePardefaut,

      //theme de l'application
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      themeMode: ThemeMode.system,

      // Localisation de l'application
      locale: AppLocale.localePardefaut,
      supportedLocales: AppLocale.toutesLesLocales,
      localizationsDelegates: AppLocale.delegates,
      localeListResolutionCallback: AppLocale.localeListResolutionCallback,
    );
  }
}

