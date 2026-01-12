import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:project1/model/profile_model.dart';
import 'package:project1/service/profile_service.dart';
import 'package:project1/view/password_page.dart';
import 'package:project1/view/profile_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:path/path.dart' as path;

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  bool isEditingName = false;
  bool isEditingEmail = false;
  bool isEditingPhone = false;
  File? image;
  final ImagePicker imagePicker = ImagePicker();

  TextEditingController nameController = TextEditingController(text: "");
  TextEditingController emailController = TextEditingController(text: "");
  TextEditingController phoneController = TextEditingController(text: "");

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadSavedImage();
    loadUserInfo();
  }

  Future<void> loadUserInfo() async {
    try {
      ProfileModel user = await getUserprofile();
      nameController.text = user.full_name ?? '';
      emailController.text = user.email ?? '';
      phoneController.text = user.phone ?? '';
    } catch (e) {
      print('$e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('An error occurred while loading data.')),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> updateProfile() async {
    try {
      final updatedUser = await updateUserProfile(
        fullName: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
      );

      // ✅ خزّن الاسم والإيميل في SharedPreferences
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("profile_full_name", nameController.text);
      await prefs.setString("profile_email", emailController.text);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        
        SnackBar(content: Text('Updated successfully'),backgroundColor: Colors.green,),
      );

      setState(() {
        isEditingName = false;
        isEditingEmail = false;
        isEditingPhone = false;
      });
    } catch (e) {
      print("Failed to update information: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to update')),
      );
    }
  }

  Future<void> uploadImage() async {
    final pickedImage = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedImage != null) {
      final directory = await getApplicationDocumentsDirectory();
      final imageName = path.basename(pickedImage.path);

      final savedImage =
          await File(pickedImage.path).copy('${directory.path}/$imageName');

      setState(() {
        image = savedImage;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("profile_image_path", savedImage.path);
    }
  }

  Future<void> loadSavedImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? savedPath = prefs.getString("profile_image_path");

    if (savedPath != null && File(savedPath).existsSync()) {
      setState(() {
        image = File(savedPath);
      });
    }
  }

  void showImageOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text(' Choose Image from Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  await uploadImage();
                },
              ),
              if (image != null)
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.black),
                  title: const Text('Delete Image'),
                  onTap: () async {
                    Navigator.pop(context);
                    await deleteImage();
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> deleteImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("profile_image_path");

    setState(() {
      image = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(" The image has been deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                builder: (context) => ProfilePage(),
              ),
            );
          },
        ),
        title: const Text(
          "ُEdit Profile Page",
          style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w500,
              fontFamily: "AncizarSerif"),
        ),
        backgroundColor: const Color(0xff436850),
      ),
      body: SingleChildScrollView(
        child: isLoading
            ? Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  const SizedBox(height: 15),
                  Center(
                    child: Stack(
                      children: [
                        image == null
                            ? const CircleAvatar(
                                backgroundColor: Color(0xff5e5959),
                                radius: 80,
                                child: Icon(Icons.person,
                                    size: 50, color: Colors.white),
                              )
                            : CircleAvatar(
                                radius: 80,
                                backgroundImage: FileImage(image!),
                              ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: IconButton(
                            icon: const Icon(Icons.camera_alt,
                                color: Colors.white, size: 40),
                            onPressed: showImageOptions,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Padding(
                    padding: EdgeInsets.only(right: 100),
                    child: Text(
                      "Personal Information :",
                      style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                          fontFamily: "AncizarSerif"),
                    ),
                  ),
                  const SizedBox(height: 15),
                  buildEditableField(
                    label: "Name",
                    controller: nameController,
                    isEditing: isEditingName,
                    onToggleEdit: () {
                      setState(() {
                        isEditingName = !isEditingName;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  buildEditableField(
                    label: "Email",
                    controller: emailController,
                    isEditing: isEditingEmail,
                    onToggleEdit: () {
                      setState(() {
                        isEditingEmail = !isEditingEmail;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  buildEditableField(
                    label: "Phone",
                    controller: phoneController,
                    isEditing: isEditingPhone,
                    onToggleEdit: () {
                      setState(() {
                        isEditingPhone = !isEditingPhone;
                      });
                    },
                  ),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: updateProfile,
                    child: Text(
                      "Update",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      backgroundColor: const Color.fromARGB(197, 17, 94, 44),
                      minimumSize: const Size(300, 50),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 200),
                    child: TextButton(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: ((context) {
                            return PasswordPage();
                          })));
                        },
                        child: Text(
                          "change password",
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                              fontFamily: "AncizarSerif",
                              color: Color(0xff436850)),
                        )),
                  )
                ],
              ),
      ),
    );
  }

  Widget buildEditableField({
    required String label,
    required TextEditingController controller,
    required bool isEditing,
    required VoidCallback onToggleEdit,
    Color labelColor = Colors.green,
    Color textColor = Colors.blue,
    TextAlign textAlign = TextAlign.left,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: isEditing
              ? Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff436850)),
                      ),
                      labelText: label,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      border: const UnderlineInputBorder(),
                      labelStyle: const TextStyle(
                        fontSize: 25,
                        color: Color(0xff436850),
                        fontFamily: "AncizarSerif",
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label,
                          style: const TextStyle(
                              fontSize: 20,
                              color: Color(0xff436850),
                              fontFamily: "AncizarSerif",
                              fontWeight: FontWeight.w500)),
                      const SizedBox(height: 6),
                      Text(controller.text,
                          style: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.only(right: 20),
          child: IconButton(
            icon: Icon(
              isEditing ? Icons.check : Icons.edit,
              color: const Color(0xff436850),
            ),
            onPressed: onToggleEdit,
          ),
        ),
      ],
    );
  }
}
