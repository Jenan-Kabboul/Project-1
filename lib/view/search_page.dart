import 'dart:async';
import 'package:flutter/material.dart';
import 'package:project1/model/categories_page_model.dart';
import 'package:project1/service/search_service.dart';
import 'package:project1/view/details_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  bool isLoading = false;
  List<CategoriesPageModel> item = [];
  Timer? _debounce; /////
  void dispose() {
    ////
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    ////
    if (_debounce?.isActive ?? false) _debounce!.cancel();

    _debounce = Timer(const Duration(milliseconds: 500), () {
      final text = query.trim();
      if (text.isEmpty) {
        setState(() => item.clear());
      } else {
        _performSearch(text);
      }
    });
  }

  Future<void> _performSearch(String query) async {
    setState(() {
      isLoading = true;
    });

    try {
      final result = await SearchService().searchMenuItems(query);
      item = result.map((json) => CategoriesPageModel.fromMap(json)).toList();
    } catch (e) {
      print('Error during search: $e');
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Failed to fetch data. Please try again.')),
      // );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xEf436850),
          title: const Text(
            "Search Page",
            style: TextStyle(
                fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 25),
          ),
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
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
            child: TextField(
              cursorColor: Color(0xff12372A),

              ///
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search your favorite food',
                hintStyle: const TextStyle(
                    fontSize: 20,
                    fontFamily: 'AncizarSerif',
                    color: Color(0xff436850)),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                prefixIcon: const Icon(
                  Icons.search,
                  size: 30,
                ),
              ),

              onChanged: _onSearchChanged, ////
            ),
          ),
          isLoading
              ? const Expanded(
                  child: Center(child: CircularProgressIndicator()))
              : Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _searchController.text.isEmpty
                          ? const SizedBox.shrink()
                          : item.isEmpty
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Text(
                                      "No item found",
                                      style: TextStyle(
                                          fontSize: 25,
                                          fontFamily: 'AncizarSerif',
                                          color: Color(0xff436850)),
                                    ),
                                    const SizedBox(
                                      height: 0,
                                    ),
                                    Image.asset(
                                      "assets/images/1753305848015.png",
                                      width: 150,
                                      height: 150,
                                    )
                                  ],
                                )
                              : Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: ListView.builder(
                                      itemCount: item.length,
                                      itemBuilder: (_, index) {
                                        final items = item[index];
                                        return InkWell(
                                          onTap: () {
                                            Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        DetailsPage(
                                                            id: item[index]
                                                                .id)));
                                          },
                                          child: Card(
                                            elevation: 15,
                                            shadowColor:
                                                const Color(0xEf436850),
                                            child: Row(
                                              children: [
                                                Container(
                                                  width: 90,
                                                  height: 90,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                            Radius.circular(
                                                                10)),
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                          Uri.encodeFull(
                                                              "http://192.168.1.104:8000/${items.item_image!.replaceAll('\\', '/').replaceFirst("public/", "")}")),
                                                      // NetworkImage(Uri.parse(
                                                      //         "http://127.0.0.1:8000/storage/")
                                                      //     .resolve(items.item_image!)
                                                      //     .toString()),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(width: 10),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      const SizedBox(
                                                          height: 10),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            items.name!,
                                                            style:
                                                                const TextStyle(
                                                              fontFamily:
                                                                  'AncizarSerif',
                                                              fontSize: 22,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          Text(
                                                            items.price!
                                                                .toString(),
                                                            style:
                                                                const TextStyle(
                                                              fontFamily:
                                                                  'AncizarSerif',
                                                              fontSize: 16,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                          const Icon(
                                                              size: 14,
                                                              Icons
                                                                  .attach_money),
                                                        ],
                                                      ),
                                                      Row(
                                                        children: [
                                                          const Icon(
                                                              Icons
                                                                  .access_time_rounded,
                                                              size: 15,
                                                              color:
                                                                  Colors.black),
                                                          const SizedBox(
                                                              width: 5),
                                                          Text(
                                                            items
                                                                .preparation_time!
                                                                .toString(),
                                                            style:
                                                                const TextStyle(
                                                              fontFamily:
                                                                  'AncizarSerif',
                                                              fontSize: 16,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                          const Text(
                                                            " mins",
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  'AncizarSerif',
                                                              fontSize: 16,
                                                              color:
                                                                  Colors.black,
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
                                        );
                                      }),
                                ))
        ]));
  }
}
