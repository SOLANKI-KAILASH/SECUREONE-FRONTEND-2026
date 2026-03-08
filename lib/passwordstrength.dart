import 'package:flutter/material.dart';

class PasswordStrengthPage extends StatefulWidget {
  @override
  State<PasswordStrengthPage> createState() => _PasswordStrengthPageState();
}

class _PasswordStrengthPageState extends State<PasswordStrengthPage> {
  String password = "";
  String strength = "";
  Color strengthColor = Colors.grey;

  // Individual parameter status
  bool hasMinLength = false;
  bool hasUppercase = false;
  bool hasLowercase = false;
  bool hasNumber = false;
  bool hasSpecialChar = false;

  void checkStrength(String value) {
    int score = 0;

    hasMinLength = value.length >= 8;
    hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
    hasLowercase = RegExp(r'[a-z]').hasMatch(value);
    hasNumber = RegExp(r'[0-9]').hasMatch(value);
    hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);

    // Calculate score
    if (hasMinLength) score++;
    if (hasUppercase) score++;
    if (hasLowercase) score++;
    if (hasNumber) score++;
    if (hasSpecialChar) score++;

    setState(() {
      if (score <= 2) {
        strength = "Weak Password";
        strengthColor = Colors.red;
      } else if (score <= 4) {
        strength = "Medium Strength";
        strengthColor = Colors.orange;
      } else {
        strength = "Strong Password";
        strengthColor = Colors.green;
      }
    });
  }

  Widget parameterRow(String label, bool status) {
    return Row(
      children: [
        Icon(
          status ? Icons.check_circle : Icons.cancel,
          color: status ? Colors.green : Colors.red,
        ),
        SizedBox(width: 8),
        Text(label, style: TextStyle(fontSize: 16,fontFamily: "BitcountSingle")),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(
          "Password Strength Checker",
          style: TextStyle(
            fontSize: 20,
            fontFamily: 'Corpta',
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              obscureText: true,
              onChanged: checkStrength,
              decoration: const InputDecoration(
                labelStyle: TextStyle(
                  fontSize: 16,
                  fontFamily: 'BitcountSingle',
                ),
                labelText: "Enter Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              strength,
              style: TextStyle(
                fontFamily: 'BitcountSingle',
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: strengthColor,
              ),
            ),
            const SizedBox(height: 20),
            // Show individual parameter status
            parameterRow("Minimum 8 characters", hasMinLength),
            parameterRow("Contains uppercase letter", hasUppercase),
            parameterRow("Contains lowercase letter", hasLowercase),
            parameterRow("Contains number", hasNumber),
            parameterRow("Contains special character", hasSpecialChar),
          ],
        ),
      ),
    );
  }
}
