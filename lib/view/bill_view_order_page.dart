import 'package:flutter/material.dart';
import 'package:project1/model/bill_view_order_model.dart';
import 'package:project1/service/bill_view_order_service.dart';

class BillViewOrderPage extends StatelessWidget {
  BillViewOrderPage({super.key, required this.id});
  final int id;

  double calculateSubtotal(List<OrderItemModel> orderItems) {
    double subtotal = 0;
    for (var item in orderItems) {
      subtotal += item.price;
    }
    return subtotal;
  }

  double calculateTotal(double subtotal) {
    const double serviceFeeRate = 0.1;
    const double deliveryCharge = 5.0;
    const double taxRate = 0.15;

    double serviceFee = subtotal * serviceFeeRate;
    double tax = subtotal * taxRate;
    return subtotal + serviceFee + deliveryCharge + tax;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        title: const Text(
          "View Your Order",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 30),
        ),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 30,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: FutureBuilder<BillViewOrderModel>(
        future: getBillOrder(id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistake: ${snapshot.error}"));
          } else {
            final order = snapshot.data!;

            // حساب الأسعار
            double subtotal = calculateSubtotal(order.orderItems);
            const double serviceFeeRate = 0.1;
            const double deliveryCharge = 5.0;
            const double taxRate = 0.15;

            double serviceFee = subtotal * serviceFeeRate;
            double tax = subtotal * taxRate;
            double total = subtotal + serviceFee + deliveryCharge + tax;

            return Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    "The order id : ${snapshot.data!.id}",
                    style: const TextStyle(
                        fontFamily: 'AncizarSerif',
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  // العناوين
                  const Row(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Text(
                          "Name",
                          style: TextStyle(
                              fontFamily: 'AncizarSerif',
                              color: Colors.grey,
                              fontSize: 22,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Qty",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontFamily: 'AncizarSerif',
                              color: Colors.grey,
                              fontSize: 22,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          "Price",
                          textAlign: TextAlign.end,
                          style: TextStyle(
                              fontFamily: 'AncizarSerif',
                              color: Colors.grey,
                              fontSize: 22,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                  const Divider(thickness: 2, height: 25),

                  // قائمة العناصر
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: snapshot.data!.orderItems.length,
                    itemBuilder: (context, index) {
                      final item = snapshot.data!.orderItems[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 4,
                              child: Text(
                                item.name,
                                style: const TextStyle(
                                  fontFamily: 'AncizarSerif',
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                "× ${item.quantity}",
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontFamily: 'AncizarSerif',
                                  fontSize: 20,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    item.price.toStringAsFixed(2),
                                    style: const TextStyle(
                                      fontFamily: 'AncizarSerif',
                                      fontSize: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 3),
                                  const Icon(Icons.attach_money,
                                      color: Color(0xEf436850), size: 20),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 40),

                  // تفاصيل الفاتورة
                  const Divider(color: Colors.black, thickness: 2.0, height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Subtotal:",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      Text("${subtotal.toStringAsFixed(2)} \$",
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Service Fee (10%) :",
                          style: TextStyle(fontSize: 18)),
                      Text("${serviceFee.toStringAsFixed(2)} \$",
                          style: const TextStyle(fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Delivery Charge :",
                          style: TextStyle(fontSize: 18)),
                      Text("${deliveryCharge.toStringAsFixed(2)} \$",
                          style: const TextStyle(fontSize: 18)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Tax (15%) :", style: TextStyle(fontSize: 18)),
                      Text("${tax.toStringAsFixed(2)} \$",
                          style: const TextStyle(fontSize: 18)),
                    ],
                  ),
                  const Divider(color: Colors.black, thickness: 2.0, height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "The Total Price :",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xEf436850),
                        ),
                      ),
                      Text(
                        "${total.toStringAsFixed(2)} \$",
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Color(0xEf436850),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
