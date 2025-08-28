import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/material.dart';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:foodgo/all.dart';
import 'package:foodgo/classic.dart';
import 'package:foodgo/combos.dart';
import 'package:foodgo/helpcenter.dart';
import 'package:foodgo/orders.dart';
import 'package:foodgo/settings.dart';
import 'package:foodgo/sliders.dart';
import 'package:foodgo/trackorder.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with AutomaticKeepAliveClientMixin{
  
  @override
  bool get wantKeepAlive => true;
  int selectedpage = 0;
  // ignore: non_constant_identifier_names
  final List<SelectedListItem<String>> _Humburgermenu = [
    SelectedListItem<String>(data: 'Crunchy Beef'),
    SelectedListItem<String>(data: 'Triple Beef'),
    SelectedListItem<String>(data: 'Classic Beef'),
    SelectedListItem<String>(data: 'Fried Chicken'),
    SelectedListItem<String>(data: 'Spicy Burger'),
    SelectedListItem<String>(data: 'Veggie Burger'),
    SelectedListItem<String>(data: 'Mega Feast Combo'),
    SelectedListItem<String>(data: 'Big Bite Combo'),
    SelectedListItem<String>(data: 'Classic Combo'),
    SelectedListItem<String>(data: 'Burger Combo'),
    SelectedListItem<String>(data: 'Double Combo'),
    SelectedListItem<String>(data: 'Crunchy Mix Combo'),
    SelectedListItem<String>(data: 'Mini Cheese Burger'),
    SelectedListItem<String>(data: 'Classic Mini Burger'),
    SelectedListItem<String>(data: 'Gourmet Burger Platter'),
    SelectedListItem<String>(data: 'Deluxe Mini Burger'),
    SelectedListItem<String>(data: 'Veggie Mini Burger'),
    SelectedListItem<String>(data: 'Assorted Mini Sliders'),
    SelectedListItem<String>(data: "Wendy's Burger"),
    SelectedListItem<String>(data: "Veggi Burger"),
    SelectedListItem<String>(data: "Chicken Burger"),
    SelectedListItem<String>(data: "FriedChk Burger"),
    SelectedListItem<String>(data: "Spicy Burger"),
    SelectedListItem<String>(data: "Combo Burger"),
  ];
  List<Map<String, dynamic>> buttons = [
    // {'icon': Icons.home, 'name': 'Home'},
    {'icon': Icons.restaurant, 'name': 'My Orders'},
    {'icon': Icons.delivery_dining_outlined, 'name': 'Track Order'},
    {'icon': Icons.whatshot_outlined, 'name': 'Offers & Promotions'},
    {'icon': Icons.help_center_rounded, 'name': 'Help Center'},
    {'icon':Icons.phone, 'name': 'Contact Us'},
    {'icon': Icons.info, 'name': 'About App'},
    
  ];
  // get onSelected => null;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),

        title: Row(
          children: [
            const Text(
              'Foodgo',
              style: TextStyle(
                shadows: [
                  Shadow(
                    color: Color.fromARGB(255, 0, 0, 0),
                    offset: Offset(3, 3),
                  ),
                ],
                color: Color.fromARGB(255, 240, 46, 46),
                fontFamily: 'italic',
                fontSize: 32,
              ),
            ),
            SizedBox(width: width * 0.05),
            SizedBox(
              height: height * 0.09,
              width: width * 0.09,
              child: Image.asset("images/burger.png"),
            ),
          ],
        ),
      ),
      drawer: Drawer(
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
                        offset: Offset(width * -0.1, 15),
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
                        offset: Offset(width * 0.5, 15),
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
                          onPressed: () {
                            if (index == 0) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const Orders(),
                                ),
                              );
                            } else if (index == 1) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const Trackorder(),
                                ),
                              );
                            }
                            if (index == 3) {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => const HelpCenter(),
                                ),
                              );
                            } else if (index == 4) {
                              showDialog(
                                barrierDismissible: false,
                                context: context,
                                builder: (context) => AlertDialog(
                                  content: SizedBox(
                                    height: height * 0.12,
                                    child: Column(
                                      children: [
                                        const Text("📞 Phone: +20 123 456 789"),
                                        SizedBox(height: height * 0.01),
                                        const Text(
                                          "📧 Email: support@foodgo.com",
                                        ),
                                        SizedBox(height: height * 0.01),
                                        const Text(
                                          "🏠 Address: 123 Nile Street, Cairo",
                                        ),
                                        SizedBox(height: height * 0.01),
                                        const Text("🌐 Instagram: @FoodGo"),
                                      ],
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: const Text("close"),
                                    ),
                                  ],
                                ),
                              );
                            } 
                             else if (index == 5) {
                              showAboutDialog(
                                context: context,
                                applicationName: "FoodGo",
                                applicationVersion: "1.0.0",
                                applicationIcon: Image.asset(
                                  "images/chicken burger.png",
                                  height: 40,
                                ),
                                applicationLegalese:
                                    "© 2025 FoodGo. All rights reserved.",
                                children: [
                                  const Text(
                                    "FoodGo helps you order food quickly and easily 🍔",
                                  ),
                                  const Text("Contact: support@foodgo.com"),
                                ],
                              );
                            }
                          },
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
                                  child: const Icon(
                                    Icons.arrow_forward_rounded,
                                  ),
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
                height: height * 0.13,
                width: width * 0.13,
                child: Image.asset('images/user.jpg'),
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Container(
            margin: const EdgeInsets.all(10),
            child: Row(
              children: [
                Column(
                  children: [
                  
                    Container(
                      margin: EdgeInsets.only(right: width * 0.2),
                
                      child: const Text(
                        'Order your favourite food!',
                        style: TextStyle(
                          fontSize: 20,
                          color: Color.fromARGB(255, 113, 110, 110),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.03),
      
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: width * 0.75,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromARGB(255, 155, 149, 149),
                      offset: Offset(0, 2),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: TextField(
                  readOnly: true,
                  decoration: const InputDecoration(
                    hint: Text('Search'),
                    prefixIcon: Icon(Icons.search, size: 30),
                    border: InputBorder.none,
                  ),
                  onTap: () {
                    DropDownState<String>(
                      dropDown: DropDown<String>(
                        data: _Humburgermenu,
                        onSelected: (selectedItems) {
                          List<String> list = [];
                          for (var item in selectedItems) {
                            list.add(item.data);
                          }
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(list.toString())),
                          );
                        },
                      ),
                    ).showModal(context);
                  },
                ),
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  height: height * 0.05,
                  width: width * 0.1,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF02C3C),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.list),
                ),
              ),
            ],
          ),
          SizedBox(height: height * 0.03),
          Container(
            margin: const EdgeInsets.all(10),
            height: height * 0.06,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(15),
      
                  onTap: () {
                    setState(() {
                      selectedpage = 0;
                    });
                  },
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF02C3C),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.center,
                    duration: const Duration(milliseconds: 400),
                    margin: EdgeInsets.only(top: height * 0.01),
                    height: height * 0.01,
                    width: selectedpage == 0 ? width * 0.3 : width * 0.2,
                    child: const Text(
                      'All',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.015),
      
                InkWell(
                  borderRadius: BorderRadius.circular(15),
      
                  onTap: () {
                    setState(() {
                      selectedpage = 1;
                    });
                  },
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF02C3C),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.center,
                    duration: const Duration(milliseconds: 400),
                    margin: EdgeInsets.only(top: height * 0.01),
                    height: height * 0.01,
                    width: selectedpage == 1 ? width * 0.3 : width * 0.2,
                    child: const Text(
                      'Combos',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.015),
      
                InkWell(
                  borderRadius: BorderRadius.circular(15),
      
                  onTap: () {
                    setState(() {
                      selectedpage = 2;
                    });
                  },
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF02C3C),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.center,
                    duration: const Duration(milliseconds: 400),
                    margin: EdgeInsets.only(top: height * 0.01),
                    height: height * 0.01,
                    width: selectedpage == 2 ? width * 0.3 : width * 0.2,
                    child: const Text(
                      'Sliders',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.015),
      
                InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: () {
                    setState(() {
                      selectedpage = 3;
                    });
                  },
                  child: AnimatedContainer(
                    decoration: BoxDecoration(
                      color: const Color(0xFFF02C3C),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.center,
                    duration: const Duration(milliseconds: 400),
                    margin: EdgeInsets.only(top: height * 0.01),
                    height: height * 0.01,
                    width: selectedpage == 3 ? width * 0.3 : width * 0.2,
                    child: const Text(
                      'Classic',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: height * 0.03),
          SizedBox(

            child: IndexedStack(
              index: selectedpage,
              children: const [All(), Combos(), Sliders(), Classic()],
            ),
          ),
        ],
      ),
    );
  }
}
