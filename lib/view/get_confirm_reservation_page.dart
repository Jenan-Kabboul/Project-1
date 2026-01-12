import 'package:flutter/material.dart';
import 'package:project1/service/get_confirm_reservation_service.dart';
import 'package:project1/service/make_it_arrived_service.dart';


class GetConfirmReservationPage extends StatefulWidget {
  const GetConfirmReservationPage({super.key});

  @override
  State<GetConfirmReservationPage> createState() =>
      _GetConfirmReservationPageState();
}

class _GetConfirmReservationPageState extends State<GetConfirmReservationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      // appBar: AppBar(
      //   backgroundColor: const Color(0xFF436850),
      //   title: const Text(
      //     "Active Reservations",
      //     style: TextStyle(fontWeight: FontWeight.w600),
      //   ),
      //   centerTitle: true,
      // ),
      body: FutureBuilder(
        future: getconfirmreservation(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistake: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Reservations Now"));
          } else {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  const Text(
                    "⏳ Duration of Reservation : 20 min",
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF436850)),
                  ),
                  const SizedBox(height: 15),
                  Expanded(
                    child: ListView.separated(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final reservation = snapshot.data![index];
                        return Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // صورة الطاولة أو ديكور
                                Container(
                                  width: 85,
                                  height: 85,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    image: const DecorationImage(
                                      image: AssetImage(
                                          "assets/images/Picsart_25-08-20_01-29-32-365.png"),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                // التفاصيل
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Table : ${reservation.table.number}",
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black87),
                                          ),
                                          Text(
                                            reservation.date,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "Seats : ${reservation.customer_numbers}",
                                            style: const TextStyle(
                                                fontSize: 16,
                                                color: Colors.black87),
                                          ),
                                          Text(
                                            reservation.time,
                                            style: const TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            reservation.status,
                                            style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF436850)),
                                          ),
                                          ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              minimumSize: const Size(
                                                  60, 25), // تم تصغير الحجم
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8,
                                                      vertical: 4),
                                              backgroundColor:
                                                  const Color(0xFF436850),
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10)),
                                            ),
                                            onPressed: () async {
                                              bool status = await makeitarrived(
                                                  reservation.id);
                                              if (status) {
                                                setState(() {});
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                        const SnackBar(
                                                  content: Text(
                                                      "Mak it arrived successfully"),
                                                  backgroundColor: Colors.green,
                                                ));
                                                // Navigator.pushReplacement(
                                                //     context,
                                                //     MaterialPageRoute(
                                                //       builder: (context) =>
                                                //           GetArrivedReservationPage(),
                                                //     ));
                                              } else {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                        const SnackBar(
                                                  content: Text(
                                                      "Make it arrived failed"),
                                                  backgroundColor: Colors.red,
                                                ));
                                              }
                                            },
                                            child: const Text(
                                              'arrived',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      // Text(
                                      //   "Duration RS : ${reservation.duration} min",
                                      //   style: const TextStyle(
                                      //       fontSize: 14,
                                      //       color: Color(0xFF436850),
                                      //       fontWeight: FontWeight.w500),
                                      // ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                    ),
                  )
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
