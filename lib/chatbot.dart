import 'package:flutter/material.dart';
import 'package:foodgo/payment.dart';

class Chatbot extends StatefulWidget {
  final String title;
  final String subtitle;
  final String image;
  final double price;
  const Chatbot({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.image,
  });
  @override
  State<Chatbot> createState() => _ChatbotState();
}

class _ChatbotState extends State<Chatbot> {
  String msg = "";
  int step = 0;
  List<Map<String, dynamic>> order = [];
  Map<String, String> details = {"address": "", "name": "", "phonenumber": ""};

  List<Map<String, dynamic>> messages = [
    {
      "sender": "bot",
      "text":
          "👋 Welcome! I'm your food assistant bot. Let’s get started with your order details so I can help you quickly.",
    },
    {
      "sender": "bot",
      "text":
          "Please provide your delivery address so we can process your order.",
    },
  ];
  TextEditingController controller = TextEditingController();
  void handelUserInput(String input) {
    setState(() {
      // messages.add({"sender": "user", "text": input});
      if (step == 0) {
        details["address"] = input;
        messages.add({"sender": "user", "text": input});

        messages.add({
          "sender": "bot",
          "text": "Please enter your full name to continue with your order.",
        });
      } else if (step == 1) {
        details["name"] = input;
        messages.add({"sender": "user", "text": input});

        messages.add({
          "sender": "bot",
          "text":
              "Please enter your phone number so we can contact you about your order.",
        });
      } else if (step == 2) {
        details["phonenumber"] = input;
        messages.add({"sender": "user", "text": input});

        messages.add({
          "sender": "bot",
          "text":
              "Great ✅Your order has been received successfully 🎉\n"
              "Here are your order details:\n"
              "Name: ${details["name"]}\n"
              "Phone: ${details["phonenumber"]}\n"
              "Address: ${details["address"]}\n"
              "👉 Please press the *Verify* button below to complete your order.\n"
              "😍Thank you for choosing our restaurant ❤️",
        });
      }
      
      step++;
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: messages.length,
              itemBuilder: (BuildContext context, int index) {
                return Column(
                  crossAxisAlignment: messages[index]["sender"] == "bot"
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.end,

                  children: [
                    messages[index]["sender"] == "bot"
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                height: height * 0.1,
                                width: width * 0.1,
                                child: Image.asset("images/internet.png"),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: messages[index]["sender"] == "bot"
                                      ? const Color.fromARGB(255, 193, 196, 201)
                                      : const Color(0xFFF02C3C),
                                  borderRadius: BorderRadius.circular(
                                    width * 0.02,
                                  ),
                                ),
                                width: width * 0.5,
                                margin: EdgeInsets.all(width * 0.02),
                                padding: EdgeInsets.all(width * 0.02),
                                child: Text(
                                  messages[index]["text"],
                                  style: TextStyle(
                                    color: messages[index]["sender"] == "bot"
                                        ? Colors.black
                                        : Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: messages[index]["sender"] == "bot"
                                  ? const Color.fromARGB(255, 193, 196, 201)
                                  : const Color(0xFFF02C3C),
                              borderRadius: BorderRadius.circular(width * 0.02),
                            ),
                            width: width * 0.5,
                            margin: EdgeInsets.all(width * 0.02),
                            padding: EdgeInsets.all(width * 0.02),
                            child: Text(
                              messages[index]["text"],
                              style: TextStyle(
                                color: messages[index]["sender"] == "bot"
                                    ? Colors.black
                                    : Colors.white,
                              ),
                            ),
                          ),
                  ],
                );
              },
            ),
          ),
          if (step == 3)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF02C3C),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Payment(
                      title: widget.title,
                      subtitle: widget.subtitle,
                      price: widget.price,
                      image: widget.image,
                    ),
                  ),
                );
              },
              child: const Text(
                "Verify",
                style: TextStyle(color: Colors.white),
              ),
            ),
          Container(
            height: height * 0.05,
            margin: EdgeInsets.only(
              bottom: height * 0.06,
              left: width * 0.05,
              right: width * 0.05,
              top: height * 0.005,
            ),
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                suffixIcon: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(width * 0.03),
                    ),
                    backgroundColor: Colors.red[600],
                  ),
                  onPressed: () {
                    setState(() {
                      handelUserInput(msg);
                      controller.clear();
                    });
                  },
                  child: const Icon(Icons.send, color: Colors.white),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(width * 0.03),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  msg = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
