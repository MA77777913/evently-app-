import 'package:flutter/material.dart';
import 'package:space_app/space_flis/ScreenOne.dart';
import '../Tools/AppColors.dart';
import '../Tools/Images.dart';

class ZeroScreen extends StatelessWidget {
  const ZeroScreen({super.key});

  static const routoName = "zeroScreen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Positioned(
            top: -400,
            left: -300,
            child: Image(image: Images.main, width: 800),
          ),
          Positioned(
            left: 30,
            top: 400,
            child: Text(
              "Explore\nThe\nUniverse",
              style: TextStyle(
                color: AppColors.white,
                fontSize: 48,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ),

          Positioned(
            left: 25,
            right: 25,
            bottom: 30,
            child: SizedBox(
              height: 65,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ScreenOne()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffF44336),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                  elevation: 5,
                ),
                child: Row(
                  children: const [
                    SizedBox(width: 10),

                    Text(
                      "Explore",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    Spacer(),

                    Icon(Icons.arrow_forward, color: Colors.white, size: 30),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
