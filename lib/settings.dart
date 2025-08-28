import 'package:flutter/material.dart';
import 'package:foodgo/login.dart';
import 'package:slide_popup_dialog_null_safety/slide_popup_dialog.dart'
    // ignore: library_prefixes
    as slideDialog;
import 'package:awesome_dialog/awesome_dialog.dart';

String password = '';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

List<Map> listdialog = [
  {
    'title': 'Edit Username',
    'labeltext': 'Enter Your Username',
    'titledialog': 'Edit Your Username',
    'descdialog': 'Name has been updated successfully!',
    'validate': 'Please Enter Your name',
    'Username': 'Mahmoud Hassanein',
  },
  {
    'title': 'Update Email',
    'labeltext': 'Enter Your Email',
    'titledialog': 'Edit Your Email',
    'descdialog': 'Email has been updated successfully!',
    'validate': 'Please Enter Your Email',
    'Email': 'mahmoudhassanein@gmail.com',
  },
  {
    'title': 'Edit Phone Number',
    'labeltext': 'Enter Your Number',
    'titledialog': 'Edit Your Number',
    'descdialog': 'Number has been updated successfully!',
    'validate': 'Please Enter Your Number',
    'Number': '__',
  },
];

class _SettingsState extends State<Settings> {
  DateTime lastUpdate = DateTime.now();
  final GlobalKey<FormState> _key = GlobalKey<FormState>();
  List<Map<String, dynamic>> buttons = [
    {'icon': Icons.person, 'name': 'Change Username'},
    {'icon': Icons.edit, 'name': 'Update Email'},
    {'icon': Icons.phone, 'name': 'Change Phone Number'},
    {'icon': Icons.password, 'name': 'Change Password'},
    {'icon': Icons.language, 'name': 'Language'},
    {'icon': Icons.person_add, 'name': 'Invite Friends'},
    {'icon': Icons.logout_rounded, 'name': 'Logout'},
  ];

