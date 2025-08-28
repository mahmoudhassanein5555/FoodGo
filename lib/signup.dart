import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:birth_picker/birth_picker.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  // ignore: non_constant_identifier_names
  bool visibility_password = true;
  // ignore: non_constant_identifier_names
  bool visibility_verify = true;

  TextEditingController password = TextEditingController();
  List<TextEditingController> controller = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final GlobalKey<FormState> _key = GlobalKey();
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        height: height,
        width: width,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("images/a.webp"),
            fit: BoxFit.cover,
          ),
        ),
        child: Form(
          key: _key,
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.arrow_back, color: Colors.amber),
                  ),
                  Container(
                    margin: EdgeInsets.only(
                      top: height * 0.03,
                      left: width * 0.05,
                      right: width * 0.05,
                    ),
                    child: const Text(
                      'Create an account',
                      style: TextStyle(
                        shadows: [
                          Shadow(
                            color: Color.fromARGB(255, 108, 80, 17),
                            offset: Offset(5, 3),
                            blurRadius: 4,
                          ),
                        ],
                        fontFamily: 'italic',
                        fontSize: 35,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
                  controller: controller[0],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w900,
                    fontSize: width * 0.05,
                  ),
                  decoration: InputDecoration(
                    errorStyle: TextStyle(
                      color: const Color.fromARGB(255, 254, 254, 0),
                      shadows: const [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(3, 2),
                          blurRadius: 2.0,
                        ),
                      ],
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                    label: Text(
                      "User name",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.05,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 159, 150, 150),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.09),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 191, 0),
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your username";
                    }
                    return null;
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
                  controller: controller[1],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w900,
                    fontSize: width * 0.05,
                  ),
                  decoration: InputDecoration(
                    errorStyle: TextStyle(
                      color: const Color.fromARGB(255, 254, 254, 0),
                      shadows: const [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(3, 2),
                          blurRadius: 2.0,
                        ),
                      ],
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                    label: Text(
                      "Email",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.05,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 159, 150, 150),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.09),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 191, 0),
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your Email";
                    } else if (!value.contains("@") || !value.contains(".")) {
                      return "Please enter a valid email address.";
                    }
                    return null;
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
                  controller: controller[2],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w900,
                    fontSize: width * 0.05,
                  ),
                  decoration: InputDecoration(
                    errorStyle: TextStyle(
                      color: const Color.fromARGB(255, 254, 254, 0),
                      shadows: const [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(3, 2),
                          blurRadius: 2.0,
                        ),
                      ],
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                    label: Text(
                      "Phone",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.05,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 159, 150, 150),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.09),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 191, 0),
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your Phone Number";
                    }
                    return null;
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: BirthPicker(
                  iconColor: Colors.white,
                  textStyle: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: width * 0.05,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                  decorationBuilder: (bool isFocused) {
                    return BoxDecoration(
                      border: Border.all(
                        color: const Color.fromARGB(255, 100, 95, 95),
                        width: width * 0.005,

                        // width:  2.0 ,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    );
                  },
                  onChanged: (DateTime? dateTime) {
                    
                  },
                ),
              ),
              Container(
                // height: height * 0.07,
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
                  controller: password,
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w900,
                    fontSize: width * 0.05,
                  ),

                  obscureText: visibility_password,
                  decoration: InputDecoration(
                    errorStyle: TextStyle(
                      color: const Color.fromARGB(255, 254, 254, 0),
                      shadows: const [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(3, 2),
                          blurRadius: 2.0,
                        ),
                      ],
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          visibility_password = !visibility_password;
                        });
                      },
                      icon: visibility_password
                          ? const Icon(Icons.visibility, color: Colors.white)
                          : const Icon(Icons.visibility_off, color: Colors.white),
                    ),
                    label: Text(
                      "Password",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.05,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 159, 150, 150),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.09),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 191, 0),
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your Password";
                    }
                    return null;
                  },
                  onChanged: (value) {
                    password.text = value;
                  },
                ),
              ),
              Container(
                // height: height * 0.07,
                margin: EdgeInsets.only(
                  top: height * 0.05,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
                  controller: controller[3],
                  style: TextStyle(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.w900,
                    fontSize: width * 0.05,
                  ),
                  obscureText: visibility_verify,
                  decoration: InputDecoration(
                    errorStyle: TextStyle(
                      color: const Color.fromARGB(255, 254, 254, 0),
                      shadows: const [
                        Shadow(
                          color: Colors.black,
                          offset: Offset(3, 2),
                          blurRadius: 2.0,
                        ),
                      ],
                      fontWeight: FontWeight.w900,
                      fontSize: width * 0.04,
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          visibility_verify = !visibility_verify;
                        });
                      },
                      icon: visibility_verify
                          ? const Icon(Icons.visibility, color: Colors.white)
                          : const Icon(Icons.visibility_off, color: Colors.white),
                    ),
                    label: Text(
                      "Verify Password",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: width * 0.05,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 159, 150, 150),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 0, 0),
                        width: width * 0.005,
                      ),
                      borderRadius: BorderRadius.circular(width * 0.04),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(width * 0.09),
                      borderSide: BorderSide(
                        color: const Color.fromARGB(255, 255, 191, 0),
                        width: width * 0.01,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your Phone Number";
                    } else if (value != password.text) {
                      return "Passwords do not match";
                    }
                    return null;
                  },
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.03,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                width: width,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 53, 20, 7),
                  ),
                  onPressed: () {
                    if (_key.currentState!.validate()) {
                      AwesomeDialog(
                        btnOkColor: const Color(0xFFF02C3C),
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.success,
                        body: const Center(
                          child: Text(
                            'Account created successfully 🎉',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        title: 'This is Ignored',
                        desc: 'This is also Ignored',
                        btnOkOnPress: () {
                          password.clear();
                          controller[0].clear();
                          controller[1].clear();
                          controller[2].clear();
                          controller[3].clear();
                        },
                      ).show();
                    }
                  },
                  child: const Text(
                    "Create Now",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
