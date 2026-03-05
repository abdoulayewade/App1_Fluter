import 'package:flutter/material.dart';

class PageErreur extends StatefulWidget {
  const PageErreur({super.key , required this.message});
  final String message;

  @override
  State<PageErreur> createState() => _PageErreurState();
}

class _PageErreurState extends State<PageErreur> {
  @override
  @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text("Erreur")),
    body: Center(
      child: Container(
        padding: const EdgeInsets.all(20),
        margin: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.red, width: 2),
        ),
        
        child: Text(
          widget.message,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 30,
            color: Colors.red,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );
}
    
  }
