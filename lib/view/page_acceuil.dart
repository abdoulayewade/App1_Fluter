import 'package:app3_dbe6_isep/config/routeur.dart';
import 'package:app3_dbe6_isep/core/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class PageAcceuil extends StatefulWidget {
  const PageAcceuil({super.key});

  @override
  State<PageAcceuil> createState() => _PageAcceuilState();
}

class _PageAcceuilState extends State<PageAcceuil> {
  final List<Map<String, dynamic>> _utilisateur = [];
  String? erreur;
  bool estEnChargement = false;
  bool estEnCoursDeSuppression = false;

  @override
  void initState() {
    super.initState();
    _chargerUtilisateur();
  }

  Future<void> _chargerUtilisateur() async {
    setState(() {
      estEnChargement = true;
      erreur = null;
    });

    try {
      final resultatRecu = await ApiService.fetchAllUsers();

      setState(() {
        _utilisateur.clear();
        _utilisateur.addAll(resultatRecu);
        estEnChargement = false;
      });
    } catch (e) {
      setState(() {
        erreur = 'Erreur lors du chargement des utilisateurs';
        estEnChargement = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Accueil")),
      body: estEnChargement
          ? const Center(child: CircularProgressIndicator())
          : erreur != null
              ? Center(
                  child: Text(
                    erreur!,
                    style: const TextStyle(color: Colors.red, fontSize: 18),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: _chargerUtilisateur,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: _utilisateur.length,
                    itemBuilder: (context, index) {
                      final utilisateur = _utilisateur[index];

                      return Card(
                        child: Slidable(
                          key: ValueKey("${utilisateur['id']}"),
                          endActionPane: ActionPane(
                            motion: const ScrollMotion(),
                            dismissible:
                                DismissiblePane(onDismissed: () {}),

                            children: [
                              SlidableAction(
                                onPressed: (context) {
                                  showDialog(
                                    context: context,
                                    builder: (context) => AlertDialog(
                                      title: const Text("Suppression"),
                                      content: Text(
                                          "Voulez-vous vraiment supprimer ${utilisateur['fullName']} ?"),
                                      actions: [
                                        ElevatedButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: const Text("Annuler"),
                                        ),
                                        ElevatedButton(
                                          onPressed: () async {
                                            final id = utilisateur['id'];
                                            try {
                                              final resultat =
                                                  await ApiService
                                                      .deleteUserData("$id");
                                              if (resultat == 1) {
                                                _chargerUtilisateur();
                                              }
                                            } catch (e) {
                                              erreur = e.toString();
                                            } finally {
                                              if (context.mounted) {
                                                Navigator.pop(context);
                                              }
                                            }
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFFFE4A49),
                                            foregroundColor: Colors.white,
                                          ),
                                          child: estEnCoursDeSuppression
                                              ? const CircularProgressIndicator()
                                              : const Text("Confirmer"),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                backgroundColor: const Color(0xFFFE4A49),
                                foregroundColor: Colors.white,
                                icon: Icons.delete,
                                label: 'Supprimer',
                              ),
                              SlidableAction(
                                onPressed: (context) {
                                  //les actions de modifications
                                  print("Modifier");
                                  showBottomSheet(context: context, builder: (context) => Container(
                                    width: double.infinity,
                                    margin: EdgeInsets.all(10),
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 10,
                                          width: 40,
                                        ),
                                        SizedBox(height: 60),
                                      ],
                                    ),
                                  )
                                  );
                                },
                                backgroundColor: const Color(0xFF21B7CA),
                                foregroundColor: Colors.white,
                                icon: Icons.edit_square,
                                label: 'Modifier',
                              ),
                            ],
                          ),
                          child: ListTile(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routeur.pageProfil,
                                arguments: utilisateur,
                              );
                            },
                            leading: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: Colors.red, width: 4),
                              ),
                              child: Hero(
                                tag: "${utilisateur['id']}",
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(
                                    "https://i.pravatar.cc/150?img=${utilisateur['id']}",
                                  ),
                                ),
                              ),
                            ),
                            title: Text("${utilisateur['fullName']}"),
                            subtitle:
                                Text("${utilisateur['email']}"),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}