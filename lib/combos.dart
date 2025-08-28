import 'package:flutter/material.dart';
import 'package:foodgo/favorites.dart';
import 'package:foodgo/product.dart';

class Combos extends StatefulWidget {
  const Combos({super.key});

  @override
  State<Combos> createState() => _CombosState();
}

List<Map<String, dynamic>> combosProducts = [
  {
    "image":
        "images/combos/—Pngtree—delicious fast food platter with_21149007 (1).png",
    "title": "Mega Feast Combo",
    "subtitle": "Pizza, Fries, Burger",
    "star": "4.7",
    "cookingTime": "20 min",
    "price": 12.99,
    "description":
        "A huge platter with pizza, fries, and a juicy burger. Perfect for sharing or indulging in a big feast. Packed with variety and flavor in every bite.",
  },
  {
    "image": "images/combos/cola.png",
    "title": "Big Bite Combo",
    "subtitle": "Burger, Fries, Pepsi, Salad",
    "star": "4.6",
    "cookingTime": "18 min",
    "price": 10.49,
    "description":
        "A complete meal with a juicy burger, crispy fries, fresh salad, and a refreshing Pepsi. A well-rounded combo to satisfy your hunger and thirst.",
  },
  {
    "image": "images/combos/classic combo.png",
    "title": "Classic Combo",
    "subtitle": "Burger, Fries, Drink",
    "star": "4.4",
    "cookingTime": "15 min",
    "price": 8.99,
    "description":
        "The all-time favorite combo: a tasty burger, crispy fries, and a drink of your choice. A simple yet satisfying option for any meal.",
  },
  {
    "image": "images/combos/combo botato2.png",
    "title": "Burger Combo",
    "subtitle": "Big Burger, Fries",
    "star": "4.1",
    "cookingTime": "14 min",
    "price": 7.99,
    "description":
        "A hearty big burger paired with golden crispy fries. Perfect for a quick and filling meal that hits the spot.",
  },
  {
    "image": "images/combos/double.png",
    "title": "Double Combo",
    "subtitle": "Double Burger, Fries, Sauce",
    "star": "4.8",
    "cookingTime": "17 min",
    "price": 11.49,
    "description":
        "Double the flavor with two juicy burgers, served alongside fries and special sauce. A must-try for burger enthusiasts.",
  },
  {
    "image": "images/combos/big combo.png",
    "title": "Crunchy Mix Combo",
    "subtitle": "FriedChk,Burger,Fries,Sus",
    "star": "4.9",
    "cookingTime": "22 min",
    "price": 13.49,
    "description":
        "A delicious mix of fried chicken, a classic burger, crispy fries, and tasty sauce. Perfect for those who want it all in one meal.",
  },
];

class _CombosState extends State<Combos> {
  List<bool> love = List.generate(combosProducts.length, (_) => false);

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
      itemCount: combosProducts.length,
      itemBuilder: (BuildContext context, int index) {
        final product = combosProducts[index];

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
