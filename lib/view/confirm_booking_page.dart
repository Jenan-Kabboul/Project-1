import 'package:flutter/material.dart';
import 'package:project1/model/make_reservation_model.dart';
import 'package:project1/service/confirm_booking_service.dart';
import 'package:project1/service/delete_booking_service.dart';
import 'package:project1/view/your_reservation_page.dart';

class ConfirmBookingPage extends StatelessWidget {
  final MakeReservationModel make;
  const ConfirmBookingPage({super.key, required this.make, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    double containerwidth = MediaQuery.of(context).size.width;
    double containerheight = MediaQuery.of(context).size.height;
    // double screenwidth = MediaQuery.of(context).size.width;
    // double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEF436850),
        title: const Text(
          "Confirm Booking Page",
          style: TextStyle(
            fontFamily: 'AncizarSerif',
            color: Colors.white,
            fontSize: 25,
          ),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SizedBox(
        height: 900,
        child: Stack(
          children: [
            Positioned(
              child: Container(
                width: containerwidth / 1,
                height: containerheight / 2,
                // width: containerwidth / 1,
                // height: containerheight / 1.75,
                decoration: const BoxDecoration(
                    // borderRadius: BorderRadius.all(Radius.circular(20)),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: AssetImage(
                            "assets/images/photo_2025-05-26_17-51-01.jpg"))),
              ),
            ),
            Positioned(
              top: 290,
              child: Container(
                width: containerwidth,
                height: 70,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(128, 251, 250, 218),
                  // borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    //  crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 20, bottom: 30),
                        child: Text(
                          "Tastio",
                          style: TextStyle(
                              fontFamily: "PlayfairDisplay",
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              color: Colors.white),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 150, bottom: 40.0),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.center,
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
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500),
                            )
                          ],
                        ),
                      ),
                    ]),
              ),
            ),
            Positioned(
              top: 355,
              child: Container(
                height: 300,
                width: containerwidth,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.all(Radius.circular(0))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 20.0),
                      child: Text(
                        "Reservation info : ",
                        style: TextStyle(
                            //  color: Color(0xEf436850),
                            fontSize: 18,
                            fontFamily: "Cairo",
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(children: [
                      const SizedBox(
                        width: 15,
                      ),
                      Column(
                        children: [
                          const Icon(
                            Icons.people_outline_outlined,
                            color: Color(0xEf436850),
                            size: 20,
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                          const Text(
                            "Number of \n" "   persone",
                            style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Text(
                            make.reservation.customerNumbers,
                            // preview.reservationDetails.customerNumbers,
                            style: const TextStyle(
                              fontSize: 16,
                              fontFamily: "Cairo",
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 100, // حدد ارتفاع مناسب
                        child: VerticalDivider(
                          width: 50,
                          thickness: 2,
                          color: Colors.grey,
                        ),
                      ),
                      Column(
                        children: [
                          const Icon(
                            Icons.schedule,
                            color: Color(0xEf436850),
                            size: 20,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            "Book time",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontFamily: "Cairo",
                              //fontWeight: FontWeight.w300
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Text(
                            make.reservation.time,
                            style: const TextStyle(
                                //  color: Colors.white,
                                fontSize: 16,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 100, // حدد ارتفاع مناسب
                        child: VerticalDivider(
                          width: 50,
                          thickness: 2,
                          color: Colors.grey,
                        ),
                      ),
                      Column(
                        children: [
                          const Icon(
                            Icons.calendar_month_rounded,
                            color: Color(0xEf436850),
                            size: 20,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const Text(
                            "Book date",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontFamily: "Cairo",
                              //fontWeight: FontWeight.w300
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Text(
                            make.reservation.date,
                            style: const TextStyle(
                                //  color: Colors.white,
                                fontSize: 16,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ]),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      children: [
                        // زر الإلغاء على اليسار
                        Padding(
                          padding: const EdgeInsets.only(left: 20.0),
                          child: Stack(
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 10,
                                  shape: ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  minimumSize: const Size(117, 37),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  backgroundColor:
                                      const Color.fromARGB(197, 17, 94, 44),
                                ),
                                onPressed: () async {
                                  bool status = await deletbooking(id);
                                  if (status) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content:
                                          Text("Booking Canceled successfully"),
                                      backgroundColor: Colors.green,
                                    ));
                                    // Navigator.pushReplacement(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //       builder: (context) => BottomNavbarPage(),
                                    //     ));
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text("Canceled Booking Failed"),
                                      backgroundColor: Colors.red,
                                    ));
                                  }
                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //       builder: (context) => HomePage(),
                                  //     ));
                                },
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.arrow_back,
                                        color: Colors.white, size: 20),
                                    SizedBox(width: 5),
                                    Text(
                                      "Cancel",
                                      style: TextStyle(
                                          fontSize: 16, color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              Positioned(
                                left: -8,
                                top: 0,
                                child: Container(
                                  height: 50,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(22)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Spacer(), // يحط مسافة ديناميكية بين الزرين

                        // زر التأكيد على اليمين
                        Padding(
                          padding: const EdgeInsets.only(right: 22.0),
                          child: Stack(
                            children: [
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  elevation: 30,
                                  shape: ContinuousRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  minimumSize: const Size(120, 37),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 15, vertical: 8),
                                  backgroundColor:
                                      const Color.fromARGB(197, 17, 94, 44),
                                ),
                                onPressed: () async {
                                  bool status = await confirmbooking(id);
                                  if (status) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text(
                                          "Booking Confirmed successfully"),
                                      backgroundColor: Colors.green,
                                    ));
                                    Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              YourReservationPage(),
                                        ));
                                  } else {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content: Text("Booking Confirmed Failed"),
                                      backgroundColor: Colors.red,
                                    ));
                                  }
                                  // Navigator.push(
                                  //     context,
                                  //     MaterialPageRoute(
                                  //       builder: (context) => HomePage(),
                                  //     ));
                                },
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text(
                                      "  Confirm Booking",
                                      style: TextStyle(
                                          fontSize: 16, color: Colors.white),
                                    ),
                                    SizedBox(width: 5),
                                    Icon(Icons.arrow_forward,
                                        color: Colors.white, size: 20),
                                  ],
                                ),
                              ),
                              Positioned(
                                left: -9,
                                top: 0,
                                child: Container(
                                  height: 50,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(22)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




  // Padding(
  //                         padding: EdgeInsets.only(left: 50.0),
  //                         child: Column(
  //                           crossAxisAlignment: CrossAxisAlignment.start,
  //                           children: [
  //                             Row(
  //                               children: [
  //                                 Icon(
  //                                   Icons.people_outline_outlined,
  //                                   color: Color(0xEf436850),
  //                                 ),
  //                                 SizedBox(
  //                                   width: 7,
  //                                 ),
  //                                 Text(
  //                                   "Number of persone",
  //                                   style: TextStyle(
  //                                     color: Color(0xEf436850),
  //                                     fontSize: 15,
  //                                     fontFamily: "Cairo",
  //                                     //fontWeight: FontWeight.w300
  //                                   ),
  //                                 )
  //                               ],
  //                             ),
  //                             Row(
  //                               children: [
  //                                 Text(
  //                                   "7 People",
  //                                   style: TextStyle(
  //                                       //  color: Colors.white,
  //                                       fontSize: 15,
  //                                       fontFamily: "Cairo",
  //                                       fontWeight: FontWeight.w400),
  //                                 )
  //                               ],
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                       SizedBox(
  //                         width: 40,
  //                       ),
  //                       Padding(
  //                         padding: EdgeInsets.only(left: 50.0),
  //                         child: Column(
  //                           children: [
  //                             Row(
  //                               children: [
  //                                 Icon(
  //                                   Icons.access_time_filled,
  //                                   color: Color(0xEf436850),
  //                                 ),
  //                                 SizedBox(
  //                                   width: 7,
  //                                 ),
  //                                 Text(
  //                                   "Time",
  //                                   style: TextStyle(
  //                                     color: Color(0xEf436850),
  //                                     fontSize: 15,
  //                                     fontFamily: "Cairo",
  //                                     //fontWeight: FontWeight.w300
  //                                   ),
  //                                 )
  //                               ],
  //                             ),
  //                             Padding(
  //                               padding: EdgeInsets.only(left: 30.0),
  //                               child: Text(
  //                                 "7:00 Am",
  //                                 style: TextStyle(
  //                                     //  color: Colors.white,
  //                                     fontSize: 15,
  //                                     fontFamily: "Cairo",
  //                                     fontWeight: FontWeight.w400),
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(
  //                     height: 30,
  //                   ),
  //                   const Padding(
  //                     padding: EdgeInsets.only(left: 50.0),
  //                     child: Column(
  //                       children: [
  //                         Row(
  //                           children: [
  //                             Icon(
  //                               Icons.calendar_month_rounded,
  //                               color: Color(0xEf436850),
  //                             ),
  //                             SizedBox(
  //                               width: 7,
  //                             ),
  //                             Text(
  //                               "Date",
  //                               style: TextStyle(
  //                                 color: Color(0xEf436850),
  //                                 fontSize: 15,
  //                                 fontFamily: "Cairo",
  //                                 //fontWeight: FontWeight.w300
  //                               ),
  //                             )
  //                           ],
  //                         ),
  //                         Row(
  //                           children: [
  //                             SizedBox(
  //                               width: 7,
  //                             ),
  //                             Text(
  //                               "8/December/2024",
  //                               style: TextStyle(
  //                                   //  color: Colors.white,
  //                                   fontSize: 15,
  //                                   fontFamily: "Cairo",
  //                                   fontWeight: FontWeight.w400),
  //                             )
  //                           ],
  //                         ),
  //                       ],
  //                     ),
  //                   ),