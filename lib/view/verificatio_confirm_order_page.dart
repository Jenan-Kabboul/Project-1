// import 'package:flutter/material.dart';
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class VerificatioConfirmOrderPage extends StatefulWidget {
//   final String orderId;
//   final String id;
//   final String tableId;

//   const VerificatioConfirmOrderPage({
//     super.key,
//     required this.orderId,
//     required this.id,
//     required this.tableId,
//   });

//   @override
//   State<VerificatioConfirmOrderPage> createState() =>
//       _VerificatioConfirmOrderPageState();
// }

// class _VerificatioConfirmOrderPageState
//     extends State<VerificatioConfirmOrderPage> {
//   final List<TextEditingController> otpControllers =
//       List.generate(5, (_) => TextEditingController());
//   bool isLoading = false;

//   Future<String?> _getToken() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString("token");
//   }

//   Future<bool> verifyOtp({
//     required String token,
//     required String orderId,
//     required String otpCode,
//   }) async {
//     try {
//       final response = await Dio().post(
//         "${ApiConstants.baseUrl}/order/verify_otp",
//         queryParameters: {
//           "order_id": orderId,
//           "otp_code": otpCode,
//         },
//         options: Options(
//           headers: {
//             "Authorization": "Bearer $token",
//             "Accept": "application/json",
//           },
//         ),
//       );

//       if (response.statusCode == 200) {
//         print("✅ Verify OTP Success: ${response.data}");
//         return true;
//       } else {
//         print("❌ Verify OTP Failed: ${response.statusCode}");
//         return false;
//       }
//     } catch (e) {
//       print("❌ Verify OTP Error: $e");
//       return false;
//     }
//   }

//   void _onConfirmPressed() async {
//     setState(() => isLoading = true);

//     final otp = otpControllers.map((c) => c.text).join();
//     final token = await _getToken();

//     if (token == null) {
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("⚠️ لم يتم العثور على التوكن")),
//       );
//       return;
//     }

//     final success = await verifyOtp(
//       token: token,
//       orderId: widget.orderId,
//       otpCode: otp,
//     );

//     setState(() => isLoading = false);

//     if (success) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("✅ تم التحقق بنجاح")),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("❌ فشل التحقق من OTP")),
//       );
//     }
//   }

//   Widget _buildOtpField(int index) {
//     return SizedBox(
//       width: 50,
//       child: TextField(
//         controller: otpControllers[index],
//         textAlign: TextAlign.center,
//         keyboardType: TextInputType.number,
//         maxLength: 1,
//         decoration: const InputDecoration(
//           counterText: "",
//           border: OutlineInputBorder(),
//         ),
//         onChanged: (value) {
//           if (value.isNotEmpty && index < 4) {
//             FocusScope.of(context).nextFocus();
//           }
//           if (value.isEmpty && index > 0) {
//             FocusScope.of(context).previousFocus();
//           }
//         },
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("تأكيد الطلب")),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             const Text("أدخل رمز OTP"),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: List.generate(5, (index) => _buildOtpField(index)),
//             ),
//             const SizedBox(height: 30),
//             isLoading
//                 ? const CircularProgressIndicator()
//                 : ElevatedButton(
//                     onPressed: _onConfirmPressed,
//                     child: const Text("تأكيد"),
//                   ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:project1/confige/constants.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class VerificatioConfirmOrderPage extends StatefulWidget {
  const VerificatioConfirmOrderPage({
    super.key,
    required this.id,
    required this.orderId,
    required this.tableId,
  });
  final String id;
  final String orderId;
  final String tableId;

  @override
  _VerificatioConfirmOrderPageState createState() =>
      _VerificatioConfirmOrderPageState();
}

class _VerificatioConfirmOrderPageState
    extends State<VerificatioConfirmOrderPage> {
  final List<TextEditingController> _controllers =
      List.generate(5, (_) => TextEditingController());
  bool isCodeComplete = false;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    for (var controller in _controllers) {
      controller.addListener(_checkCodeComplete);
    }
  }

  void _checkCodeComplete() {
    setState(() {
      isCodeComplete = _controllers.every((c) => c.text.trim().isNotEmpty);
      errorMessage = null;
    });
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  Future<bool> verifyOtp({
    required String token,
    required String orderId,
    required String otpCode,
  }) async {
    try {
      final response = await Dio().post(
        "${ApiConstants.baseUrl}/order/verify_otp",
        queryParameters: {
          "order_id": orderId,
          "otp_code": otpCode,
        },
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        print("✅ Verify OTP Success: ${response.data}");
        return true;
      } else {
        print("❌ Verify OTP Failed: ${response.statusCode}");
        return false;
      }
    } catch (e) {
      print("❌ Verify OTP Error: $e");
      return false;
    }
  }

  Future<void> _onConfirmPressed() async {
    if (!isCodeComplete) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final otp = _controllers.map((c) => c.text).join();
    final token = await _getToken();

    if (token == null) {
      setState(() {
        isLoading = false;
        errorMessage = "⚠️ Authentication token not found";
      });
      return;
    }

    final success =
        await verifyOtp(token: token, orderId: widget.orderId, otpCode: otp);

    if (mounted) {
      setState(() => isLoading = false);
    }

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Order confirmed successfully.🎉  "),
        backgroundColor: Colors.green,),
        
      );
      Navigator.push(context, MaterialPageRoute(builder:(context) => BottomNavbarPage(),)); // أو روح عالصفحة يلي بدك ياها
    } else {
      setState(() {
        errorMessage = "⚠️ The code you entered is incorrect. Please try again.";
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  Widget _buildOtpField(int index) {
    return SizedBox(
      width: 40,
      height: 50,
      child: TextField(
        controller: _controllers[index],
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: const TextStyle(fontSize: 18),
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: Colors.white,
          contentPadding: EdgeInsets.zero,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xEf436850)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xEf436850)),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 4) {
            FocusScope.of(context).nextFocus();
          } else if (value.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus();
          }
          _checkCodeComplete();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          " VerificatioConfirm Page",
           style: TextStyle(
              fontFamily: 'AncizarSerif', color: Colors.white, fontSize: 25),
        ),
        backgroundColor: const Color(0xEf436850),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Text(
              'Enter the Verification code',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color(0xEf436850),
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'The order: ${widget.orderId} ',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            Text(
              ' The table: ${widget.tableId}',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _buildOtpField(index),
                );
              }),
            ),
            if (errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  errorMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: isCodeComplete && !isLoading ? _onConfirmPressed : null,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isCodeComplete ? const Color(0xEf436850) : Colors.grey,
                padding:
                    const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      'Verify',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
