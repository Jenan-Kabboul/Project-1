import 'package:flutter/material.dart';
import 'package:project1/service/cancelled_order_page_service.dart';

class CancelledOrdersPage extends StatelessWidget {
  const CancelledOrdersPage({super.key});

  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: FutureBuilder(
      future: getCancelledOrders(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("No Cancelled Orders Now"));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No Cancelled Orders Now"));
        } else {
          return Column(
            children: [
              // SizedBox(height: 10,),
              SizedBox(
                height: 470,
                child: ListView.separated(
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: 110,
                      child: Row(
                        children: [
                          Container(
                            margin: EdgeInsets.only(left: 30),
                            width: 85,
                            height: 85,
                            decoration: const BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(7)),
                              image: DecorationImage(
                                image: AssetImage("assets/images/1147931.png"),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  children: [
                                    // const SizedBox(
                                    //   width: 10,
                                    // ),
                                    Flexible(
                                      child: Text(
                                        snapshot.data![index].position +
                                            " Order",
                                        style: const TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 20,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 40,
                                    ),
                                    // Text(
                                    //   snapshot.data![index].canceled_at ??
                                    //       "N/A", // 👈 هيك ما رح يضرب لو null
                                    //   style: const TextStyle(
                                    //     fontFamily: 'AncizarSerif',
                                    //     fontSize: 14,
                                    //     color: Colors.black,
                                    //   ),
                                    // ),

                                    const SizedBox(width: 3),
                                    // Text(
                                    //   "7:00 pm",
                                    //   style: TextStyle(
                                    //     fontFamily: 'AncizarSerif',
                                    //     fontSize: 14,
                                    //     color: Colors.black,
                                    //   ),
                                    // ),
                                    const SizedBox(width: 10),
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
                                      width: 80,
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
                                Flexible(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10.0),
                                    child: Text(
                                      capitalizeFirstLetter(
                                              snapshot.data![index].status) +
                                          " Order",
                                      style: const TextStyle(
                                        fontFamily: 'AncizarSerif',
                                        fontSize: 18,
                                        color: Color(0xffD83A3A),
                                      ),
                                    ),
                                  ),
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
    ));
  }
}
