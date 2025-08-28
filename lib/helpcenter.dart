import 'package:flutter/material.dart';


class HelpCenter extends StatefulWidget {
  
  const HelpCenter({
    super.key,
    
  });
  @override
  State<HelpCenter> createState() => _HelpCenterState();
}

class _HelpCenterState extends State<HelpCenter> {
  String msg = "";
  int step = 0;
  List<Map<String, dynamic>> order = [];
  Map<String, String> details = {"address": "", "name": "", "phonenumber": ""};

  List<Map<String, dynamic>> messages = [
    {
      "sender": "bot",
      "text":
          "Hi there!",
    },
    {
      "sender": "bot",
      "text":
          "It seems like you’re experiencing an issue. Don’t worry, our team is here to help and guide you through it. Please check your internet connection and try again, and if the problem persists, let us know and we’ll get it fixed as soon as possible.",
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
          "text": "Thanks for sharing the details! We’ve received your message and our team is reviewing the issue. We’ll get back to you as soon as possible with a solution. In the meantime, please make sure your app and internet connection are working properly. ✅",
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
                              SizedBox(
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
