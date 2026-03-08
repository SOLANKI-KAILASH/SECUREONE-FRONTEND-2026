import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class DomainInfoScreen extends StatefulWidget {
  @override
  _DomainInfoScreenState createState() => _DomainInfoScreenState();
}

class _DomainInfoScreenState extends State<DomainInfoScreen> {
  Map<String, dynamic> domainData = {};
  bool isLoading = false;
  final TextEditingController _controller = TextEditingController();

  Future<void> fetchDomainInfo(String domain) async {
    setState(() {
      isLoading = true;
    });

    final response = await http.post(
      Uri.parse("https://secureone.pythonanywhere.com/secureone/domain-info/"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"domain": domain}),
    );

    if (response.statusCode == 200) {
      setState(() {
        domainData = jsonDecode(response.body);
        isLoading = false;
      });
    } else {
      setState(() {
        domainData = {"error": "Failed to fetch domain info"};
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black,title: Text("Domain Info Checker",style: TextStyle(
        fontFamily: "Corpta", // label font
        fontSize: 20,
      ),)),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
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
              onPressed: () => fetchDomainInfo(_controller.text),
              child: Text("Check Domain ",style: TextStyle(
                fontFamily: "BitcountSingle", // label font
                fontSize: 16,
              ),),
            ),
            SizedBox(height: 20),
            isLoading
                ? CircularProgressIndicator()
                : domainData.isEmpty
                ? Container()
                : Expanded(
              child: ListView(
                children: domainData.entries.map((entry) {
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      title: Text(entry.key,style: TextStyle(
                        fontFamily: "BitcountSingle", // label font
                        fontSize: 16,
                      ),),
                      subtitle: Text(
                        entry.value is Map
                            ? jsonEncode(entry.value)
                            : entry.value.toString(),style: TextStyle(
                        fontFamily: "BitcountSingle", // label font
                        fontSize: 15,
                      ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}
