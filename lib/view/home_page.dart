import 'package:carousel_slider/carousel_options.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/service/get_categories_service.dart';
import 'package:project1/service/get_popular_food_service.dart';
import 'package:project1/view/categories_page.dart';
import 'package:project1/view/details_page.dart';
import 'package:project1/view/search_page.dart';

List<String> Foods = [
  'assets/images/cheeseburger.png.png',
  'assets/images/delicious-burger.png.png',
  'assets/images/food-plate-2 1.png',
  'assets/images/IMG_9331-scaled 1.png',
  'assets/images/pizza-3.png.png',
  'assets/images/Rectangle 2.png',
  'assets/images/image 2.png',
  'assets/images/banner3-292x292.png.png',
  'assets/images/Rectangle 2 (1).png',
  'assets/images/Meat-Lovers-Pizza-5-1-480x480 1.png',
  'assets/images/img4-menu3-300x175.jpg.png',
];

List<String> Foods2 = [
  'assets/images/image 2.png',
  'assets/images/img4-menu3-300x175.jpg.png',
  'assets/images/banner3-292x292.png.png',
  'assets/images/Rectangle 2 (1).png',
  'assets/images/Meat-Lovers-Pizza-5-1-480x480 1.png',
  'assets/images/Meat-Lovers-Pizza-5-1-480x480 1.png',
];

