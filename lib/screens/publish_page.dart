import 'package:flutter/material.dart';
import '../models/objet.dart';
import '../services/objets_data.dart';

class PublishPage extends StatefulWidget {
  @override
  State<PublishPage> createState() => _PublishPageState();
}

class _PublishPageState extends State<PublishPage> {
  String categorie = 'Électronique';
  String statut = 'Perdu';

  TextEditingController nomController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController lieuController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  // Fonction pour publier un objet
  void publier() {
    if (nomController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty ||
        lieuController.text.trim().isEmpty ||
        dateController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Veuillez remplir tous les champs'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      // Création du nouvel objet
      Objet nouvelObjet = Objet(
        nomController.text,
        descriptionController.text,
        categorie,
        lieuController.text,
        dateController.text,
        statut,
      );

      // Ajouter l'objet dans la liste
      objets.add(nouvelObjet);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Annonce publiée avec succès'),
          backgroundColor: Colors.green,
        ),
      );

      // Retour à la page précédente
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    nomController.dispose();
    descriptionController.dispose();
    lieuController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Publier une annonce'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          TextField(
            controller: nomController,
            decoration: InputDecoration(
              labelText: 'Nom de l’objet',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            controller: descriptionController,
            decoration: InputDecoration(
              labelText: 'Description',
              border: OutlineInputBorder(),
            ),
            maxLines: 3,
          ),

          SizedBox(height: 15),

          DropdownButtonFormField<String>(
            value: categorie,
            decoration: InputDecoration(
              labelText: 'Catégorie',
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(
                value: 'Électronique',
                child: Text('Électronique'),
              ),
              DropdownMenuItem(
                value: 'Clés',
                child: Text('Clés'),
              ),
              DropdownMenuItem(
                value: 'Sacs',
                child: Text('Sacs'),
              ),
              DropdownMenuItem(
                value: 'Documents',
                child: Text('Documents'),
              ),
              DropdownMenuItem(
                value: 'Autres',
                child: Text('Autres'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                categorie = value!;
              });
            },
          ),

          SizedBox(height: 15),

          DropdownButtonFormField<String>(
            value: statut,
            decoration: InputDecoration(
              labelText: 'Statut',
              border: OutlineInputBorder(),
            ),
            items: [
              DropdownMenuItem(
                value: 'Perdu',
                child: Text('Perdu'),
              ),
              DropdownMenuItem(
                value: 'Retrouvé',
                child: Text('Retrouvé'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                statut = value!;
              });
            },
          ),

          SizedBox(height: 15),

          TextField(
            controller: lieuController,
            decoration: InputDecoration(
              labelText: 'Lieu',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          TextField(
            controller: dateController,
            decoration: InputDecoration(
              labelText: 'Date',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF18796E),
              foregroundColor: Colors.white,
            ),
            onPressed: publier,
            child: Text('Publier'),
          ),
        ],
      ),
    );
  }
}