import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:secureone/main.dart'; // your main app

class BasicDetails extends StatefulWidget {
  const BasicDetails({super.key});

  @override
  State<BasicDetails> createState() => _BasicDetailsState();
}

class _BasicDetailsState extends State<BasicDetails> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController mobileController = TextEditingController();

  /// Save all fields to SharedPreferences
  Future<void> saveData() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        mobileController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields",style: TextStyle(fontFamily: "BitcountSingle", color: Colors.white),),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameController.text.trim());
    await prefs.setString("email", emailController.text.trim());
    await prefs.setString("mobile", mobileController.text.trim());

    await prefs.setBool("isFirstTime", false);

    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => MyApp()));
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            SizedBox(height: 200),
            Text(
              "“Authenticate. Secure. ",
              style: TextStyle(fontFamily: "BitcountSingle", fontSize: 20, color: Colors.red),
            ),
            Text(
              "Enter the Safe Zone.” 🔒",
              style: TextStyle(fontFamily: "BitcountSingle", fontSize: 20, color: Colors.green),
            ),


            SizedBox(height: 40),

            // Name field
            TextField(
              controller: nameController,
              style: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.red),
              decoration: InputDecoration(
                labelStyle: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.red),
                hintText: "Enter your name",
                hintStyle: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.red),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.red),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Email field
            TextField(
              controller: emailController,
              style: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.blue),
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelStyle: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.green),
                hintText: "Enter your email",
                hintStyle: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.blue),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blue),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Mobile Number field
            TextField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              style: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.green),
              decoration: InputDecoration(
                labelStyle: TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.green),
                hintText: "Enter your mobile number",
                hintStyle:TextStyle(fontFamily: "BitcountSingle", fontSize: 16, color: Colors.green),
                enabledBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.green),
                ),
              ),
            ),
            const SizedBox(height: 40),

            // Next Button
            IconButton(
              onPressed: saveData,
              icon: Image.asset("assets/next.png", height: 70, width: 70),
            ),
          ],
        ),
      ),
    );
  }
}
