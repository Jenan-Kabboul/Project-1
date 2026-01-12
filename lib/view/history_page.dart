import 'package:flutter/material.dart';
import 'package:project1/view/active_orders_page.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:project1/view/cancelled_orders_page.dart';
import 'package:project1/view/completed_orders_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "History Page",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 30),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BottomNavbarPage(),
              ),
            );
          },
        ),
      ),
      body:  DefaultTabController(
        length: 3,
        child: Column(
          children: [
           const  TabBar(
              indicatorWeight: 3.0,
              labelPadding: EdgeInsets.symmetric(vertical: 7.0),
              dividerColor: Color(0xff436850),
              labelColor: Color(0xff436850),
              unselectedLabelColor: Colors.grey,
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(width: 3, color: Color(0xff436850)),
                insets: EdgeInsets.symmetric(horizontal: 50),
              ),
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              tabs: [
                Tab(text: "Active"),
                Tab(text: "Completed"),
                Tab(text: "Cancelled"),
              ],
            ),
            SizedBox(
              height: 470,
              child: TabBarView(
                children: [
                  ActiveOrdersPage(),
                  CompletedOrdersPage(),
                  CancelledOrdersPage(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}