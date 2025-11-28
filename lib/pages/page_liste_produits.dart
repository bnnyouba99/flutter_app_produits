import 'package:flutter/material.dart';
import '../models/produit.dart';
import 'page_details_produit.dart';
class ListeProduits extends StatelessWidget {
  ListeProduits({super.key});
  final List<Produit> produits = [
    Produit(
      nom: "Ordinateur portable",
      description: "Bon pour les études et le travail.",
      prix: 1100.0,
    ),
     Produit(
      nom: "Téléphone",
      description: "Smartphone simple avec bonne caméra.",
      prix: 850.0,
    ),
    Produit(
      nom: "Casque",
      description: "Casque sans fil confortable.",
      prix: 140.0,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Mes produits")),
      body: ListView.builder(
        itemCount: produits.length,
        itemBuilder: (context, index) {
          final produit = produits[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(produit.nom, style: TextStyle(fontSize: 18)),
              subtitle: Text("${produit.prix} \$"),
              trailing: ElevatedButton(
                child: Text("Voir"),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DetailsProduit(produit: produit),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}