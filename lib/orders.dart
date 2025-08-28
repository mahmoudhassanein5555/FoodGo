import 'package:flutter/material.dart';

class Orders extends StatefulWidget {
  const Orders({super.key});

  @override
  State<Orders> createState() => _OrdersState();
}

List<Map<String, dynamic>> myorders = [];

class _OrdersState extends State<Orders> {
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
              'My Orders',
              style: TextStyle(fontFamily: 'italic', fontSize: 33),
            ),
            Icon(Icons.list_alt_sharp, color: Colors.white, size: 37),
          ],
        ),
        shadowColor: const Color.fromARGB(255, 196, 131, 137),
        elevation: 2,
        backgroundColor: const Color(0xFFF02C3C),
      ),
      body: ListView.builder(
        itemCount: myorders.length,
        itemBuilder: (BuildContext context, int index) {
          return Card(
            child: ListTile(
              leading: SizedBox(
                height: height * 0.15,
                width: width * 0.15,
                child: Image.asset(
                  myorders[index]["image"],
                  fit: BoxFit.contain,
                ),
              ),
              title: Text(myorders[index]["title"]),
              subtitle: Text(myorders[index]["subtitle"]),
              trailing: Text(
                "\$${myorders[index]["price"]}",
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
