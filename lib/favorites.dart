import 'package:flutter/material.dart';


class Favorites extends StatefulWidget {
  const Favorites({super.key});

  @override
  State<Favorites> createState() => _FavoritesState();
}

List favorites = [];

class _FavoritesState extends State<Favorites> {

  @override
  Widget build(BuildContext context) {


    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Favorites',
              style: TextStyle(fontFamily: 'italic', fontSize: 35),
            ),
            Icon(Icons.favorite, color: Colors.white, size: 37),
          ],
        ),
        shadowColor: const Color.fromARGB(255, 196, 131, 137),
        elevation: 2,
        backgroundColor: const Color(0xFFF02C3C),
      ),
      body: ListView.builder(
        itemCount: favorites.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: SizedBox(
                height: height * 0.15,
                width: width * 0.15,
                child: Image.asset(
                  favorites[index]["image"],
                  fit: BoxFit.contain,
                ),
              ),
              title: Text(favorites[index]["title"]),
              subtitle: Text(favorites[index]["subtitle"]),
              trailing: Text(
                "\$${favorites[index]["price"]}",
                style: TextStyle(
                  color: Colors.redAccent,
                  fontSize: width * 0.045,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
