import 'package:flutter/material.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/service/delete_all_order_service.dart';
import 'package:project1/service/orders_page_service.dart';
import 'package:project1/service/remove_order_item_service.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:project1/view/qr_code_page.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      backgroundColor: const Color(0xff436850),
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "My Orders Page",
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
                builder: (context) => BottomNavbarPage(),
              ),
            );
          },
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(30)),
        ),
        child: Column(
          children: [
            Expanded(
              child: FutureBuilder(
                future: getMyOrder(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                        child: Text("There is a mistake: ${snapshot.error}"));
                  } else if (!snapshot.hasData) {
                    return const Center(child: Text("No Orders  Now"));
                  } else {
                    final order = snapshot.data!.order.id;
                    return ListView.builder(
                      itemCount: snapshot.data!.order.orderItems.length,
                      padding: const EdgeInsets.all(8),
                      itemBuilder: (context, index) {
                        final item = snapshot.data!.order.orderItems[index];
                        return SizedBox(
                          height: 120,
                          child: Stack(
                            children: [
                              Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                elevation: 10,
                                shadowColor: const Color(0xff436850),
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                      right: 70, left: 10), // مساحة للأزرار
                                  child: Row(
                                    children: [
                                      Card(
                                        shape: const BeveledRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(10))),
                                        elevation: 20,
                                        shadowColor: const Color(0xEf436850),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                              10), // نفس نصف قطر Card
                                          child: Image.network(
                                            Uri.encodeFull(
                                                "${ApiConstants.photoUrl}${snapshot.data!.order.orderItems[index].menuItem.itemImage.replaceAll("\\", "/").replaceFirst("public/", "")}"),
                                            width: 95,
                                            height: 95,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                              return Image.asset(
                                                "assets/images/عصير برتقال طبيعي.jpg",
                                                width: 95,
                                                height: 95,
                                                fit: BoxFit.cover,
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 15),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.menuItem.name,
                                            style: const TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(height: 3),
                                          Row(
                                            children: [
                                              Text(
                                                item.quantity.toString(),
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 15,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                              const SizedBox(width: 3),
                                              const Text("item",
                                                  style: TextStyle(
                                                      color: Colors.black,
                                                      fontSize: 14,
                                                      fontWeight:
                                                          FontWeight.w500)),
                                            ],
                                          ),
                                          const SizedBox(height: 1),
                                          Row(
                                            children: [
                                              Text(
                                                item.price,
                                                style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w500),
                                              ),
                                              const Icon(Icons.attach_money,
                                                  size: 15),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Positioned(
                                top: 25,
                                right: 30,
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 35,
                                      width: 35,
                                      child: ElevatedButton(
                                        onPressed: () async {
                                          final itemId = snapshot
                                              .data!.order.orderItems[index].id;

                                          final response =
                                              await removeOrderItem([itemId]);

                                          if (response != null) {
                                            setState(() {});
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                    "Item removed successfully"),
                                                backgroundColor: Colors.green,
                                              ),
                                            );
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                    "Failed to remove item"),
                                                backgroundColor: Colors.red,
                                              ),
                                            );
                                          }
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xff436850),
                                            padding: EdgeInsets.zero),
                                        child: const Icon(
                                          Icons.close,
                                          color: Colors.white,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    SizedBox(
                                      height: 35,
                                      width: 35,
                                      child: ElevatedButton(
                                        onPressed: () {
                                          // Navigator.push(context,
                                          //                         MaterialPageRoute(builder: ((context) {
                                          //                  //     return   EditOrderPage(, orderId: , itemId: ,);
                                          //                     })));
                                        },
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xff436850),
                                            padding: EdgeInsets.zero),
                                        child: const Icon(
                                          Icons.edit,
                                          color: Colors.white,
                                          size: 20,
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
                    );
                  }
                },
              ),
            ),
            FutureBuilder(
                future: getMyOrder(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(
                        child: Text("There is a mistake: ${snapshot.error}"));
                  } else if (!snapshot.hasData) {
                    return const Center(child: Text(""));
                  } else {
                    final order = snapshot.data!.order;
                    return Column(
                      children: [
                        const Divider(thickness: 3, color: Color(0xff436850)),
                        // const Padding(
                        //   padding: EdgeInsets.symmetric(
                        //       horizontal: 20, vertical: 10),
                        //   child: Row(
                        //     children: [
                        //       Icon(Icons.alarm,
                        //           size: 30, color: Color(0xff436850)),
                        //       SizedBox(width: 15),
                        //       Text(
                        //         "Time of delivery :",
                        //         style: TextStyle(
                        //             fontSize: 17, fontWeight: FontWeight.w900),
                        //       ),
                        //       SizedBox(width: 30),
                        //       Text("20-25 min",
                        //           style: TextStyle(
                        //               fontSize: 17,
                        //               fontWeight: FontWeight.w600)),
                        //     ],
                        //   ),
                        // ),
                        Padding(
                          padding: const EdgeInsets.only(left: 50, bottom: 10),
                          child: Row(
                            children: [
                              const Text("Total : ",
                                  style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900)),
                              const SizedBox(width: 10),
                              Text(order.totalPrice,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900)),
                              const SizedBox(width: 2),
                              const Icon(Icons.attach_money, size: 20),
                              SizedBox(width: 50,),
                              IconButton(
                                  onPressed: () async {
                                    final message = await cancelOrder(order.id);

                                    if (message != null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(message),
                                          backgroundColor: Colors.green,
                                        ),
                                      );

                                      setState(() {});
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content:
                                              Text("Failed to cancel order"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  icon: Icon(Icons.delete)),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                }),
            SizedBox(
              width: 250,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  final snapshotData = await getMyOrder();

                  // التحقق من وجود طلب
                  if (snapshotData == null ||
                      snapshotData.order == null ||
                      snapshotData.order.id == null) {
                    // عرض رسالة للمستخدم أنه لا يوجد طلب
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please order something first"),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return; // إيقاف التنفيذ إذا لم يكن هناك طلب
                  }

                  final orderId = snapshotData.order.id;

                  // الانتقال إلى صفحة الـ QR Scanner
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MobileScannerWithOverlay(orderId: orderId),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  backgroundColor: const Color(0xff436850),
                ),
                child: const Text(
                  "Check out",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontSize: 22,
                    color: Color.fromARGB(255, 231, 231, 223),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
