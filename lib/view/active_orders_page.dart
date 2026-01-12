import 'package:flutter/material.dart';
import 'package:project1/service/active_order_page_service.dart';

class ActiveOrdersPage extends StatelessWidget {
  const ActiveOrdersPage({super.key });
  // final String id;

  String capitalizeFirstLetter(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getActiveOrders(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistak: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Orders Now"));
          } else {
            return Column(
              children: [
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
                              margin: EdgeInsets.only(left: 10),
                              width: 75,
                              height: 75,
                              decoration: const BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(7)),
                                image: DecorationImage(
                                  image:
                                      AssetImage("assets/images/3246722.png"),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                               const   SizedBox(height: 3,),
                                  Row(
                                    children: [
                                      
                                      Flexible(
                                        child: Text(
                                          snapshot.data![index].position +
                                              " Order",
                                          style: const TextStyle(
                                            fontFamily: 'AncizarSerif',
                                            fontSize: 18,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 25,
                                      ),
                                      Text(
                                        snapshot.data![index].confirmed_at,
                                        style: const TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 14,
                                          color: Colors.black,
                                        ),
                                      ),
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
                                      // const SizedBox(
                                      //   width: 10,
                                      // ),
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
                                        width: 125,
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
                                    child: Text(
                                      "In " +
                                          capitalizeFirstLetter(
                                              snapshot.data![index].status),
                                      style: const TextStyle(
                                        fontFamily: 'AncizarSerif',
                                        fontSize: 18,
                                        color: Color(0xEf436850),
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
      ),
    );
  }
}
