import 'package:flutter/material.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key, required this.userData});

  // parametre contenant les donnees de l'utilisateur
  final Map<String, dynamic> userData;

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil de ${widget.userData['fullName']}"),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),

            ///  HERO AJOUTÉ ICI
            Hero(
              tag: "${widget.userData['id']}",
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  "https://i.pravatar.cc/150?img=${widget.userData['id']}",
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              widget.userData['fullName'],
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              widget.userData['email'],
              style: const TextStyle(
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}