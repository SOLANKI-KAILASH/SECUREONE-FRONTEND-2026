import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class SSLCheckScreen extends StatefulWidget {
  @override
  _SSLCheckScreenState createState() => _SSLCheckScreenState();
}

class _SSLCheckScreenState extends State<SSLCheckScreen> {
  final TextEditingController _controller = TextEditingController();
  Map<String, dynamic>? sslData;
  bool isLoading = false;
  String? error;

  Future<void> fetchSSLData(String domain) async {
    setState(() {
      isLoading = true;
      error = null;
      sslData = null;
    });

    try {
      final response = await http.post(
        Uri.parse("http://127.0.0.1:8000/secureone/ssl-check/"), // trailing slash!
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"domain": domain}),
      );

      if (response.statusCode == 200) {
        setState(() {
          sslData = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          error = "Failed to fetch SSL info";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        error = e.toString();
        isLoading = false;
      });
    }
  }

  Color gradeColor(String grade) {
    if (grade.startsWith("A")) return Colors.green;
    if (grade.startsWith("B")) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black,title: Text("SSL/TLS Checker",style: TextStyle(
        fontFamily: "Corpta", // label font
        fontSize: 20,
      ))),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelStyle: TextStyle(
                  fontFamily: "BitcountSingle", // label font
                  fontSize: 16,
                ),
                labelText: "Enter domain (e.g., google.com)",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => fetchSSLData(_controller.text),
              child: Text("Check SSL/TLS",style: TextStyle(
                fontFamily: "BitcountSingle", // label font
                fontSize: 16,
              ),),
            ),
            SizedBox(height: 20),

            if (isLoading) CircularProgressIndicator(),
            if (error != null)
              Text(error!, style: TextStyle(color: Colors.red)),
            if (sslData != null)
              Expanded(
                child: ListView(
                  children: [
                    Text("Host: ${sslData!['host']}", style: TextStyle(fontWeight: FontWeight.bold,fontFamily: "BitcountSingle",fontSize: 17)),
                    Text("Port: ${sslData!['port']}", style: TextStyle(fontFamily: "BitcountSingle",fontSize: 17)),
                    Text("Protocol: ${sslData!['protocol']}", style: TextStyle(fontFamily: "BitcountSingle",fontSize: 17)),
                    Text("Status: ${sslData!['status']}", style: TextStyle(fontFamily: "BitcountSingle",fontSize: 17)),
                    SizedBox(height: 20),

                    // Display endpoints
                    ...((sslData!['endpoints'] as List<dynamic>)).map((ep) {
                      return Card(
                        margin: EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Server: ${ep['serverName']}", style: TextStyle(fontWeight: FontWeight.bold,fontFamily: "BitcountSingle",fontSize: 16)),
                              Text("IP Address: ${ep['ipAddress']}", style: TextStyle(fontFamily: "BitcountSingle",fontSize: 16)),
                              Text("Status: ${ep['statusMessage']}", style: TextStyle(fontFamily: "BitcountSingle",fontSize: 16)),
                              Text(
                                "Grade: ${ep['grade']}",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                    fontFamily: "BitcountSingle",fontSize: 16,
                                  color: gradeColor(ep['grade']),
                                ),
                              ),
                              Text("Progress: ${ep['progress']}%",style: TextStyle(fontFamily: "BitcountSingle",fontSize: 16)),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
