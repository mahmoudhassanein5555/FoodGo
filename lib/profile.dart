import 'package:flutter/material.dart';
import 'package:foodgo/settings.dart';

class Progile extends StatefulWidget {
  const Progile({super.key});

  @override
  State<Progile> createState() => _ProgileState();
}

class _ProgileState extends State<Progile> {
  List<Map<String, dynamic>> buttons = [
    {'icon': Icons.notifications_active, 'name': 'Notifications'},
    {'icon': Icons.credit_card_outlined, 'name': 'Payment Method'},
    {'icon': Icons.monetization_on, 'name': 'Reward Crdits'},
    {'icon': Icons.qr_code_2_sharp, 'name': 'My Promo Code'},
    {'icon': Icons.person_add, 'name': 'Invite Friends'},
    {'icon': Icons.help_center_rounded, 'name': 'Help Center'},
  ];
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: height,
      child: Stack(
        clipBehavior: Clip.antiAlias,

        children: [
          Container(
            alignment: Alignment.center,
            height: height * 0.2,
            color: const Color(0xFFF02C3C),
            child: Row(
              children: [
                SizedBox(
                  height: height * 0.17,
                  width: width * 0.17,
                  child: OverflowBox(
                    maxWidth: width * 1.2,
                    child: Transform.translate(
                      offset: Offset(width * -0.03, 0),
                      child: SizedBox(
                        height: width * 0.75,
                        width: width * 0.75,
                        child: Opacity(
                          opacity: 0.5,
                          child: Image.asset('images/1.png'),
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: height * 0.17,
                  width: width * 0.17,
                  child: OverflowBox(
                    maxWidth: width * 1.2,
                    child: Transform.translate(
                      offset: Offset(width * 0.69, 0),
                      child: SizedBox(
                        height: width * 0.75,
                        width: width * 0.75,
                        child: Opacity(
                          opacity: 0.5,
                          child: Image.asset('images/1.png'),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: height * 0.162,
            bottom: 0,
            right: 0,
            left: 0,
            child: Container(
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 255, 255, 255),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(width * 0.10),
                  topRight: Radius.circular(width * 0.09),
                ),
              ),
              child: Column(
                children: [
                  Container(height: height * 0.1),

                  Text(
                    listdialog[0]['Username'],
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: width * 0.06,
                      fontWeight: FontWeight.w900,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                    textAlign: TextAlign.center,
                  ),

                  Text(
                    listdialog[1]['Email'],
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: width * 0.035,
                      // fontWeight: FontWeight.w900,
                      color: const Color.fromARGB(255, 100, 98, 98),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Container(height: height * 0.01),

                  ...List.generate(buttons.length, (index) {
                    return Container(
                      height: height * 0.06,
                      margin: EdgeInsets.all(width * 0.01),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            255,
                            255,
                            255,
                          ),
                        ),
                        onPressed: () {},
                        child: Row(
                          children: [
                            Icon(
                              buttons[index]['icon'],
                              color: const Color(0xFFF02C3C),
                              size: width * 0.06,
                            ),
                            SizedBox(width: width * 0.03),
                            Text(
                              "${buttons[index]["name"]}",
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Expanded(
                              child: Container(
                                alignment: Alignment.centerRight,
                                child: const Icon(Icons.arrow_forward_rounded),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),

          Positioned(
            top: height * 0.1,
            // bottom: height * 0.5,
            right: 0,
            left: 0,
            child: Container(
              clipBehavior: Clip.antiAlias,
              decoration: const BoxDecoration(shape: BoxShape.circle),
              height: height * 0.15,
              width: width * 0.15,
              child: Image.asset('images/user.jpg'),
            ),
          ),
        ],
      ),
    );
  }
}
