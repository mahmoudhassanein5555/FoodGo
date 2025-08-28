import 'package:flutter/material.dart';
import 'package:foodgo/favorites.dart';
import 'package:foodgo/product.dart';

class Classic extends StatefulWidget {
  const Classic({super.key});

  @override
  State<Classic> createState() => _ClassicState();
}

List<Map<String, dynamic>> products = [
  {
    "image": "images/classic/11.png",
    "title": "Crunchy Beef",
    "subtitle": "Beef,cheese & onions",
    "star": "4.9",
    "cookingTime": "12 min",
    "price": 6.99,
    "description":
        "Juicy beef patty topped with melted cheese and crispy onions. Served in a soft bun with a touch of sauce. Perfect for those who love crunch with every bite.",
  },
  {
    "image": "images/classic/image 2.png",
    "title": "Triple Beef",
    "subtitle": "3 beef patties with cheese",
    "star": "4.7",
    "cookingTime": "18 min",
    "price": 9.49,
    "description":
        "Loaded with three tender beef patties stacked with layers of cheese. A massive burger designed for big appetites. Rich flavor and ultimate satisfaction guaranteed.",
  },
  {
    "image": "images/classic/12.png",
    "title": "Classic Beef",
    "subtitle": "Beef with cheese & veggies",
    "star": "4.8",
    "cookingTime": "10 min",
    "price": 5.99,
    "description":
        "A timeless classic featuring a juicy beef patty, cheese, and fresh veggies. Served in a toasted bun for a balanced and delicious meal. Simple yet unforgettable.",
  },
  {
    "image": "images/fried.png",
    "title": "Fried Chicken",
    "subtitle": "Crispy fried chicken burger",
    "star": "4.0",
    "cookingTime": "14 min",
    "price": 6.49,
    "description":
        "Golden crispy fried chicken breast served with lettuce and mayo. Crunchy outside and tender inside for the perfect bite. A favorite for chicken lovers.",
  },
  {
    "image": "images/spicy2.png",
    "title": "Spicy Burger",
    "subtitle": "Spicy burger with hot flavor",
    "star": "4.9",
    "cookingTime": "13 min",
    "price": 6.79,
    "description":
        "A fiery burger packed with bold spices and a kick of heat. Balanced with fresh lettuce and cooling sauce. Ideal for those who enjoy strong, spicy flavors.",
  },
  {
    "image": "images/veggi.png",
    "title": "Veggie Burger",
    "subtitle": "Burg&lettuce&tomato",
    "star": "4.6",
    "cookingTime": "9 min",
    "price": 4.99,
    "description":
        "A light and healthy option made with fresh vegetables and grains. Served with lettuce, tomato, and creamy sauce. Perfect for veggie lovers craving flavor.",
  },
];

class _ClassicState extends State<Classic> {
  List<bool> love = List.generate(products.length, (_) => false);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisSpacing: 3,
        crossAxisCount: 2,
        childAspectRatio: 0.73,
      ),
      itemCount: products.length,
      itemBuilder: (BuildContext context, int index) {
        final product = products[index];

        return InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => Product(
                  image: "${product["image"]}",
                  title: "${product["title"]}",
                  star: "${product["star"]}",
                  cookingTime: "${product["cookingTime"]}",
                  price: product["price"],
                  description: product["description"],
                  subtitle: "${product["subtitle"]}",
                ),
              ),
            );
          },
          child: Card(
            elevation: 10,
            clipBehavior: Clip.none,
            child: SizedBox(
              height: 400,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    height: height * 0.2,
                    child: Image.asset(product["image"]!, fit: BoxFit.fill),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: width * 0.01),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      product["title"]!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.04,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: width * 0.01),
                    alignment: Alignment.centerLeft,
                    child: Text(product["subtitle"]!),
                  ),
                  SizedBox(height: height * 0.006),
                  SizedBox(
                    height: height * 0.04,
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber),
                        SizedBox(width: width * 0.01),
                        Text(
                          product["star"]!,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: width * 0.04,
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: width * 0.23),
                          child: IconButton(
                            onPressed: () {
                              setState(() {
                                love[index] = !love[index];
                                if (love[index]) {
                                  favorites.add(product);
                                } else {
                                  favorites.removeWhere(
                                    (item) =>
                                        item["title"] == product["title"] &&
                                        item["subtitle"] == product["subtitle"],
                                  );
                                }
                              });
                            },
                            icon: love[index]
                                ? const Icon(Icons.favorite, color: Colors.red)
                                : const Icon(Icons.favorite_border),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
