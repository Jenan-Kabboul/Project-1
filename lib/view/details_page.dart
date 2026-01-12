import 'package:flutter/material.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/model/add_to_cart_model.dart';
import 'package:project1/model/details_page_model.dart';
import 'package:project1/service/add_to_order_service.dart';
import 'package:project1/service/details_page_service.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.id});
  final int id;

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int _quantity = 1;

  final TextEditingController _noteController = TextEditingController();

  String getFullImageUrl(String path) {
    // استبدال الباك سلاش \
    String fixedPath = path.replaceAll("\\", "/");

    // إزالة public/ إذا موجودة
    fixedPath = fixedPath.replaceFirst("public/", "");

    // رجع الرابط النهائي كامل
    return "${ApiConstants.photoUrl}$fixedPath";
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff436850),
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
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: FutureBuilder<MenuItem>(
          future: getDetails(widget.id),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xff436850),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(25),
                        bottomRight: Radius.circular(25),
                      ),
                    ),
                    height: 150,
                    width: 370,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 100, left: 30),
                    child: Card(
                      elevation: 20,
                      shape: const BeveledRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(30))),
                      child: Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(30)),
                            color: Colors.white),
                        height: 600,
                        width: 370,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 100),
                              Text(
                                snapshot.data!.name,
                                style: const TextStyle(
                                  fontSize: 30,
                                  fontFamily: "PlayfairDisplay",
                                  color: Color(0xff436850),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 15),
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text("Cooking",
                                      style: TextStyle(
                                          fontFamily: "Cairo",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600)),
                                  SizedBox(width: 30),
                                  Text("Calories ",
                                      style: TextStyle(
                                          fontFamily: "Cairo",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600)),
                                  SizedBox(width: 30),
                                  Text(" Price",
                                      style: TextStyle(
                                          fontFamily: "Cairo",
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time_rounded,
                                          size: 20, color: Color(0xff436850)),
                                      const SizedBox(width: 3),
                                      Text(
                                        '${snapshot.data!.preparationTime} min',
                                        style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 20),
                                  Row(
                                    children: [
                                      const Icon(Icons.local_fire_department,
                                          color: Color(0xff436850)),
                                      Text(
                                        '${snapshot.data!.calories} Kcal',
                                        style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 20),
                                  Row(
                                    children: [
                                      const Icon(Icons.attach_money,
                                          color: Color(0xff436850)),
                                      Text(
                                        '${snapshot.data!.price}',
                                        style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                "Description : ",
                                style: TextStyle(
                                    fontFamily: "Cairo",
                                    fontSize: 20,
                                    color: Color(0xff436850),
                                    fontWeight: FontWeight.w500),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                snapshot.data!.description,
                                style: const TextStyle(
                                  fontSize: 17,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Row(
                                children: [
                                  const Text(
                                    "choose the quantity :",
                                    style: TextStyle(
                                        fontFamily: "Cairo",
                                        fontSize: 20,
                                        color: Color(0xff436850),
                                        fontWeight: FontWeight.w500),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        setState(() {
                                          if (_quantity > 1) _quantity--;
                                        });
                                      },
                                      icon: const Icon(
                                        Icons.remove_circle,
                                        size: 30,
                                        color: Color(0xff436850),
                                      )),
                                  Text(
                                    '$_quantity',
                                    style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        setState(() {
                                          _quantity++;
                                        });
                                      },
                                      icon: const Icon(
                                        Icons.add_circle,
                                        size: 30,
                                        color: Color(0xff436850),
                                      )),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 30),
                                child: TextField(
                                  controller: _noteController,
                                  decoration: InputDecoration(
                                      fillColor: const Color(0xff436850),
                                      labelText: 'Enter your note you want',
                                      labelStyle: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xff436850)),
                                      prefixIcon: const Icon(Icons.notes),
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(12)),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: Color(0xff436850))),
                                      floatingLabelStyle: const TextStyle(
                                        color: Color(0xff436850),
                                        fontWeight: FontWeight.bold,
                                      )),
                                ),
                              ),
                              const SizedBox(
                                height: 20,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(left: 50.0),
                                child: ElevatedButton(
                                  onPressed: () async {
                                    final success = await addtoOrder(
                                      AddtocartModel(
                                        menu_item_id: snapshot.data!.menuItemId,
                                        quantity: _quantity,
                                        notes:
                                            _noteController.text.trim().isEmpty
                                                ? null
                                                : _noteController.text.trim(),
                                      ),
                                    );
                                    if (success) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(const SnackBar(
                                        content:
                                            Text(" Added to my orders page"),
                                        backgroundColor: Colors.green,
                                      ));
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              "Not added to my orders page"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    minimumSize: const Size(200, 50),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    backgroundColor:
                                        const Color.fromARGB(197, 17, 94, 44),
                                  ),
                                  child: const Text(
                                    "Add to my order",
                                    style: TextStyle(
                                        fontFamily: "Cairo",
                                        fontSize: 18,
                                        color: Colors.white),
                                  ),
                                ),
                              ),
                              const SizedBox(
                                width: 80,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 495,
                    left: 160,
                    child: ClipRRect(
                      borderRadius:
                          const BorderRadius.all(Radius.circular(150)),
                      child: Image.network(
                        Uri.encodeFull(
                            getFullImageUrl(snapshot.data!.itemImage)),
                        height: 220,
                        width: 220,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            width: 220,
                            height: 220,
                            fit: BoxFit.cover,
                              "assets/images/عصير برتقال طبيعي.jpg"); // حاوية فارغة لتظهر الصورة الافتراضية
                        },
                      ),
                    ),
                  ),
                ],
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
}
