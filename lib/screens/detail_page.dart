import 'package:flutter/material.dart';
import '../models/objet.dart';
import '../services/objets_data.dart';

class DetailPage extends StatefulWidget {
  final Objet objet;

  DetailPage({required this.objet});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {

  // Fonction pour modifier un objet
  void modifier() {
    TextEditingController nomController =
        TextEditingController(text: widget.objet.nom);

    TextEditingController descriptionController =
        TextEditingController(text: widget.objet.description);

    TextEditingController lieuController =
        TextEditingController(text: widget.objet.lieu);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Modifier l’annonce'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nomController,
                  decoration: InputDecoration(
                    labelText: 'Nom',
                  ),
                ),
                TextField(
                  controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                  ),
                ),
                TextField(
                  controller: lieuController,
                  decoration: InputDecoration(
                    labelText: 'Lieu',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nomController.text.trim().isNotEmpty &&
                    descriptionController.text.trim().isNotEmpty &&
                    lieuController.text.trim().isNotEmpty) {
                  setState(() {
                    widget.objet.nom = nomController.text;
                    widget.objet.description =
                        descriptionController.text;
                    widget.objet.lieu = lieuController.text;
                  });

                  Navigator.pop(context);
                }
              },
              child: Text('Enregistrer'),
            ),
          ],
        );
      },
    );
  }

  // Fonction pour supprimer un objet
  void supprimer() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Supprimer l’annonce'),
          content: Text(
            'Voulez-vous vraiment supprimer cet objet ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Annuler'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // Supprimer l'objet de la liste
                objets.remove(widget.objet);

                // Fermer la fenêtre de confirmation
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Annonce supprimée'),
                  ),
                );

                // Retour à la page précédente
                Navigator.pop(context);
              },
              child: Text('Supprimer'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Détails de l’objet'),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          Center(
            child: Icon(
              Icons.inventory_2,
              size: 100,
              color: Color(0xFF18796E),
            ),
          ),

          SizedBox(height: 20),

          Text(
            widget.objet.nom,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          Text('Statut : ${widget.objet.statut}'),
          SizedBox(height: 10),

          Text('Catégorie : ${widget.objet.categorie}'),
          SizedBox(height: 10),

          Text('Lieu : ${widget.objet.lieu}'),
          SizedBox(height: 10),

          Text('Date : ${widget.objet.date}'),
          SizedBox(height: 20),

          Text(
            'Description',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),

          Text(widget.objet.description),

          SizedBox(height: 25),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF18796E),
              foregroundColor: Colors.white,
            ),
            onPressed: modifier,
            child: Text('Modifier'),
          ),

          SizedBox(height: 10),

          // Bouton de suppression
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: supprimer,
            child: Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}