import 'package:flutter/material.dart';
import 'package:project1/view/book_tables_page.dart';
import 'package:project1/view/history_page.dart';
import 'package:project1/view/home_page.dart';
import 'package:project1/view/orders_page.dart';
import 'package:project1/view/profile_page.dart';

class BottomNavbarPage extends StatefulWidget {
  const BottomNavbarPage({super.key});

  @override
  State<BottomNavbarPage> createState() => _BottomNavbarPageState();
}

class _BottomNavbarPageState extends State<BottomNavbarPage> {
  int tabsindex = 0;

  List<Widget> pages = [
    const HomePage(),
    const OrdersPage(),
    const BookTablesPage(),
    const HistoryPage(),
    const ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[tabsindex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: tabsindex,
          onTap: (index) {
            setState(() {
              tabsindex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color(0xFF436850),
          selectedItemColor: const Color(0xefADBC9F), // تغيير اللون هنا
          unselectedItemColor: Colors.white.withOpacity(0.7),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal),
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, 
                  color: tabsindex == 0 ? const Color(0xefADBC9F) : Colors.white.withOpacity(0.7)),
              activeIcon: const Icon(Icons.home, color: Color(0xefADBC9F)),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long_outlined, 
                  color: tabsindex == 1 ? const Color(0xefADBC9F) : Colors.white.withOpacity(0.7)),
              activeIcon: const Icon(Icons.receipt_long, color: Color(0xefADBC9F)),
              label: "Orders",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.table_restaurant_outlined, 
                  color: tabsindex == 2 ? const Color(0xefADBC9F) : Colors.white.withOpacity(0.7)),
              activeIcon: const Icon(Icons.table_restaurant, color: Color(0xefADBC9F)),
              label: "Booking",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_outlined, 
                  color: tabsindex == 3 ? const Color(0xefADBC9F) : Colors.white.withOpacity(0.7)),
              activeIcon: const Icon(Icons.history, color: Color(0xefADBC9F)),
              label: "History",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline, 
                  color: tabsindex == 4 ? const Color(0xefADBC9F) : Colors.white.withOpacity(0.7)),
              activeIcon: const Icon(Icons.person, color: Color(0xefADBC9F)),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}