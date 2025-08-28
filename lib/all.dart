import 'package:flutter/material.dart';
import 'package:foodgo/favorites.dart';
import 'package:foodgo/product.dart';

class All extends StatefulWidget {
  const All({super.key});

  @override
  State<All> createState() => _AllState();
}

List<Map<String, dynamic>> products = [
  {
    "image": "images/internet.png",
    "title": "Cheese burger",
    "subtitle": "Wendy's Burger",
    "star": "4.9",
    "cookingTime": "10 min",
    "price": 5.99,
    "description":
        "A juicy grilled beef patty topped with melted cheese, fresh lettuce, and ripe tomatoes. Served in a soft bun with Wendy's signature touch. Perfect balance of flavor and satisfaction in every bite.",
  },
  {
    "image": "images/veggi.png",
    "title": "Veggie Burger",
    "subtitle": "Veggi Burger",
    "star": "4.8",
    "cookingTime": "8 min",
    "price": 4.99,
    "description":
        "A wholesome patty made from fresh vegetables, grains, and spices for a healthy twist. Topped with crunchy lettuce and creamy sauce in a soft bun. A light yet filling option for veggie lovers.",
  },
  {
    "image": "images/chicken burger.png",
    "title": "Hamburger",
    "subtitle": "Chicken Burger",
    "star": "4.6",
    "cookingTime": "12 min",
    "price": 6.49,
    "description":
        "Crispy golden chicken breast layered with fresh lettuce and tangy mayo. Served inside a warm toasted bun for a hearty experience. A delicious alternative to the classic beef burger.",
  },
  {
    "image": "images/fried.png",
    "title": "Hamburger",
    "subtitle": "FriedChk",
    "star": "4.5",
    "cookingTime": "15 min",
    "price": 6.99,
    "description":
        "Crunchy fried chicken patty with rich seasoning that bursts with flavor. Paired with pickles, lettuce, and creamy dressing. Every bite delivers the perfect crispy and juicy combination.",
  },
  {
    "image": "images/spicy2.png",
    "title": "Hamburger",
    "subtitle": "Spicy Burger",
    "star": "4.9",
    "cookingTime": "13 min",
    "price": 6.49,
    "description":
        "Bold and fiery flavors with a perfectly spiced patty that packs a punch. Balanced with fresh veggies and cooling sauce in a soft bun. Ideal choice for those who love a little heat.",
  },
  {
    "image": "images/combos.png",
    "title": "Hamburger",
    "subtitle": "Combo Burger",
    "star": "4.9",
    "cookingTime": "18 min",
    "price": 8.99,
    "description":
        "A satisfying double-layered burger loaded with beef, cheese, and crisp veggies. Served with special sauce for an extra kick of flavor. Designed to keep you full and happy for hours.",
  },
];

class _AllState extends State<All> {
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
                  description: "${product["description"]}",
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
                children: [
                  SizedBox(
                    height: height * 0.2,
                    child: Image.asset(product["image"]!, fit: BoxFit.fill),
                  ),
                  Container(
                    margin: EdgeInsets.only(right: width * 0.2),
                    child: Text(
                      product["title"]!,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: width * 0.04,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(right: width * 0.21),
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
