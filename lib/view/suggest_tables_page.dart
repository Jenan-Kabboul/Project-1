import 'package:flutter/material.dart';
import 'package:project1/model/preview_reservation_model.dart';
import 'package:project1/service/preview_reservation_service.dart';
import 'package:project1/service/suggest_tables_page_service.dart';
import 'package:project1/view/book_tables_page.dart';
import 'package:project1/view/reservation_detailes_page.dart';

class Tables extends StatelessWidget {
  const Tables({
    super.key,
    required this.date,
    required this.time,
    required this.numberOfPersons,
  });

  final DateTime date;
  final TimeOfDay time;
  final int numberOfPersons;

  @override
  Widget build(BuildContext context) {
    TextEditingController commentController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "Suggested Tables Page",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 26),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BookTablesPage(),
              ),
            );
          },
        ),
      ),
      body: FutureBuilder(
        future: suggesttables(date, time, numberOfPersons),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistake: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.tables.isEmpty) {
            return const Center(child: Text("No data found"));
          } else {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),

                /// بطاقة المعلومات الأساسية
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today,
                                  color: Color(0xEf436850)),
                              const SizedBox(width: 6),
                              Text(
                                "${date.toString().split(' ')[0]}",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Cairo",
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  color: Color(0xEf436850)),
                              const SizedBox(width: 6),
                              Text(
                                time.format(context),
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Cairo",
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              const Icon(Icons.people,
                                  color: Color(0xEf436850)),
                              const SizedBox(width: 6),
                              Text(
                                "$numberOfPersons",
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  fontFamily: "Cairo",
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),
                const Divider(),

                /// قائمة الطاولات
                Expanded(
                  child: ListView.builder(
                    itemCount: snapshot.data!.tables.length,
                    itemBuilder: (context, index) {
                      final table = snapshot.data!.tables[index];

                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        child: Container(
                          width: 80,
                          height: 80,
                          child: Card(
                            elevation: 10,
                            child: Row(
                              children: [
                                const SizedBox(width: 10),
                                Container(
                                  height: 80,
                                  width: 80,
                                  decoration: const BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(10)),
                                    image: DecorationImage(
                                      image: AssetImage(
                                          "assets/images/Picsart_25-08-18_18-04-47-538.png"),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const SizedBox(height: 10),
                                    Text(
                                      "Table Number: ${table.number}",
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w400,
                                        fontFamily: "Cairo",
                                        color: Color(0xEf436850),
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Text(
                                      "Seats: ${table.seats}",
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(70, 37),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    backgroundColor: const Color(0xEf436850),
                                  ),
                                  onPressed: () async {
                                    PreviewReservationModel preview =
                                        PreviewReservationModel(
                                      reservationDetails: ReservationDetails(
                                        date:
                                            "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}",
                                        time:
                                            "${time.hourOfPeriod}:${time.minute.toString().padLeft(2, '0')} ${time.period == DayPeriod.am ? 'AM' : 'PM'}",
                                        customerNumbers:
                                        numberOfPersons.toString(),
                                        tableId: table.id,
                                        tableNumber: table.number,
                                        tableSeats: table.seats,
                                        comment: commentController.text,
                                      ),
                                    );
                          
                                    try {
                                      await previewReservation(preview);
                          
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ReservationDetailesPage(
                                                  preview: preview),
                                        ),
                                      );
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              "Failed to preview reservation: $e"),
                                        ),
                                      );
                                    }
                                  },
                                  child: const Text(
                                    'Preview',
                                    style: TextStyle(
                                      fontFamily: 'AncizarSerif',
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }
}
