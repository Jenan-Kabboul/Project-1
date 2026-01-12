import 'package:flutter/material.dart';
import 'package:project1/service/completed_order_page_service.dart';
import 'package:project1/view/bill_view_order_page.dart';
import 'package:project1/view/review_page.dart';

class CompletedOrdersPage extends StatelessWidget {
  CompletedOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getCompletedOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistak: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Completed Orders Now"));
          } else {
            return Column(
              children: [
                SizedBox(
                  height: 470,
                  child: ListView.separated(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, index) {
                      return SizedBox(
                        height: 120,
                        child: Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 10),
                              width: 75,
                              height: 75,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(7)),
                                image: DecorationImage(
                                  image: AssetImage("assets/images/order.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                // mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  const   SizedBox(height: 10,),
                                  Row(
                                    children: [
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Flexible(
                                        child: Text(
                                          snapshot.data![index].position +
                                              " Order",
                                          style: const TextStyle(
                                            fontFamily: 'AncizarSerif',
                                            fontSize: 19,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 15,
                                      ),
                                      Text(
                                        snapshot.data![index].confirmed_at,
                                        style: const TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),

                                      // Text(
                                      //   "7:00 pm",
                                      //   style: TextStyle(
                                      //     fontFamily: 'AncizarSerif',
                                      //     fontSize: 14,
                                      //     color: Colors.black,
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Flexible(
                                        child: Text(
                                          snapshot.data![index].total_price,
                                          style: const TextStyle(
                                            fontFamily: 'AncizarSerif',
                                            fontSize: 16,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      const Icon(size: 14, Icons.attach_money),
                                      const SizedBox(
                                        width: 100,
                                      ),
                                      Text(
                                        snapshot.data![index].items_count
                                                .toString() +
                                            " Items",
                                        style: const TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 5),
                                  Row(
                                    children: [
                                      // const SizedBox(
                                      //   width: 10,
                                      // ),
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          minimumSize: const Size(110, 27),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                          backgroundColor: Color(0xEf436850),
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ReviewPage(id: snapshot.data![index].order_id,)));
                                        },
                                        child: const Text(
                                          'leave a review',
                                          style: TextStyle(
                                              fontFamily: 'AncizarSerif',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 16,
                                              color: Colors.white),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 20,
                                      ),
                                      OutlinedButton(
                                          style: OutlinedButton.styleFrom(
                                              minimumSize: const Size(110, 27),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8),
                                              overlayColor:
                                                  const Color(0xffADBC9F),
                                              side: const BorderSide(
                                                color: Color(0xEf436850),
                                              )),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    BillViewOrderPage(
                                                        id: snapshot
                                                            .data![index]
                                                            .order_id),
                                              ),
                                            );
                                          },
                                          child: const Text(
                                            'view order',
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontFamily: 'AncizarSerif',
                                                color: Color(0xff436850)),
                                          )),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    separatorBuilder: (context, index) => const Divider(
                      color: Color(0xEf436850),
                      thickness: 2,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ),
                )
              ],
            );
          }
        },
      ),
    );
  }
}
