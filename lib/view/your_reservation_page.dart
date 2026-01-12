import 'package:flutter/material.dart';
import 'package:project1/view/book_tables_page.dart';
import 'package:project1/view/get_arrived_reservation_page.dart';
import 'package:project1/view/get_canceled_reservation_page.dart';
import 'package:project1/view/get_completed_reservation_page.dart';
import 'package:project1/view/get_confirm_reservation_page.dart';

class YourReservationPage extends StatefulWidget {
  const YourReservationPage({super.key});

  @override
  State<YourReservationPage> createState() => _YourReservationPageState();
}

class _YourReservationPageState extends State<YourReservationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "Your Reservation Page",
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
                builder: (context) => BookTablesPage(),
              ),
            );
          },
        ),
      ),
      body:const   DefaultTabController(
        length: 4,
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
                Tab(text: "Confirmed"),
                Tab(text: "Arrived"),
                Tab(text: "Completed"),
                Tab(text: "Cancelled"),
              ],
            ),
            SizedBox(
              height: 470,
              child: TabBarView(
                children: [
                  GetConfirmReservationPage(),
                  GetArrivedReservationPage(),
                  GetCompletedReservationPage(),
                  GetCanceledReservationPage(),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}