List<String> Names = [
  'Burger',
  'Chickens',
  'Meat',
  'Drinks',
  'Pizza',
  'Salad',
  'Fish',
  'Sweets',
  'Salad',
];
List<String> Offers = [
  'Fish Meal',
  'BBQ Meal',
  'Sweets',
  'Salads',
  'pizza'
      'Chickens',
];
List<String> NewPrice = [
  'Now 140',
  'Now 120',
  'Now 100',
  'Now 180',
  'Now 70',
  'Now 80',
];
List<String> OldPrice = [
  'Was 180',
  'Was 190',
  'Was 150',
  'Was 100',
  'Was 50',
  'Was 40',
];
List<String> Time = [
  'Today Only',
  'This Week',
  'Just 2 Days',
  'End in 7 ',
  'For 5 Days',
  'End in 2 Hours',
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
   late Future<List<Category>> categoriesFuture;

  @override
  // void initState() {
  //   super.initState();
  //   categoriesFuture = fetchCategories(); // الفيوتشر الأساسي
  // }

  // Future<void> refreshData() async {
  //   setState(() {
  //     categoriesFuture = fetchCategories(); // 👈 إعادة جلب الداتا
  //   });
  // }
  
  @override
  Widget build(BuildContext context) {
    double containerwidth = MediaQuery.of(context).size.width;
    double containerheight = MediaQuery.of(context).size.height;
    double photowidth = MediaQuery.of(context).size.width;
    double photoheight = MediaQuery.of(context).size.height;
    return Scaffold(
      //backgroundColor: Color.fromARGB(172, 251, 250, 218),
      appBar: AppBar(
        backgroundColor: const Color(0xEf436850),
        iconTheme: const IconThemeData(
          color: Colors.white,
          size: 30,
        ),
        title: const Text(
          "Home Page",
          style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 30),
        ),
        // actions: [
        //   IconButton(
        //       onPressed: () {
        //         Navigator.push(context, MaterialPageRoute(
        //           builder: (context) {
        //             return SearchPage();
        //           },
        //         ));
        //       },
        //       icon: Icon(Icons.search)),
        // ],
      ),
      // drawer: const Drawer(
      //   backgroundColor: Color(0xEfADBC9F),
      //   surfaceTintColor: Colors.grey,
      // ),
      body: 
      // RefreshIndicator(
        //  onRefresh: refreshData,
        // child:
         SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const SizedBox(
              //   height: 10,
              // ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Center(
                  child: Card(
                    elevation: 10,
                    child: Container(
                      width: containerwidth / 1,
                      height: containerheight / 4.6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color(0xefADBC9F),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                " Tastio",
                                style: TextStyle(
                                  fontSize: 40,
                                  fontFamily: "PlayfairDisplay",
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              SizedBox(
                                height: 7,
                              ),
                              Text(
                                "your ultimate destination for \n"
                                " flavor and finesse.!! ",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: "AncizarSerif",
                                  color: Color(0xff12372A),
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          Image(
                              height: photoheight / 4.6,
                              width: photowidth / 3.6,
                              image: const AssetImage(
                                  "assets/images/shutterstock_1773695441-min-750x750 1.png")),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: SizedBox(
                    height: 50,
                    width: 320,
                    child: InkWell(
                      onTap: () {
                        // الانتقال إلى صفحة البحث
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SearchPage()),
                        );
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: IgnorePointer(
                        child: TextField(
                          cursorColor: Color(0xff12372A),
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12)),
                            focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(color: Color(0xff436850))),
                            floatingLabelStyle: const TextStyle(
                              color: Color(0xff436850),
                              fontWeight: FontWeight.bold,
                            ),
                            hintText: "Search Your Fav Food",
                            hintStyle: const TextStyle(
                                color: Color(0xff12372A),
                                fontFamily: "Cairo",
                                fontWeight: FontWeight.w600,
                                fontSize: 16),
                            prefixIcon: const Icon(
                              size: 30,
                              Icons.search,
                              color: Color(0xff12372A),
                            ),
                          ),
                        ),
                      ),
                    )),
              ),
              const SizedBox(
                height: 10,
              ),
              const Padding(
                padding: EdgeInsets.only(left: 20.0),
                child: Text(
                  "Popular Food",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Color(0xEf436850),
                  ),
                ),
              ),
              //  const SizedBox(height: 7,),
              Padding(
                  padding: const EdgeInsets.all(5.0),
                  child: FutureBuilder(
                    future: getPopular(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(
                            child: Text("There is a mistak: ${snapshot.error}"));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // أيقونة كبيرة تعطي إحساس بالتفاعل
                              const Icon(
                                Icons.emoji_food_beverage,
                                size: 50,
                                color: Color(0xEf436850),
                              ),
                              // const SizedBox(height: 20),
        
                              // عنوان رئيسي تحفيزي
                              // const Text(
                              //   "No Popular Meals Yet!",
                              //   style: TextStyle(
                              //     fontSize: 22,
                              //     fontWeight: FontWeight.bold,
                              //     color: Color(0xEf436850),
                              //   ),
                              // ),
                               SizedBox(height: 12),
        
                              // وصف مختصر محفز للمستخدم
                               Text(
                                "Be the first to try our dishes and make them popular 🍽️",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                               SizedBox(height: 20),
        
                              // زر دعوة للتفاعل
                              // ElevatedButton.icon(
                              //   onPressed: () {
                              //     // ممكن تنقل المستخدم لقائمة الطعام أو صفحة الطلب
                              //   },
                              //   icon: const Icon(Icons.restaurant_menu),
                              //   label: const Text(
                              //     "Explore Menu",
                              //     style: TextStyle(
                              //         fontSize: 16, fontWeight: FontWeight.bold),
                              //   ),
                              //   style: ElevatedButton.styleFrom(
                              //     padding: const EdgeInsets.symmetric(
                              //         horizontal: 24, vertical: 12),
                              //     backgroundColor: const Color(0xEfADBC9F),
                              //     foregroundColor: Colors.white,
                              //     shape: RoundedRectangleBorder(
                              //       borderRadius: BorderRadius.circular(12),
                              //     ),
                              //     elevation: 8,
                              //   ),
                              // ),
                            ],
                          ),
                        );
                      } else {
                        return SizedBox(
                          height: 120,
                          width: containerwidth,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10.0, right: 10),
                            child: CarouselSlider.builder(
                              itemCount: snapshot.data!.length,
                              itemBuilder: (context, index, realIndex) {
                                // print(
                                //     "IMAGE URL: http://192.168.1.104:8000/${snapshot.data![index].item_image}");
        
                                return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) => DetailsPage(
                                                id: snapshot.data![index].id)),
                                      );
                                    },
                                    child: Container(
                                      width: containerwidth * 0.32,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 1),
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.1),
                                            blurRadius: 20,
                                          ),
                                        ],
                                        borderRadius: BorderRadius.circular(12),
                                        color:
                                            Colors.grey[200], // لون خلفية احتياطي
                                      ),
                                      alignment: Alignment.bottomLeft,
                                      child: Stack(
                                        children: [
                                          // الصورة الأساسية من الشبكة
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: Image.network(
                                              Uri.encodeFull(
                                                  "${ApiConstants.photoUrl}${snapshot.data![index].item_image.replaceAll('\\', '/').replaceFirst("public/", "")}"),
                                              fit: BoxFit.cover,
                                              width: double.infinity,
                                              height: double.infinity,
                                              errorBuilder:
                                                  (context, error, stackTrace) {
                                                return Image.asset(
                                                    "assets/images/عصير برتقال طبيعي.jpg"); // حاوية فارغة لتظهر الصورة الافتراضية
                                              },
                                            ),
                                          ),
        
                                          // الصورة الافتراضية (تظهر فقط عند الخطأ)
                                          // Positioned.fill(
                                          //   child: Align(
                                          //     alignment: Alignment.center,
                                          //     child: Image.asset(
                                          //       "assets/images/3081342.png",
                                          //       fit: BoxFit.cover,
                                          //       width: double.infinity,
                                          //       height: double.infinity,
                                          //     ),
                                          //   ),
                                          // ),
        
                                          // النص في الأسفل (مثل التصميم الأصلي)
                                          Positioned(
                                            bottom: 0,
                                            left: 0,
                                            child: Container(
                                              width: 125,
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 4),
                                              decoration: const BoxDecoration(
                                                color: Color(0xefADBC9F),
                                                borderRadius: BorderRadius.only(
                                                  topRight: Radius.circular(8),
                                                  bottomLeft: Radius.circular(12),
                                                ),
                                              ),
                                              child: Text(
                                                snapshot.data![index].name,
                                                style: const TextStyle(
                                                  fontFamily: 'AncizarSerif',
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w300,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ));
                              },
                              options: CarouselOptions(
                                height: 120,
                                autoPlay: true,
                                enlargeCenterPage: false,
                                viewportFraction: 0.38,
                                autoPlayInterval: const Duration(seconds: 3),
                                autoPlayAnimationDuration:
                                    const Duration(milliseconds: 1200),
                                enableInfiniteScroll: true,
                              ),
                            ),
                          ),
                        );
                      }
                    },
                  )),
              // ... باقي الكود السابق قبل Categories
        
              // const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.only(left: 20.0),
                child: Text(
                  "Categories",
                  style: TextStyle(
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Color(0xEf436850),
                  ),
                ),
              ),
              const SizedBox(height: 10),
        
              FutureBuilder(
                future: getCategories(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.category,
                            size: 100,
                            color: Color(0xEf436850),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "No Categories Available",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xEf436850),
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Categories will appear here once added. Stay tuned! 🎯",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // عمودين بالشاشة
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.1,
                        ),
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          final category = snapshot.data![index];
                          return InkWell(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CategoriesPage(
                                    id: category.id.toString(),
                                  ),
                                ),
                              );
                            },
                            child: Card(
                              color: Color(0xefADBC9F),
                              elevation: 8,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: Image.network(
                                      Uri.encodeFull(
                                        "${ApiConstants.photoUrl}${category.category_image!.replaceAll('\\', '/').replaceFirst("public/", "")}",
                                      ),
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          width: 80,
                                          height: 80,
                                          color: const Color(0xefADBC9F),
                                          child: const Icon(
                                            Icons.image_not_supported,
                                            size: 40,
                                            color: Color(0xefADBC9F),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    category.name!.replaceAll(" Cuisine", ""),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontFamily: 'Cairo',
                                      fontWeight: FontWeight.w700,
                                      fontSize: 16,
                                      color: Color(0xff12372A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      // ),
    );
  }
}








//  Padding(
//               padding: const EdgeInsets.only(left: 20.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Special Offers ",
//                     style: TextStyle(
//                       fontFamily: "Cairo",
//                       fontWeight: FontWeight.w700,
//                       fontSize: 18,
//                       color: Color(0xEf436850),
//                     ),
//                   ),
//                   const SizedBox(
//                     height: 7,
//                   ),
//                   SizedBox(
//                     height: 150,
//                     child: ListView.builder(
//                       scrollDirection: Axis.horizontal,
//                       itemCount: Offers.length,
//                       itemBuilder: (context, index) {
//                         return Row(
//                           children: [
//                             Card(
//                               elevation: 10,
//                               child: Container(
//                                 width: containerwidth / 1.5,
//                                 height: containerheight / 5,
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(10),
//                                   color: const Color(0x8fFFE999),
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Card(
//                                       color: Colors.transparent,
//                                       elevation: 10,
//                                       child: Container(
//                                         width: 110,
//                                         height: 110,
//                                         decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(20),
//                                             image: DecorationImage(
//                                               fit: BoxFit.cover,
//                                               image: AssetImage(Foods2[index]),
//                                             )),
//                                       ),
//                                     ),
//                                     Padding(
//                                       padding:
//                                           const EdgeInsets.only(left: 10.0),
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           const SizedBox(
//                                             height: 10,
//                                           ),
//                                           Text(
//                                             Offers[index],
//                                             style: const TextStyle(
//                                               fontFamily: 'AncizarSerif',
//                                               fontSize: 18,
//                                               color: Colors.black,
//                                             ),
//                                           ),
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 NewPrice[index],
//                                                 style: const TextStyle(
//                                                   fontFamily: 'AncizarSerif',
//                                                   fontSize: 16,
//                                                   color: Color(0xEf436850),
//                                                 ),
//                                               ),
//                                               const Icon(
//                                                   color: Color(0xEf436850),
//                                                   size: 14,
//                                                   Icons.attach_money),
//                                             ],
//                                           ),
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 OldPrice[index],
//                                                 style: const TextStyle(
//                                                   fontFamily: 'AncizarSerif',
//                                                   fontSize: 13,
//                                                   color: Colors.black,
//                                                 ),
//                                               ),
//                                               const Icon(
//                                                   size: 14, Icons.attach_money),
//                                             ],
//                                           ),
//                                           const SizedBox(
//                                             height: 10,
//                                           ),
//                                           Text(
//                                             Time[index],
//                                             style: const TextStyle(
//                                               fontFamily: 'AncizarSerif',
//                                               fontSize: 22,
//                                               fontWeight: FontWeight.w700,
//                                               color: Color(0xEf436850),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),