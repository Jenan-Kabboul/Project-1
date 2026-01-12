import 'package:flutter/material.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/model/add_to_cart_model.dart';
import 'package:project1/service/add_to_order_service.dart';
import 'package:project1/service/categories_page_service.dart';
import 'package:project1/view/details_page.dart';

class CategoriesPage extends StatelessWidget {
  CategoriesPage({super.key, required this.id});
  final String id;

  String getFullImageUrl(String path) {
    // استبدال الباك سلاش \
    String fixedPath = path.replaceAll("\\", "/");

    // إزالة public/ إذا موجودة
    fixedPath = fixedPath.replaceFirst("public/", "");

    // رجع الرابط النهائي كامل
    return "${ApiConstants.photoUrl}$fixedPath";
  }
  int _quantity = 1;
   final TextEditingController _noteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        iconTheme: const IconThemeData(
          color: Colors.white,
          size: 30,
        ),
        title: const Text(
          "Categories Page",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 30),
        ),
      ),

      // drawer: const Drawer(
      //   backgroundColor: Color(0xEfADBC9F),
      //   surfaceTintColor: Colors.grey,
      // ),
      body: FutureBuilder(
        future: getAllCategories(id),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("There is a mistak: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No Categories Now"));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  height: 150,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: .0, top: 10, right: 10),
                    child: Container(
                      width: 110,
                      height: 110,
                      child: Card(
                        surfaceTintColor:
                            const Color.fromARGB(172, 251, 250, 218),
                        elevation: 10,
                        shadowColor: const Color(0xEf436850),
                        child: Row(
                          children: [
                            const SizedBox(
                              width: 10,
                            ),
                            Card(
                              shape: const BeveledRectangleBorder(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(10))),
                              elevation: 20,
                              shadowColor: const Color(0xEf436850),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    10), // نفس نصف قطر Card
                                child: Image.network(
                                  Uri.encodeFull(
                                      "${ApiConstants.photoUrl}${snapshot.data![index].item_image!.replaceAll("\\", "/").replaceFirst("public/", "")}"),
                                  width: 95,
                                  height: 95,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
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
                            // Container(
                            //   width: 95,
                            //   height: 95,
                            //   decoration: BoxDecoration(
                            //     //    border: Border.all(color: const Color(0xEf436850),),
                            //     borderRadius: const BorderRadius.all(
                            //         Radius.circular(10)),
                            //     image: DecorationImage(
                            //       fit: BoxFit.cover,
                            //       image: NetworkImage(
                            //         Uri.encodeFull(
                            //           //   "item_image": "public\\storage\\uploads_menu_items\\Middle Eastern Cuisine\\كبة بالصينية.jpg",
                            //           //  "item_image": "public/storage/uploads_menu_items/drinks/عصير جوافة.jpg",
                            //             "${ApiConstants.photoUrl}${snapshot.data![index].item_image!.replaceAll('\\', '/').replaceFirst('public/', '')}"),
                            //       ),

                            //       // NetworkImage( Uri.encodeFull(getFullImageUrl(snapshot.data![index].item_image!)),

                            //       //     ),
                            //     ),
                            //   ),
                            // ),

                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  const SizedBox(height: 10),
                                  SizedBox(
                                    width: 120,
                                    child: Text(
                                      snapshot.data![index].name!,
                                      style: const TextStyle(
                                        fontFamily: 'AncizarSerif',
                                        fontSize: 22,
                                        color: Colors.black,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  // const SizedBox(width: 30),
                                  Row(
                                    children: [
                                      // النجوم
                                      const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Icon(Icons.star,
                                              size: 16,
                                              color: Color(0xffFFEB3B)),
                                          Icon(Icons.star,
                                              size: 16, color: Colors.yellow),
                                          Icon(Icons.star,
                                              size: 16, color: Colors.yellow),
                                          Icon(Icons.star,
                                              size: 16, color: Colors.grey),
                                          Icon(Icons.star,
                                              size: 16, color: Colors.grey),
                                        ],
                                      ),
                                      const SizedBox(
                                        width: 30,
                                      ),

                                      // InkWell(
                                      //   onTap: () async {
                                          // final success = await addtoOrder(
                                          //   AddtocartModel(
                                          //     menu_item_id:
                                          //         snapshot.data!.menuItemId,
                                          //     quantity: _quantity,
                                          //     notes: _noteController.text
                                          //             .trim()
                                          //             .isEmpty
                                          //         ? null
                                          //         : _noteController.text.trim(),
                                          //   ),
                                          // );
                                          // if (success) {
                                          //   ScaffoldMessenger.of(context)
                                          //       .showSnackBar(const SnackBar(
                                          //     content: Text(
                                          //         " Added to my orders page"),
                                          //     backgroundColor: Colors.green,
                                          //   ));
                                          // } else {
                                          //   ScaffoldMessenger.of(context)
                                          //       .showSnackBar(
                                          //     const SnackBar(
                                          //       content: Text(
                                          //           "Not added to my orders page"),
                                          //       backgroundColor: Colors.red,
                                          //     ),
                                          //   );
                                          // }
                                        // },
                                      //   child: Container(
                                      //     padding: const EdgeInsets.all(3),
                                      //     decoration: BoxDecoration(
                                      //       color: const Color(0xEf436850),
                                      //       borderRadius:
                                      //           BorderRadius.circular(10),
                                      //       border: Border.all(
                                      //           color: Colors.black, width: 2),
                                      //     ),
                                      //     child: const Icon(Icons.add,
                                      //         color: Colors.white, size: 20),
                                      //   ),
                                      // ),
                                      const SizedBox(width: 20),

                                      InkWell(
                                        onTap: () {
                                          Navigator.push(context,
                                              MaterialPageRoute(
                                                  builder: (context) {
                                            return DetailsPage(
                                                id: snapshot.data![index].id);
                                          }));
                                        },
                                        child: const Icon(
                                            Icons.arrow_forward_ios,
                                            size: 20),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        size: 20,
                                        Icons.attach_money,
                                        color: Color(0xEf436850),
                                      ),
                                      SizedBox(
                                        width: 120,
                                        child: Text(
                                          snapshot.data![index].price!
                                              .toString(),
                                          style: const TextStyle(
                                            fontFamily: 'AncizarSerif',
                                            fontSize: 18,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 50,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.access_time_rounded,
                                        size: 20,
                                        color: const Color(0xEf436850),
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        snapshot.data![index].preparation_time!
                                            .toString(),
                                        style: const TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 18,
                                          color: Colors.black,
                                        ),
                                      ),
                                      const Text(
                                        " mins",
                                        style: TextStyle(
                                          fontFamily: 'AncizarSerif',
                                          fontSize: 18,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
