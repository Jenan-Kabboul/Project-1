import 'package:flutter/material.dart';
import 'package:project1/view/tranzation_pages.dart';

class LogoPage extends StatefulWidget {
  const LogoPage({super.key});

  @override
  State<LogoPage> createState() => _LogoPageState();
}

class _LogoPageState extends State<LogoPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;

  @override
  void initState() {
    super.initState();

    // إعداد الأنيميشن
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _offsetAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.5), // تبدأ من أسفل الشاشة
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));

    _controller.forward(); // يبدأ التحريك

    // بعد 3 ثواني يتم الانتقال لصفحة أخرى
    Future.delayed(const Duration(seconds: 4), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const TranzationPages()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color(0xffADBC9F),
      // backgroundColor: Colors.white,

    // backgroundColor:const Color.fromARGB(238, 194, 204, 185),
    // backgroundColor:const Color.fromARGB(237, 163, 169, 157),
   // backgroundColor:const Color.fromARGB(236, 184, 189, 180),
      body: Center(
        child: SlideTransition(
          position: _offsetAnimation,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/BackgroundEraser_٢٠٢٥٠٩١٤_١٧٥٩٣٣٨٨٨.png",
                height: 700,
                width: 700,
              ),
              const SizedBox(height: 10),
              // const Text(
              //   "Tastio",
              //   style: TextStyle(
              //     fontSize: 30,
              //     fontFamily: "PlayfairDisplay",
              //     color:  Color(0xEf436850),
              //     fontWeight: FontWeight.w800,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

 