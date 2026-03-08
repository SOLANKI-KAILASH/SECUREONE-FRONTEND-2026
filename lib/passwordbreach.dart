import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PasswordCheckScreen extends StatefulWidget {
  @override
  _PasswordCheckScreenState createState() => _PasswordCheckScreenState();
}

class _PasswordCheckScreenState extends State<PasswordCheckScreen> {
  final TextEditingController passwordController = TextEditingController();
  String result = "";
  bool isBreached = false;

  Future<void> checkPassword() async {
    final response = await http.post(
      Uri.parse("http://127.0.0.1:8000/secureone/breach-check/"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "password": passwordController.text
      }),
    );

    final data = jsonDecode(response.body);


    setState(() {
      isBreached = data["breached"] == true;
      if (isBreached) {
        result =
        "Oh no — pwned!\n\n"
            "This password has been seen ${data["breach_count"]} times before in data breaches!\n\n"
            "${data["message"]}\n"
            "If you've ever used it anywhere before, change it immediately!";
      } else {
        result =
        "Good news — no pwnage found!\n\n"
            "This password has not been found in known data breaches.";
      }
    });



  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black,title: Text("Password Breach Checker",style: TextStyle(fontFamily: "Corpta",fontSize: 20),)),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelStyle: TextStyle(
                  fontFamily: "BitcountSingle", // label font
                  fontSize: 16,
                ),
                labelText: "Enter Password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: checkPassword,
              child: Text("Check Password",style: TextStyle(fontFamily: "BitcountSingle",fontSize: 16)),
            ),
            SizedBox(height: 16),
            Text(
              result,
              style: TextStyle(
                fontSize: 16,
                fontFamily: "BitcountSingle",
                color: isBreached ? Colors.red : Colors.green,
              ),
            ),

          ],
        ),
      ),
    );
  }
}
