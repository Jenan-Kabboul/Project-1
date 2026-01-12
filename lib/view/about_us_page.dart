import 'package:flutter/material.dart';

class About_us_page extends StatelessWidget {
  const About_us_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xEf436850),
        body: Column(
          children: [
            AppBar(
              backgroundColor: Colors.white,
              elevation: 2,
              shadowColor: Color(0xEf436850),
              title: const Text(
                'About us',
                style: TextStyle(
                    color: Color(0xEf436850), fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Card(
                elevation: 3,
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Padding(
                    padding: EdgeInsets.all(15),
                    child: SizedBox(
                      child: Text(
                      "",
                          style: TextStyle(
                            color: Color(0xEf436850),
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          )),
                    )),
              ),
            )
          ],
        ));
  }
}