  void _showDialog({
    required String title,
    required String labeltext,
    required String titledialog,
    required String descdialog,
    required String validate,
    // ignore: non_constant_identifier_names
    required Function(String value) Onsave,
  }) {
    slideDialog.showSlideDialog(
      context: context,
      child: Container(
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontSize: MediaQuery.sizeOf(context).width * 0.05,
                fontFamily: 'italic',
                fontWeight: FontWeight.w900,
                color: const Color(0xFFF02C3C),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: MediaQuery.sizeOf(context).height * 0.03),
            Container(
              margin: EdgeInsets.only(
                left: MediaQuery.sizeOf(context).width * 0.05,
                right: MediaQuery.sizeOf(context).width * 0.05,
              ),
              child: Form(
                key: _key,
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: labeltext,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return validate;
                    }
                    return null;
                  },
                  onSaved: (newValue) {
                    setState(() {
                      Onsave(newValue!);
                    });
                    Navigator.of(context).pop();
                    AwesomeDialog(
                      btnOkColor: const Color(0xFFF02C3C),
                      context: context,
                      dialogType: DialogType.success,
                      animType: AnimType.rightSlide,
                      title: titledialog,
                      desc: descdialog,

                      btnOkOnPress: () {},
                    ).show();
                  },
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (_key.currentState!.validate()) {
                  _key.currentState!.save();
                }
                setState(() {
                  lastUpdate = DateTime.now();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF02C3C),
              ),
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return SizedBox(
      height: height,
      child: Stack(
        children: [
          Container(
            color: const Color.fromARGB(255, 255, 255, 255),
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(height * 00.04),
                  alignment: Alignment.centerLeft,
                  child: Image.asset('images/logo.png'),
                ),

                Container(height: height * 0.01),
                Card(
                  color: const Color.fromARGB(255, 209, 206, 206),
                  child: ListTile(
                    title: Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        listdialog[0]['Username'],
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w900,
                          color: const Color.fromARGB(255, 0, 0, 0),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    subtitle: Container(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        listdialog[1]['Email'],
                        style: TextStyle(
                          fontStyle: FontStyle.italic,
                          fontSize: width * 0.03,
                          // fontWeight: FontWeight.w900,
                          color: const Color.fromARGB(255, 100, 98, 98),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    trailing: Text(lastUpdate.toString()),
                  ),
                ),

                Container(height: height * 0.03),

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
                          _showDialog(
                            title: listdialog[index]['title'],
                            labeltext: listdialog[index]['labeltext'],
                            titledialog: listdialog[index]['titledialog'],
                            descdialog: listdialog[index]['descdialog'],
                            validate: listdialog[index]['validate'],
                            Onsave: (value) {
                              listdialog[index]['Username'] = value;
                            },
                          );
                        } else if (index == 1) {
                          _showDialog(
                            title: listdialog[index]['title'],
                            labeltext: listdialog[index]['labeltext'],
                            titledialog: listdialog[index]['titledialog'],
                            descdialog: listdialog[index]['descdialog'],
                            validate: listdialog[index]['validate'],
                            Onsave: (value) {
                              listdialog[index]['Email'] = value;
                            },
                          );
                        } else if (index == 2) {
                          _showDialog(
                            title: listdialog[index]['title'],
                            labeltext: listdialog[index]['labeltext'],
                            titledialog: listdialog[index]['titledialog'],
                            descdialog: listdialog[index]['descdialog'],
                            validate: listdialog[index]['validate'],
                            Onsave: (value) {
                              listdialog[index]['Number'] = value;
                            },
                          );
                        } else if (index == 3) {
                          slideDialog.showSlideDialog(
                            context: context,
                            child: Container(
                              child: Column(
                                children: [
                                  Text(
                                    'Change Password',
                                    style: TextStyle(
                                      fontStyle: FontStyle.italic,
                                      fontSize:
                                          MediaQuery.sizeOf(context).width *
                                          0.05,
                                      fontFamily: 'italic',
                                      fontWeight: FontWeight.w900,
                                      color: const Color(0xFFF02C3C),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(
                                    height:
                                        MediaQuery.sizeOf(context).height *
                                        0.03,
                                  ),
                                  Container(
                                    margin: EdgeInsets.only(
                                      left:
                                          MediaQuery.sizeOf(context).width *
                                          0.05,
                                      right:
                                          MediaQuery.sizeOf(context).width *
                                          0.05,
                                    ),
                                    child: Form(
                                      key: _key,
                                      child: Column(
                                        children: [
                                          TextFormField(
                                            decoration: InputDecoration(
                                              labelText:
                                                  'Enter The Old Password',
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please Enter The old Password';
                                              }
                                              return null;
                                            },

                                            // Navigator.of(context).pop();
                                          ),
                                          SizedBox(height: height * 0.04),
                                          TextFormField(
                                            obscureText: true,
                                            decoration: InputDecoration(
                                              labelText:
                                                  'Enter The New Password',
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please Enter The New Password';
                                              }
                                              return null;
                                            },
                                            onChanged: (value) {
                                              password = value;
                                            },
                                          ),
                                          SizedBox(height: height * 0.04),
                                          TextFormField(
                                            obscureText: true,
                                            decoration: InputDecoration(
                                              labelText: 'Verify Password',
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(50),
                                              ),
                                            ),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please Verify Password';
                                              } else if (password != value) {
                                                return 'Passwords do not match';
                                              }
                                              return null;
                                            },
                                          ),
                                          SizedBox(height: height * 0.03),
                                        ],
                                      ),
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {
                                      if (_key.currentState!.validate()) {
                                        _key.currentState!.save();
                                        Navigator.of(context).pop();
                                        AwesomeDialog(
                                          context: context,
                                          dialogType: DialogType.success,
                                          animType: AnimType.rightSlide,
                                          title: 'Change Password',
                                          desc: 'Password changed successfully',
                                          btnCancelOnPress: () {},
                                          btnOkOnPress: () {},
                                        ).show();
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFF02C3C),
                                    ),
                                    child: const Text(
                                      'Save',
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }
                        if (index == 6) {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => const Login(),
                            ),
                            (routes) => false,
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
                            style: const TextStyle(fontWeight: FontWeight.w500),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                      height: height * 0.08,
                      width: width * 0.15,
                      child: Image.asset(
                        'images/contacts/—Pngtree—facebook social media icon_4235822.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.07,
                      width: width * 0.15,
                      child: Image.asset(
                        'images/contacts/—Pngtree—google internet icon vector_12256707.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(
                      height: height * 0.07,
                      width: width * 0.15,
                      child: Image.asset(
                        'images/contacts/—Pngtree—twitter social media round icon_8704823.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
