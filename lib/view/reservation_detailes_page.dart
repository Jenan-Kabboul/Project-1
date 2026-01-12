import 'package:flutter/material.dart';
import 'package:project1/model/make_reservation_model.dart';
import 'package:project1/model/preview_reservation_model.dart';
import 'package:project1/service/make_reservation_service.dart';
import 'package:project1/view/confirm_booking_page.dart';

class ReservationDetailesPage extends StatelessWidget {
  final PreviewReservationModel preview;

  const ReservationDetailesPage({super.key, required this.preview});
  @override
  Widget build(BuildContext context) {
    double containerWidth = MediaQuery.of(context).size.width;
    double containerHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "Reservation Details Page",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 25),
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
            // الخلفية
            Container(
              width: containerWidth,
              height: containerHeight / 2,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(
                    "assets/images/photo_2025-05-26_17-51-01.jpg",
                  ),
                ),
              ),
            ),

            // الشريط العلوي مع الاسم والتقييم
            Positioned(
              top: 290,
              child: Container(
                width: containerWidth,
                height: 70,
                color: const Color.fromARGB(128, 251, 250, 218),
                child: const Padding(
                  padding: EdgeInsets.only(left: 20.0, bottom: 40),
                  child: Row(
                    children: [
                      Text(
                        "Tastio",
                        style: TextStyle(
                          fontFamily: "PlayfairDisplay",
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: 160),
                      Row(
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.yellow,
                            size: 15,
                          ),
                          SizedBox(width: 2),
                          Text(
                            "4.9",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // البطاقة البيضاء مع تفاصيل الحجز
            Positioned(
              top: 355,
              child: Container(
                width: containerWidth,
                padding: const EdgeInsets.all(20),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Details Booking :",
                      style: TextStyle(
                        fontSize: 18,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(
                      width: 70,
                    ),
                    // const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.only(left: 150.0),
                      child: Text(
                        "Table Number : " +
                            preview.reservationDetails.tableNumber.toString(),
                        style: const TextStyle(
                          fontSize: 18,
                          fontFamily: "Cairo",
                          fontWeight: FontWeight.w400,
                          color: Color(0xEf436850),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // تفاصيل الحجز الرئيسية
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        // عدد الأشخاص
                        Column(
                          children: [
                            const Icon(
                              Icons.people_outline_outlined,
                              color: Color(0xEf436850),
                              size: 20,
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              "Number of\npersons",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              preview.reservationDetails.customerNumbers,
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
                            width: 45,
                            thickness: 2,
                            color: Colors.grey,
                          ),
                        ),

                        // وقت الحجز
                        Column(
                          children: [
                            const Icon(
                              Icons.schedule,
                              color: Color(0xEf436850),
                              size: 20,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "Book time",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontFamily: "Cairo",
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              preview.reservationDetails.time,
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
                            width: 45,
                            thickness: 2,
                            color: Colors.grey,
                          ),
                        ),

                        // تاريخ الحجز
                        Column(
                          children: [
                            const Icon(
                              Icons.calendar_month_rounded,
                              color: Color(0xEf436850),
                              size: 20,
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "Book date",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontFamily: "Cairo",
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              preview.reservationDetails.date,
                              style: const TextStyle(
                                fontSize: 16,
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // تعليق الحجز
                    // Text(
                    //   "Comment: ${preview.reservationDetails.comment ?? 'None'}",
                    //   style: const TextStyle(
                    //     fontSize: 16,
                    //     fontFamily: "Cairo",
                    //     fontWeight: FontWeight.w400,
                    //   ),
                    // ),

                    // أزرار الإلغاء والتأكيد
                    // Spacer(), // يحط مسافة ديناميكية بين الزرين

                    // زر التأكيد على اليمين

                    Padding(
                      padding: const EdgeInsets.only(left: 150.0),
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
                              try {
                                // تكوين الموديل من بيانات preview
                                final make = MakeReservationModel(
                                  reservation: Reservation(
                                    // id: null,
                                    date: preview.reservationDetails.date,
                                    time: preview.reservationDetails.time,
                                    customerNumbers: preview
                                        .reservationDetails.customerNumbers,
                                    tableId: preview.reservationDetails.tableId
                                        .toString(),
                                  ),
                                );

                                final response = await makeReservation(make);
                                // استدعاء الدالة
                                // await makeReservation(make);
                                final reservationId =
                                    response['reservation_id'];
                                final reservationData = response['reservation'];
                                final createdReservation = Reservation(
                                  id: reservationData['id'],
                                  date: reservationData['date'],
                                  time: reservationData['time'],
                                  customerNumbers:
                                      reservationData['customer_numbers'],
                                  tableId:
                                      reservationData['table_id'].toString(),
                                );
                                // لو نجح الطلب
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ConfirmBookingPage(
                                        make: MakeReservationModel(
                                            reservation: createdReservation),
                                        //?هاد الرقم و تبع التأكيد و الالغاء
                                        id: reservationId),
                                  ),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      "Failed to confirm reservation: \n"
                                      "Try Select new reservation ",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w400),
                                    ),
                                    backgroundColor: Colors.grey,
                                  ),
                                );
                              }
                            },
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Text(
                                  "     " + "Book Table",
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
