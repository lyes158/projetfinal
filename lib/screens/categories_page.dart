import 'package:flutter/material.dart';
import 'search_page.dart';
class CategoriesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9F8),
      appBar: AppBar(
        title: Text('Catégories'),
        backgroundColor: Color(0xFFF7F9F8),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: Icon(Icons.phone_android),
              title: Text('Électronique'),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          SearchPage(categorie: 'Électronique'),
    ),
  );
},
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.vpn_key),
              title: Text('Clés'),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          SearchPage(categorie: 'Clés'),
    ),
  );
},
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.backpack),
              title: Text('Sacs'),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          SearchPage(categorie: 'Sacs'),
    ),
  );
},
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.description),
              title: Text('Documents'),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          SearchPage(categorie: 'Documents'),
    ),
  );
},
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.category),
              title: Text('Autres'),
              onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          SearchPage(categorie: 'Autres'),
    ),
  );
},
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
        ],
      ),
    );
  }
}