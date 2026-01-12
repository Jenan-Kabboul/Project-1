import 'package:flutter/material.dart';
import 'package:project1/view/log_in_page.dart';
import 'package:project1/view/splash_page.dart';

final PageController _controller = PageController();

class TranzationPages extends StatefulWidget {
  const TranzationPages({super.key});

  @override
  State<TranzationPages> createState() => _TranzationPagesState();
}

class _TranzationPagesState extends State<TranzationPages> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = [
      FirstPage(controller: _controller),
      SecondPage(controller: _controller),
      ThirdPage(controller: _controller),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfffdfdfd),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) => pages[index],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                pages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? const Color(0xff436850)
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class FirstPage extends StatelessWidget {
  final PageController controller;

  const FirstPage({super.key, required this.controller});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ClipRRect(
          //   borderRadius: BorderRadius.circular(20),
          child: Center(
            child: Image.asset(
              "assets/images/1000122177.png",
              fit: BoxFit.fill,
              width: double.infinity,
              height: 400,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          "Welcome to Tastio — where cravings meet satisfaction!",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "playfairDisplay",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff436850),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 40),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SplashPage()),
                  );
                },
                child: const Text("Skip", style: TextStyle(color: Colors.grey)),
              ),
            ),
            InkWell(
              onTap: () {
                controller.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Container(
                  width: 60,
                  height: 35,
                  decoration: const BoxDecoration(
                    color: Color(0xff436850),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: const Center(
                    child: Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class SecondPage extends StatelessWidget {
  final PageController controller;

  const SecondPage({super.key, required this.controller});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ClipRRect(
          //    borderRadius: BorderRadius.circular(20),
          child: Center(
            child: Image.asset(
              "assets/images/1000122176.png",
              fit: BoxFit.fill,
              width: double.infinity,
              height: 400,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          "Delicious local meals, \n" "just a tap away,",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "playfairDisplay",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff436850),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LogInPage()),
                    );
                  },
                  child:
                      const Text("Skip", style: TextStyle(color: Colors.grey)),
                ),
              ),
              InkWell(
                onTap: () {
                  controller.nextPage(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeInOut,
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Container(
                    width: 60,
                    height: 35,
                    decoration: const BoxDecoration(
                      color: Color(0xff436850),
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: const Center(
                      child: Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}

class ThirdPage extends StatelessWidget {
  final PageController controller;

  const ThirdPage({super.key, required this.controller});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ClipRRect(
          // borderRadius: BorderRadius.circular(20),
          child: Center(
            child: Image.asset(
              "assets/images/1000122106.png",
              fit: BoxFit.fill,
              width: double.infinity,
              height: 400,
            ),
          ),
        ),
        const SizedBox(height: 40),
        const Text(
          "Fast delivery, fresh flavors \n" " let’s eat 😋",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: "playfairDisplay",
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xff436850),
            height: 1.6,
          ),
        ),
        const SizedBox(height: 50),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SplashPage()),
                  );
                },
                child: const Text("Skip", style: TextStyle(color: Colors.grey)),
              ),
            ),
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SplashPage()),
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Container(
                  width: 80,
                  height: 35,
                  decoration: const BoxDecoration(
                    color: Color(0xff436850),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: const Center(
                    child: Text(
                      "Start now",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ],
    );
  }
}
