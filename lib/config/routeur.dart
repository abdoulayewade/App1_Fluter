import 'package:app3_dbe6_isep/view/page_acceuil.dart';
import 'package:app3_dbe6_isep/view/page_boutique.dart';
import 'package:app3_dbe6_isep/view/page_compteur.dart';
import 'package:app3_dbe6_isep/view/page_erreur.dart';
import 'package:app3_dbe6_isep/view/page_profil.dart';
import 'package:flutter/material.dart';

abstract class Routeur {
  // definir les routes de l'application
  static const String routeAcceuil = '/page-acceuil';
  static const String pageCompteur = '/page-compteur';
  static const String pageBoutique = '/page-boutique';
  static const String pageProfil = '/page-profil';

 
  // //definir la map des routes static 
  // static final Map<String, WidgetBuilder> toutesLesRoutes = {
  //   routeAcceuil: (context) => PageAcceuil(),
  //   pageCompteur: (context) => PageCompteur(),
  //   pageBoutique: (context) => PageBoutique(),
  //   pageProfil: (context) => PageProfil(),
  // };

// Generer dynamiquement les routes pour utiliser les paramétres

static Route<dynamic> genererLesRoutesDynamiquement(RouteSettings settings){
  switch(settings.name){
    case routeAcceuil:
    return MaterialPageRoute(builder: (context)=> PageAcceuil());
       case pageCompteur:
    return MaterialPageRoute(builder: (context)=> PageCompteur());
       case pageBoutique:
    return MaterialPageRoute(builder: (context)=> PageBoutique());
       case pageProfil:
    return MaterialPageRoute(
      builder: (context) {
      if(settings.arguments is Map<String , dynamic>){
        final donnesRecu = settings.arguments as Map<String, dynamic>;
        return PageProfil(userData: donnesRecu);
      }else{
        //si les arguments ne sont pas du bon type , retourner une page d'erreur ou la page 
        return PageErreur(message:'donnees utilisateur manquantes ou invalides');
      }
    }
    );
    default:
    return MaterialPageRoute(
      builder: (context) => PageAcceuil(),
    );
  }
}
  //Route par defaut
  static Route<dynamic> routePardefaut(RouteSettings settings){
    return MaterialPageRoute(builder: (context)=> PageAcceuil());
  }
}
