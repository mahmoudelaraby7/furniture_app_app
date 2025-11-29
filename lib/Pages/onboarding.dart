import 'package:flutter/material.dart';
import 'package:furnitue_app/Pages/home_page.dart' show HomePage;
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea( // يحمي الصورة من status bar
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: size.width, // عرض الشاشة كامل
                height: size.height * 0.7, // تقريبًا 40% من ارتفاع الشاشة
                child: Image.asset(
                  'assets/onboarding.png',
                  fit: BoxFit.cover, // يملأ الصندوق مع الحفاظ على نسبة الصورة
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(23),
                    Text(
                      'Enjoy Your Online\nShopping.',
                      style: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Color(0xff243B31),
                        ),
                      ),
                    ),
                    Gap(10),
                    Text(
                      'Browse through all categories and shop the best furniture\nfor your dream house',
                      style: GoogleFonts.inter(
                        textStyle: TextStyle(fontSize: 13, color: Color(0xff243B31)),
                      ),
                    ),
                    Gap(25),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (c) => HomePage()),
                          );
                        },
                        child: Container(
                          width: double.infinity,
                          height: 54,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: Color(0xff2C4939),
                          ),
                          child: Center(
                            child: Text(
                              'Get Started',
                              style: TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Gap(20),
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
