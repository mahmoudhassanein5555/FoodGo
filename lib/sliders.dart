import 'package:flutter/material.dart';
import 'package:foodgo/product.dart';

class Sliders extends StatefulWidget {
  const Sliders({super.key});

  @override
  State<Sliders> createState() => _SlidersState();
}

List<Map<String, dynamic>> slidersProducts = [
  {
    "image": "images/sliders/2.png",
    "title": "Mini Cheese Burger",
    "subtitle": "Burger with melted cheese",
    "star": "4.7",
    "cookingTime": "8 min",
    "price": 3.49,
    "description":
        "A small but mighty burger topped with melted cheese. Perfect for quick bites and snack lovers. Enjoy the cheesy goodness in every bite.",
  },
  {
    "image": "images/sliders/3.png",
    "title": "Classic Mini Burger",
    "subtitle": "A tasty small-sized burger",
    "star": "4.6",
    "cookingTime": "7 min",
    "price": 3.29,
    "description":
        "A traditional mini burger with a juicy patty and fresh toppings. Simple, delicious, and perfect for any occasion. A true classic in slider form.",
  },
  {
    "image": "images/sliders/4.png",
    "title": "Gourmet Burger Platter",
    "subtitle": "Four bites of pure flavor",
    "star": "4.4",
    "cookingTime": "12 min",
    "price": 9.99,
    "description":
        "A platter of four gourmet sliders, each bursting with unique flavors. Great for sharing or enjoying variety on your own. A premium slider experience.",
  },
  {
    "image":
        "images/sliders/—Pngtree—mini chicken burgers jalepeno hamburger_14727231.png",
    "title": "Deluxe Mini Burger",
    "subtitle": "Mini burger & toppings",
    "star": "4.1",
    "cookingTime": "9 min",
    "price": 3.79,
    "description":
        "A deluxe slider topped with premium ingredients and rich sauces. Packed with flavor in a compact size. A small burger that feels big.",
  },
  {
    "image": "images/sliders/7.png",
    "title": "Veggie Mini Burger",
    "subtitle": "Mini burger with vegetables",
    "star": "4.8",
    "cookingTime": "8 min",
    "price": 3.19,
    "description":
        "A healthy and tasty veggie patty served as a slider. Light yet satisfying with fresh vegetables. Perfect for vegetarian snack lovers.",
  },
  {
    "image": "images/sliders/40.png",
    "title": "Assorted Mini Sliders",
    "subtitle": "Sliders with flavors",
    "star": "4.9",
    "cookingTime": "14 min",
    "price": 10.49,
    "description":
        "A fun combo of mini sliders in assorted flavors. Great for trying a little bit of everything. Ideal for sharing with friends or family.",
  },
];

class _SlidersState extends State<Sliders> {
  List<bool> love = List.generate(slidersProducts.length, (_) => false);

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
      itemCount: slidersProducts.length,
      itemBuilder: (BuildContext context, int index) {
        final product = slidersProducts[index];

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
