import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:project1/model/review_order_page_model.dart';
import 'package:project1/service/review_order_page_service.dart';
import 'package:project1/view/history_page.dart';

class ReviewPage extends StatefulWidget {
  const ReviewPage({super.key, required this.id});
  final int id;

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  double _rating = 0;
  final TextEditingController _ratingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _ratingController.text = _rating.toString();
  }

  @override
  void dispose() {
    _ratingController.dispose();
    super.dispose();
  }

  void _updateRatingFromText(String value) {
    final parsed = double.tryParse(value);
    if (parsed != null && parsed >= 0 && parsed <= 5) {
      setState(() {
        _rating = parsed;
      });
    }
  }

  void _updateTextFromRating(double value) {
    _ratingController.text = value.toString();
  }

  @override
  Widget build(BuildContext context) {
    final order = OrderModel(id: widget.id, position: "Order #${widget.id}");

    return Scaffold(
      backgroundColor: const Color(0xEf436850),
      body: Stack(
        children: [
          // ====== AppBar مخصص في أعلى الشاشة ======
          Positioned(
            top: 20,
            child: Container(
              padding: const EdgeInsets.only(top: 50, left: 15, right: 15),
              child: Row(
                children: [
                  // زر رجوع
                  IconButton(
                    icon: const Icon(Icons.arrow_back,
                        color: Colors.white, size: 30),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 50),
                  const Text(
                    "Leave a Review",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontFamily: 'AncizarSerif',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ====== الكارد (المحتوى الأساسي) ======
          Positioned(
            top: 150,
            child: Center(
              child: SizedBox(
                height: 650,
                width: 360,
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 10),
                        Image.asset("assets/images/3081342.png",
                            height: 180, width: 180),
                        // const SizedBox(height: 15),
                        Text(
                          order.position,
                          style: const TextStyle(
                            fontSize: 28,
                            fontFamily: 'AncizarSerif',
                            fontWeight: FontWeight.bold,
                            color: Color(0xEf436850),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "We'd love to know what you \n     think of your order",
                          style: TextStyle(fontSize: 18),
                        ),
                        const SizedBox(height: 20),
            
                        // ⭐⭐⭐⭐⭐ RatingBar
                        RatingBar.builder(
                          minRating: 0,
                          maxRating: 5,
                          itemCount: 5,
                          itemSize: 48,
                          initialRating: _rating,
                          allowHalfRating: true,
                          itemBuilder: (context, _) =>
                              const Icon(Icons.star, color: Colors.yellow),
                          onRatingUpdate: (rating) {
                            setState(() {
                              _rating = rating;
                              _updateTextFromRating(rating);
                            });
                          },
                        ),
            
                        const SizedBox(height: 20),
            
                        // TextField مرتبط بالنجوم
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: TextField(
                            controller: _ratingController,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color(0xffEDEAF0),
                              labelText: "Enter Your Rating",
                              labelStyle: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              focusedBorder: const OutlineInputBorder(
                                  borderSide:
                                      BorderSide(color: Color(0xff436850))),
                              floatingLabelStyle: const TextStyle(
                                  color: Color(0xff436850),
                                  fontWeight: FontWeight.bold),
                            ),
                            onChanged: _updateRatingFromText,
                          ),
                        ),
            
                        const SizedBox(height: 30),
            
                        // زر Submit
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(120, 40),
                            backgroundColor: const Color(0xEf436850),
                          ),
                          onPressed: () async {
                            final newReview =
                                ReviewOrderPageModel(rating: _rating.toInt());
            
                            final result =
                                await Revieworder(newReview, widget.id);
            
                            if (result != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        "✅ Your rating has been submitted successfully")),
                              );
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const HistoryPage()),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        " This order has already been rated ")),
                              );
                            }
                          },
                          child: const Text(
                            'Submit',
                            style: TextStyle(
                              fontFamily: 'AncizarSerif',
                              fontWeight: FontWeight.w400,
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
