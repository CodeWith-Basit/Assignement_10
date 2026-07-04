import 'package:assignment_10/Screens/homeScreen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7924A),
      body: Stack(
        children: [
          Positioned(
            top: 55,
            left: 30,
            child: Row(
              children: [
                Column(
                  children: [
                    Text(
                      "Home",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 35,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "For Pet",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 35,
                      ),
                    ),
                  ],
                ),
                Image.asset(
                  "assets/images/icon1.png",
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ),

          Positioned(
            top: -205,
            bottom: 0,
            right: 25,
            left: 25,
            child: Image.asset("assets/images/banner.png"),
          ),
          Positioned(
            left: -100,
            right: -100,
            bottom: -180,
            child: Container(
              width: 600,
              height: 600,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
          Positioned(
            bottom: 130,
            left: 50,
            right: 30,
            child: Column(
              children: [
                Text(
                  "Take Care of Your\n      Lovely Pet",
                  style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),

                Text.rich(
                  TextSpan(
                    text: 'Make your bonding relationship\n        between ',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                    children: <InlineSpan>[
                      TextSpan(
                        text: 'pets & humans.',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xffF7924A),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Homescreen()),
                    );
                  },
                  child: Container(
                    height: 60,
                    width: 280,
                    decoration: BoxDecoration(
                      color: Color(0xffF7924A),
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              color: Color(0xffF7924A),
                              size: 25,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 55.0),
                          child: Text(
                            "Get Started",
                            style: TextStyle(fontSize: 25, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
