import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // ignore: non_constant_identifier_names
  late AnimationController animation_duration;
  late Animation<double> tween;
  @override
  void initState() {
    super.initState();
    animation_duration = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    tween = Tween<double>(begin: 0.5, end: 1).animate(
      CurvedAnimation(parent: animation_duration, curve: Curves.easeInOut),
    );

    animation_duration.forward();
  }

  @override
  void dispose() {
    animation_duration.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    @override
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 247, 113, 113),
              Color.fromARGB(255, 245, 53, 53),
            ],
          ),
        ),
        height: height,
        width: width,
        child: Stack(
          children: [
            Container(
              alignment: Alignment.topCenter,

              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.only(top: height * 0.05),
                    height: height * 0.4,
                    width: width * 0.4,
                    child: const Center(
                      child: Text(
                        'Foodgo',
                        style: TextStyle(fontFamily: 'italic', fontSize: 50),
                      ),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_double_arrow_left_sharp,
                    size: width * 00.2,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ],
              ),
            ),

            Positioned(
              top: height * 0.72,
              child: ScaleTransition(
                scale: tween,
                child: Image.asset('images/image 2.png'),
              ),
            ),
            Positioned(
              top: height * 0.81,
              left: width * 0.3,
              child: ScaleTransition(
                scale: tween,
                child: Image.asset('images/1.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
