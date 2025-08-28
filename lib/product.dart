import 'package:flutter/material.dart';
import 'package:foodgo/chatbot.dart';


// ignore: must_be_immutable
class Product extends StatefulWidget {
  final String image;
  final String title;
  final String star;
  final String cookingTime;
  double price;
  final String description;
  final String subtitle;
  Product({
    super.key,
    required this.image,
    required this.title,
    required this.star,
    required this.cookingTime,
    required this.price,
    required this.description,
    required this.subtitle,
  });

  @override
  State<Product> createState() => _ProductState();
}

class _ProductState extends State<Product> {
  double spicyLevel = 0;
  int piece = 1;
  late double variable;
  @override
  void initState() {
    super.initState();
    variable = widget.price;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(height: height * 0.28, child: Image.asset(widget.image)),
          SizedBox(height: height * 0.03),
          Container(
            margin: EdgeInsets.only(left: width * 0.04),
            alignment: Alignment.bottomLeft,
            child: Text(
              widget.title,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: width * 0.06,
                fontWeight: FontWeight.w900,
                color: const Color.fromARGB(255, 0, 0, 0),
              ),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: height * 0.01),
          Container(
            margin: EdgeInsets.only(left: width * 0.04),

            child: Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                SizedBox(width: width * 0.01),
                Text(
                  widget.star,
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: width * 0.04,
                  ),
                ),
                Text(
                  " - ${widget.cookingTime}",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: width * 0.04,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.01),
          Container(
            margin: EdgeInsets.only(left: width * 0.04),
            // alignment: Alignment.bottomLeft,
            child: Text(
              widget.description,
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: width * 0.04,
              ),
            ),
          ),
          SizedBox(height: height * 0.05),
          Container(
            alignment: Alignment.bottomLeft,
            child: Row(
              children: [
                Container(
                  margin: EdgeInsets.only(left: width * 0.05),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Spicy",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                  ),
                ),
                SizedBox(width: width * 0.07),
                Container(
                  margin: EdgeInsets.only(left: width * 0.47),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Portion",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Container(
            alignment: Alignment.bottomLeft,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: width * 0.5,
                  alignment: Alignment.bottomLeft,
                  child: Slider(
                    value: spicyLevel,
                    min: 0,
                    max: 4,
                    divisions: 4,
                    activeColor: Colors.red,
                    inactiveColor: Colors.blueGrey,
                    label: level((spicyLevel)),
                    onChanged: (value) {
                      setState(() {
                        spicyLevel = value;
                      });
                    },
                  ),
                ),
                SizedBox(width: width * 0.15),
                Row(
                  children: [
                    IconButton(
                      color: Colors.red,
                      onPressed: () {
                        setState(() {
                          if (piece > 1) {
                            piece--;
                            variable = widget.price * piece;
                          }
                        });
                      },
                      icon: const Icon(Icons.remove),
                    ),
                    Text("$piece", style: TextStyle(fontSize: width * 0.04)),
                    IconButton(
                      color: Colors.red,
                      onPressed: () {
                        setState(() {
                          piece++;
                          variable = widget.price * piece;
                        });
                      },
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.04),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                height: height * 0.07,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: () {},
                  child: Text(
                    "\$${variable.toStringAsFixed(2)}",
                    style: const TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              Container(
                height: height * 0.07,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 53, 20, 7),
                  ),
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => Chatbot(
                          
                          title: widget.title,
                          subtitle: widget.subtitle,
                          price: widget.price,
                          image: widget.image,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "ORDER NOW",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String level(double spicy) {
  if (spicy == 0) return "No Spice";
  if (spicy == 1) return "Mild";
  if (spicy == 2) return "Medium";
  if (spicy == 3) return "Hot";
  return "Extra Hot";
}
