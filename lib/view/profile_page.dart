import 'dart:io';
import 'package:flutter/material.dart';
import 'package:project1/service/log_out_service.dart';
import 'package:project1/view/bottom_navbar_page.dart';
import 'package:project1/view/edit_profile_page.dart';
import 'package:project1/view/log_in_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? image;
  String fullName = "";
  String email = "";

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? imagePath = prefs.getString("profile_image_path");
    File? loadedImage;
    if (imagePath != null && File(imagePath).existsSync()) {
      loadedImage = File(imagePath);
    }

   String name = prefs.getString("profile_full_name") ?? '';
   String userEmail = prefs.getString("profile_email") ?? '';

    setState(() {
      image = loadedImage;
      fullName = name;
      email = userEmail;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xff436850),
        title: const Text(
          "Profile Page",
          style: TextStyle(
              fontFamily: "AncizarSerif",
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: Colors.white),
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
      body: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: image != null
                ? CircleAvatar(
                    radius: 80,
                    backgroundImage: FileImage(image!),
                  )
                : const CircleAvatar(
                    radius: 80,
                    backgroundColor: Color(0xff5e5959),
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
          ),
          const SizedBox(height: 10),
          Text(
            fullName,
            style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w600,fontFamily:"AncizarSerif", ),
          ),
          const SizedBox(height: 5),
          Text(
            email,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600,fontFamily:"AncizarSerif",),
          ),

          const SizedBox(height: 40),

          // === Edit Profile ===
          Container(
            height: 50,
            width: 350,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Color.fromARGB(255, 221, 217, 217),
            ),
            child: ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Edit profile"),
              trailing: InkWell(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const EditProfilePage(),
                    ),
                  );
                  // إعادة تحميل البيانات بعد الرجوع من صفحة التعديل
                  await loadUserData();
                },
                child: const Icon(Icons.arrow_forward_ios),
              ),
            ),
          ),
          const SizedBox(height: 15),

          // === Language ===
          Container(
            height: 50,
            width: 350,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Color.fromARGB(255, 221, 217, 217),
            ),
            child: const ListTile(
              leading: Icon(Icons.language),
              title: Text("Language"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 15),

          // === Theme ===
          Container(
            height: 50,
            width: 350,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Color.fromARGB(255, 221, 217, 217),
            ),
            child: const ListTile(
              leading: Icon(Icons.dark_mode),
              title: Text("Theme"),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          ),
          const SizedBox(height: 15),
          // === Log out ===
          Container(
            height: 50,
            width: 350,
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(5)),
              color: Color.fromARGB(255, 221, 217, 217),
            ),
            child: InkWell(
              onTap: () async {
                bool status = await logout();
                if (status) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Log out Successfully"),
                    backgroundColor: Colors.green,
                  ));
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LogInPage()),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text("Log out Failed"),
                    backgroundColor: Colors.red,
                  ));
                }
              },
              child: const ListTile(
                leading: Icon(Icons.logout),
                title: Text("Log Out"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
