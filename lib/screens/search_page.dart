import 'package:flutter/material.dart';
import '../services/objets_data.dart';
import 'detail_page.dart';

class SearchPage extends StatefulWidget {
  final String categorie;

  SearchPage({this.categorie = ''});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String recherche = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Recherche'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Barre de recherche
          TextField(
            onChanged: (value) {
              setState(() {
                recherche = value;
              });
            },
            decoration: InputDecoration(
              hintText: 'Rechercher un objet...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          // Affichage des objets
          for (var objet in objets)
            if (objet.nom.toLowerCase().contains(
                    recherche.toLowerCase()) &&
                (widget.categorie == '' ||
                    objet.categorie == widget.categorie))
              Card(
                color: Colors.white,
                child: ListTile(
                  leading: Icon(
                    Icons.inventory_2,
                    color: Color(0xFF18796E),
                  ),
                  title: Text(objet.nom),
                  subtitle: Text(
                    objet.statut + ' - ' + objet.lieu,
                  ),
                  trailing: Icon(Icons.arrow_forward_ios),

                  // Ouvrir la page de détails
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            DetailPage(objet: objet),
                      ),
                    ).then((value) {
                      // Actualiser la liste
                      setState(() {});
                    });
                  },
                ),
              ),
        ],
      ),
    );
  }
}