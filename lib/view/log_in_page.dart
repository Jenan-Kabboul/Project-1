import 'package:flutter/material.dart';
import 'package:project1/model/log_in_model.dart';
import 'package:project1/service/log_in_service.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:project1/view/sign_up_page.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _formKey = GlobalKey<FormState>();
  bool isHide = true;

  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Form(
            key: _formKey, // إضافة الـ FormKey
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset("assets/images/svg (1).png"),
                const SizedBox(height: 10),
                const Text(
                  "Login",
                  style: TextStyle(
                    fontFamily: "playfairDisplay",
                    fontSize: 50,
                    fontWeight: FontWeight.w800,
                    color: Color(0xff436850),
                  ),
                ),
                const SizedBox(height: 15),
                const Text("login to your account",
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey)),
                const SizedBox(height: 20),
        
                // Email
                Padding(
                  padding: const EdgeInsets.only(left: 20.0,right: 20),
                  child: TextFormField(
                    controller: emailcontroller,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xffEDEAF0),
                      labelText: 'Enter your email',
                      labelStyle: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                      prefixIcon: const Icon(Icons.email),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff436850))),
                      floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Email is required';
                      } else if (!value.contains('@') || !value.contains('.')) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 27),
        
                // Password
                Padding(
                  padding: const EdgeInsets.only(left: 20.0,right: 20),
                  child: TextFormField(
                    controller: passwordcontroller,
                    obscureText: isHide,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: const Color(0xffEDEAF0),
                      labelText: 'Enter your password',
                      labelStyle: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                      prefixIcon:
                          Icon(isHide ? Icons.lock : Icons.lock_open_rounded),
                      suffixIcon: InkWell(
                        onTap: () {
                          setState(() {
                            isHide = !isHide;
                          });
                        },
                        child: isHide
                            ? const Icon(Icons.visibility_off_outlined)
                            : const Icon(Icons.remove_red_eye_outlined),
                      ),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12)),
                      focusedBorder: const OutlineInputBorder(
                          borderSide: BorderSide(color: Color(0xff436850))),
                      floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password is required';
                      } else if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(height: 55),
        
                ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      bool status = await LogIn(LogInModel(
                        email: emailcontroller.text,
                        password: passwordcontroller.text,
                      ));
                      if (status) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: 
                             Text("Log In Successfully Welcome to our restaurant"),
                                      backgroundColor: Colors.green,
                          // Text(
                          //   "Log In Successfully Welcome to our restaurant",
                          //   style: TextStyle(
                          //     fontWeight: FontWeight.w400,
                          //     fontSize: 18,
                          //     color: Colors.white
                          //   ),
                          // ),
                         
                        ));
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const BottomNavbarPage()),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                          content: Text(
                            "Log In Failed. Please try again.",
                        
                          ),
                          backgroundColor: Colors.red,
                        ));
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    backgroundColor: const Color.fromARGB(197, 17, 94, 44),
                      minimumSize: const Size(300, 50),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(
                        fontFamily: "Cairo", fontSize: 18, color: Colors.white),
                  ),
                ),
        
                const SizedBox(height: 25),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(right: 20),
                      child: Text(
                        "Don’t have account? ",
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const SignUpPage()),
                          );
                        },
                        child: const Text(
                          "Register",
                          style: TextStyle(color: Color(0xff436850)),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
