import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';

import 'package:foodgo/homepage.dart';

import 'package:foodgo/orders.dart';

class Payment extends StatefulWidget {
  final String title;
  final String subtitle;
  final double price;
  final String image;
  const Payment({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
  });

  @override
  State<Payment> createState() => _PaymentState();
}

late Map<String, dynamic> order;

class _PaymentState extends State<Payment> {
  @override
  void initState() {
    super.initState();
    order = {
      "title": widget.title,
      "subtitle": widget.subtitle,
      "price": widget.price,
      "image": widget.image,
    };
  }

  String selectedcard = "";
  bool check = false;
  @override
  Widget build(BuildContext context) {
    double totalprice = widget.price+0.3+1.5;
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Container(
        margin: EdgeInsets.only(left: width * 0.04, right: width * 0.04),
        child: Column(
          children: [
            Container(
              alignment: Alignment.centerLeft,
              child: Text(
                "Order Summary",
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: height * 0.015),
            Container(
              margin: EdgeInsets.only(
                left: width * 0.045,
                right: width * 0.045,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "\$${widget.price}",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.015),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Taxes",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "\$0.3",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.015),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Delivery Fees",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        "\$1.5",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "_____________________________",
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total:",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "\$${totalprice.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.015),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Estimated delivery time",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        "15 - 30mins",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.09),
            Container(
              alignment: Alignment.centerLeft,
              child: Text(
                "Payment Methods",
                style: TextStyle(
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            SizedBox(height: height * 0.015),
            Container(
              alignment: Alignment.centerLeft,
              child: Card(
                color: Colors.brown[900],
                child: ListTile(
                  leading: Image.asset("images/master.png"),
                  title: const Text(
                    "Credit card",
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: const Text(
                    "5105 **** **** 0505",
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: Radio(
                    activeColor: Colors.red,

                    value: "master",
                    groupValue: selectedcard,
                    onChanged: (value) {
                      setState(() {
                        selectedcard = value!;
                      });
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.015),
            Container(
              alignment: Alignment.centerLeft,
              child: Card(
                child: ListTile(
                  leading: Image.asset("images/visa.png"),
                  title: const Text(
                    "Debit card",
                    style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  ),
                  subtitle: const Text(
                    "3566 **** **** 0505",
                    style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
                  ),
                  trailing: Radio(
                    activeColor: Colors.red,
                    value: "visa",
                    groupValue: selectedcard,
                    onChanged: (value) {
                      setState(() {
                        selectedcard = value!;
                      });
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: height * 0.02),
            Row(
              children: [
                Checkbox(
                  activeColor: Colors.red,
                  value: check,
                  onChanged: (value) {
                    setState(() {
                      check = value!;
                    });
                  },
                ),
                Text(
                  "Save card details for future payments",
                  style: TextStyle(
                    fontSize: width * 0.04,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ],
            ),
            SizedBox(height: height * 0.12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  height: height * 0.07,
                  child: Column(
                    children: [
                      Text(
                        "Total Price",
                        style: TextStyle(
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Text(
                        "\$${totalprice.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: width * 0.06,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: height * 0.07,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 53, 20, 7),
                    ),
                    onPressed: () {
                      myorders.add(order);
                      AwesomeDialog(
                        btnOkColor: const Color(0xFFF02C3C),
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.success,
                        body: const Center(
                          child: Text(
                            'Your order has been successfully completed! 🎉',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        title: 'This is Ignored',
                        desc: 'This is also Ignored',
                        btnOkOnPress: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => const Homepage()),
                            (route) => false,
                          );
                        },
                      ).show();
                    },
                    child: const Text(
                      "Pay NOW",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
