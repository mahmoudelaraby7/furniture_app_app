import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'cart_page.dart';

class FavoritesPage extends StatelessWidget {
  final List<Map<String, String>> favoriteItems;

  const FavoritesPage({super.key, required this.favoriteItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorites',
          style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.bold,),
        ),
        backgroundColor: Colors.grey[300],
      ),
      body: favoriteItems.isEmpty
          ? Center(
        child: Text(
          'No favorites yet!',
          style: GoogleFonts.inter(fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: favoriteItems.length,
        itemBuilder: (context, index) {
          final item = favoriteItems[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Image.asset(item['image']!, width: 50),
              title: Text(
                item['title']!,
                style: GoogleFonts.inter(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                item['price']!,
                style: GoogleFonts.inter(color: Colors.green),
              ),
              trailing: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartPage()),
                  );
                },
                child: Text('Buy',style: TextStyle(color: Colors.white),),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff2C4939),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
