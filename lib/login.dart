import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:foodgo/homepage.dart';
import 'package:foodgo/signup.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController password = TextEditingController();
  // ignore: non_constant_identifier_names
  bool visibility_password = true;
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
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.2,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: const Text(
                  'Welcome back',
                  style: TextStyle(
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(255, 0, 0, 0),
                        offset: Offset(4, 3),
                        blurRadius: 4,
                      ),
                    ],
                    fontFamily: 'italic',
                    fontSize: 35,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.05,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: const Text(
                  'LogIn',
                  style: TextStyle(
                    shadows: [
                      Shadow(
                        color: Color.fromARGB(255, 0, 0, 0),
                        offset: Offset(4, 3),
                        blurRadius: 4,
                      ),
                    ],
                    fontFamily: 'italic',
                    fontSize: 35,
                    color: Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(
                  top: height * 0.035,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: TextFormField(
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
                margin: EdgeInsets.only(
                  top: height * 0.05,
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
                            'Login successful! Welcome back 🎉',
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
                    }
                  },
                  child: const Text(
                    "Log In",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ),
              ),
              Container(
                // alignment: Alignment.center,
                margin: EdgeInsets.only(
                  top: height * 0.17,
                  left: width * 0.05,
                  right: width * 0.05,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Don’t have an account?',
                      style: TextStyle(
                        // fontFamily: 'italic',
                        fontSize: 20,
                        color: Colors.white,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const Signup()),
                        );
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          // fontFamily: 'italic',
                          fontSize: 22,
                          color: Color(0xFFF02C3C),
                        ),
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
  }
}
