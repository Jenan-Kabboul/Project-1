import 'package:flutter/material.dart';
import 'package:project1/model/sign_up_model.dart';
import 'package:project1/service/sign_up_service.dart';
import 'package:project1/view/log_in_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  bool isHide = true;
  bool IsHide = true;

  final TextEditingController fullnamecontroller = TextEditingController();
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController phonecontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();
  final TextEditingController passwordconfirmcontroller =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    // double screenwidth = MediaQuery.of(context).size.width;
    // double screenheight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset(
                "assets/images/svg (1).png",
                fit: BoxFit.cover,
              ),
              const Text(
                "Register",
                style: TextStyle(
                  fontSize: 40,
                  fontFamily: "PlayfairDisplay",
                  color: Color(0xff436850),
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Text(
                "Create your new account",
                style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 15),

              // Full Name
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: fullnamecontroller,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffEDEAF0),
                    labelText: "Full Name",
                    labelStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850))),
                    floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850), fontWeight: FontWeight.bold),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Full name is required';
                    } else if (value.trim().length < 5) {
                      return 'Name must be at least 5 characters';
                    } else if (value.trim().length > 20) {
                      return 'Name must not exceed 20 characters';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Phone
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: phonecontroller,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Enter your phone',
                    prefixText: '+963 ',
                    prefixStyle: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                    prefixIcon: const Icon(Icons.phone),
                    filled: true,
                    fillColor: const Color(0xffEDEAF0),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850))),
                    floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850), fontWeight: FontWeight.bold),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Phone number is required';
                    } else if (value.trim().length != 9) {
                      return 'Phone number must be 9 digits after +963';
                    } else if (!RegExp(r'^[0-9]+$').hasMatch(value.trim())) {
                      return 'Only digits allowed';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Email
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: emailcontroller,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffEDEAF0),
                    labelText: "Enter your email",
                    labelStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850))),
                    floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850), fontWeight: FontWeight.bold),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Email is required';
                    } else if (!value.contains('@')) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Password
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: passwordcontroller,
                  obscureText: isHide,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffEDEAF0),
                    labelText: "Enter your password",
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
                      child: Icon(isHide
                          ? Icons.visibility_off_outlined
                          : Icons.remove_red_eye_outlined),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850))),
                    floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850), fontWeight: FontWeight.bold),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 10),

              // Confirm Password
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: passwordconfirmcontroller,
                  obscureText: IsHide,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffEDEAF0),
                    labelText: "Confirm your password",
                    labelStyle: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                    prefixIcon:
                        Icon(IsHide ? Icons.lock : Icons.lock_open_rounded),
                    suffixIcon: InkWell(
                      onTap: () {
                        setState(() {
                          IsHide = !IsHide;
                        });
                      },
                      child: Icon(IsHide
                          ? Icons.visibility_off_outlined
                          : Icons.remove_red_eye_outlined),
                    ),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                    focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850))),
                    floatingLabelStyle: const TextStyle(
                        color: Color(0xff436850), fontWeight: FontWeight.bold),
                  ),
                  validator: (value) {
                    if (value != passwordcontroller.text) {
                      return 'Passwords do not Confirmed';
                    }
                    return null;
                  },
                ),
              ),

              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LogInPage()));
                  },
                  child: const Padding(
                    padding:  EdgeInsets.only(right: 20.0),
                    child:  Text(
                      
                      "I have an account already",
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          decoration: TextDecoration.underline),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(300, 50),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  backgroundColor: const Color.fromARGB(197, 17, 94, 44),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    bool status = await SignUp(SignUpModel(
                      full_name: fullnamecontroller.text.trim(),
                      email: emailcontroller.text.trim(),
                      phone: phonecontroller.text.trim(),
                      password: passwordcontroller.text,
                      password_confirmation: passwordconfirmcontroller.text,
                    ));
                    if (status) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text(
                          "Congratulaions Account Created Successfully! 🎉",
                       
                        ),
                        backgroundColor: Colors.green,
                      ));
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LogInPage()));
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                        content: Text(
                          "Sign Up Failed. Please try confirm from your information",
                      
                        ),
                        backgroundColor: Colors.red,
                      ));
                    }
                  }
                },
                child: const Text(
                  "Register",
                  style: TextStyle(
                      fontFamily: "Cairo", fontSize: 20, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
