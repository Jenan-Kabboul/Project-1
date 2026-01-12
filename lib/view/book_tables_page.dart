import 'package:flutter/material.dart';
import 'package:project1/model/suggest_tables_page_model.dart';
import 'package:project1/service/suggest_tables_page_service.dart';
import 'package:project1/view/bottom_navbar_page.dart';

import 'package:project1/view/suggest_tables_page.dart';
import 'package:project1/view/your_reservation_page.dart';

class BookTablesPage extends StatefulWidget {
  const BookTablesPage({super.key});

  @override
  State<BookTablesPage> createState() => _BookTablesPageState();
}

class _BookTablesPageState extends State<BookTablesPage> {
  DateTime date = DateTime.now();
  TimeOfDay time = TimeOfDay.now();
  String monthName(int month) {
    const List<String> months = [
      "",
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December"
    ];
    return months[month];
  }

  int numberOfPersons = 1;

  void increment() {
    setState(() {
      numberOfPersons++;
    });
  }

  void decrement() {
    setState(() {
      if (numberOfPersons > 1) {
        // لا نسمح بأن يكون العدد أقل من 0
        numberOfPersons--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double containerwidth = MediaQuery.of(context).size.width;
    double containerheight = MediaQuery.of(context).size.height;
    return Scaffold(
      //backgroundColor: Color.fromARGB(172, 251, 250, 218),
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15.0),
            child: IconButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) {
                      return const YourReservationPage();
                    },
                  ));
                },
                icon: const Icon(Icons.calendar_month)),
          ),
        ],
        backgroundColor:const Color(0xEf436850),
        iconTheme: const IconThemeData(
          color: Colors.white,
          size: 30,
        ),
        title: const Text(
          "Booking Page",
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
                builder: (context) => const BottomNavbarPage(),
              ),
            );
          },
        ),
      ),
      // drawer: const Drawer(
      //   backgroundColor: Color(0xEfADBC9F),
      //   surfaceTintColor: Colors.grey,
      // ),
      body: SizedBox(
        height: 900,
        //  width: 500,
        child: Stack(
          children: [
            Positioned(
              // left: 10,
              child: Container(
                width: containerwidth / 1,
                height: containerheight / 2.7,
                decoration: const BoxDecoration(
                    // borderRadius: BorderRadius.all(Radius.circular(20)),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(
                            "assets/images/photo_2025-05-26_17-51-01.jpg"))),
              ),
            ),
            Positioned(
              top: 185,
              child: Container(
                width: containerwidth,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(128, 251, 250, 218),
                  // borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20.0),
                      child: Text(
                        "Tastio",
                        style: TextStyle(
                            fontFamily: "PlayfairDisplay",
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color: Colors.white),
                      ),
                    ),
                    SizedBox(
                      height: 3,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 20,
                        ),
                        Icon(
                          Icons.phone_android,
                          size: 17,
                          color: Color(0xEf436850),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "095345174",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600),
                        ),
                        SizedBox(
                          width: 150,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              width: 4,
                            ),
                            Icon(
                              Icons.star,
                              color: Colors.yellow,
                              size: 15,
                            ),
                            SizedBox(
                              width: 2,
                            ),
                            Text(
                              "4.9",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600),
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 3,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 20,
                        ),
                        Icon(
                          Icons.access_time_rounded,
                          size: 17,
                          color: Color(0xEf436850),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          "Open at 6 AM",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              //   left: 50,
              // right: 50,
              top: 250,
              child: Container(
                height: 400,
                width: containerwidth,
                decoration: const BoxDecoration(
                    // color: Color.fromARGB(172, 251, 250, 218),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 20.0, top: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10,),
                      const Text(
                        "Details :",
                        style: TextStyle(
                          fontFamily: "Cairo",
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xEf436850),
                          // Color.fromARGB(255, 175, 191, 55),
                        ),
                      ),
                      const Padding(
                        padding:  EdgeInsets.only(left: 15.0),
                        child:  Text(
                          "Your reservation will be canceled,\n"
                          "if not confirmed within 20 minutes\n"
                          "by pressing the (arrived) button in\n "
                          "the calendar icon.",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Row(
                        children: [
                          const Text(
                            "Number of persons :",
                            style: TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xEf436850),
                            ),
                          ),
                          const SizedBox(
                            width: 30,
                          ),
                          InkWell(
                            onTap: () {
                              increment(); // هون بتحط الأكشن
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: const Color(
                                    0xEf436850), // الأخضر الزيتوني (نفس لون الصورة تقريبا)
                                borderRadius:
                                    BorderRadius.circular(10), // زوايا مدورة
                                border: Border.all(
                                  color: Colors.black, // لون الحدود أسود
                                  width: 2, // سماكة الحدود
                                ),
                              ),
                              child: const Icon(
                                Icons.add,
                                color: Colors.white, // لون إشارة +
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Text(
                            "$numberOfPersons",
                            style: const TextStyle(fontSize: 20),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          InkWell(
                            onTap: () {
                              decrement();
                            },
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: const Color(
                                    0xEf436850), // الأخضر الزيتوني (نفس لون الصورة تقريبا)
                                borderRadius:
                                    BorderRadius.circular(10), // زوايا مدورة
                                border: Border.all(
                                  color: Colors.black, // لون الحدود أسود
                                  width: 2, // سماكة الحدود
                                ),
                              ),
                              child: const Icon(
                                Icons.remove,
                                color: Colors.white, // لون إشارة +
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      Row(
                        children: [
                          const Text(
                            "Pick a Date :",
                            style: TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xEf436850),
                            ),
                          ),
                          const SizedBox(
                            width: 100,
                          ),
                          Text(
                            "${date.day}/${date.month}/${date.year}",
                            // "${date.day}/${monthName(date.month)}/${date.year}",
                            style: const TextStyle(fontSize: 16),
                          ),
                          IconButton(
                            onPressed: () async {
                              DateTime? newDate = await showDatePicker(
                                context: context,
                                initialDate: date,
                                firstDate: DateTime(2024),
                                lastDate: DateTime(2100),
                                builder: (context, child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: const ColorScheme.light(
                                        primary: Color(0xFF436850),
                                        onPrimary: Colors.white,
                                        onSurface: Colors.black,
                                      ),
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              const Color(0xFF436850),
                                        ),
                                      ),
                                    ),
                                    child: child!,
                                  );
                                },
                              );

                              if (newDate != null) {
                                setState(() {
                                  date = newDate;
                                });
                              }
                            },
                            icon: const Icon(Icons.arrow_forward_ios),
                          ),
                        ],
                      ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      Row(
                        children: [
                          const Text(
                            "Pick a Time :",
                            style: TextStyle(
                              fontFamily: "Cairo",
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0xEf436850),
                            ),
                          ),
                          const SizedBox(
                            width: 100,
                          ),
                          Text(
                            '${time.hour} : ${time.minute}',
                            style: const TextStyle(fontSize: 16),
                          ),
                          IconButton(
                            onPressed: () async {
                              TimeOfDay? newTime = await showTimePicker(
                                context: context,
                                initialTime: time,
                                builder: (BuildContext context, Widget? child) {
                                  return Theme(
                                    data: Theme.of(context).copyWith(
                                      colorScheme: const ColorScheme.light(
                                        primary: Color(0xFF436850),
                                        onPrimary: Colors.white,
                                        onSurface: Colors.black,
                                      ),
                                      textButtonTheme: TextButtonThemeData(
                                        style: TextButton.styleFrom(
                                          foregroundColor:
                                              const Color(0xFF436850),
                                        ),
                                      ),
                                    ),
                                    child: Builder(
                                      builder: (context) {
                                        return MediaQuery(
                                          data: MediaQuery.of(context).copyWith(
                                              alwaysUse24HourFormat: false),
                                          child: child!,
                                        );
                                      },
                                    ),
                                  );
                                },
                              );

                              if (newTime == null) return;

                              setState(() {
                                time = newTime;
                              });
                            },
                            icon: const Icon(Icons.arrow_forward_ios),
                          ),
                        ],
                      ),
                      // const SizedBox(
                      //   height: 10,
                      // ),
                      Padding(
                        padding: const EdgeInsets.only(left: 100.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(100, 30),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                backgroundColor: const Color(0xEf436850),
                              ),
                              onPressed: () async {
                                // ندمج التاريخ والوقت مع بعض
                                final selectedDateTime = DateTime(
                                  date.year,
                                  date.month,
                                  date.day,
                                  time.hour,
                                  time.minute,
                                );

                                final now = DateTime.now();

                                // الشرط: إذا الوقت أقدم من الآن
                                if (selectedDateTime.isBefore(now)) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        " Please select a future date and time for booking",
                                        style: TextStyle(
                                            fontSize: 16,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      backgroundColor: Colors.grey,
                                    ),
                                  );
                                  return;
                                }

                                SuggestTablesPageModel response =
                                    await suggesttables(
                                        date, time, numberOfPersons);

                                if (response.tables.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text(
                                            'No available tables for selected criteria')),
                                  );
                                } else {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Tables(
                                        date: date,
                                        time: time,
                                        numberOfPersons: numberOfPersons,
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: const Text(
                                'View Tables',
                                style: TextStyle(
                                    fontFamily: 'AncizarSerif',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15,
                                    color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

